# Indexed block and biome palette mutations

This report describes the original optimization. The reconstructed regression follow-up has separate [validation and measurement status](palette-mutations/recovery.md); the measurements below do not describe that newer source.

This change optimizes the two numeric section stores used by Horizon's engine:
`horizon_core::paletted::PalettedContainer` and
`horizon_world::chunk::BlockSection`. It changes storage work, with no change to
game rules, tick order, random draws, block IDs, palette thresholds, or saved and
network formats.

## Why this reaches more than one gameplay feature

| Engine path | Storage affected |
| --- | --- |
| Resident world edits, including block placement, fluids and redstone | `World` writes through `Chunk::set`, `Section::set`, and the core container |
| Applying server block updates on clients | The same resident chunk and section storage |
| Biome edits | `Chunk::set_biome_cell` uses the core container |
| Terrain generation and decoration | `worldgen::terrain::Terrain` owns `BlockSection`s |
| Snapshots for meshing, saving and networking | Shared snapshots keep the same section; deep section clones preserve values without copying the optional mutation lookup |

The engine serves the integrated server, dedicated servers and multiplayer
clients. Gains depend on how much time a workload spends changing diverse
sections or growing palettes. Reading an unchanged world does not become faster
merely because its write path is faster.

## The work removed

Previously, resolving a value in a local palette used a linear search. Uniform
and global storage, unchanged generation cells, and the generation store's
last-value cache already bypassed that search. Scanning was cheap for a few
states, but the resident block palette could contain 256 values, and a generation
section could contain 4,096. A resident palette resize also searched the new
palette repeatedly while re-encoding all 4,096 cells.

`PaletteIndex` is a shared, safe-Rust inverse lookup. It keeps two-byte palette
indices in an open-addressed table; values remain in the original palette. The
table stays at most half full. There is no registry-sized allocation, so sparse
or very large numeric IDs have the same memory cost as small IDs.

- Palettes of at most 16 entries keep linear lookup.
- Biome palettes contain at most eight local entries before switching to global
  storage. They retain linear lookup and benefit from the shared growth code.
- Larger resident palettes create an index after repeated writes. The existing
  edit counter supplies the 16-write admission threshold, so a newly loaded or
  cloned section can receive an existing-value edit without allocating an
  index. A write that grows the palette can build the new index immediately.
- Resident palette growth remaps old indices while scanning cells in order and
  packs each destination word once. It preserves first-resident-use ordering and
  merges aliases exactly as before. Expected work is linear in cells and palette
  entries, instead of repeatedly scanning a growing palette for each cell.
- Generation sections retain their last-value shortcut for runs. Larger palettes
  index only live slots. Retiring a state removes its index entry before reuse;
  compaction and uniform collapse discard the index. Removing an entry repairs
  its probe cluster, so tombstones cannot accumulate during repeated edits.

Small-palette lookup stays in the inlined hot path; index allocation and its
initial palette walk are kept in a separate cold function. The resident store
also handles the first palette value directly before hashing it. These choices
avoid making simple terrain and repeated clearing pay for the large-palette
path.

## Compatibility details

Loaded palettes may contain equal values in different slots. Lookup continues to
return the first slot, including writes that leave the block value unchanged but
canonicalize an alias. Growth still drops unused entries and orders retained
values by first use in the cells, rather than by their former palette positions.
Ordinary writes preserve unused packed-word bits. Edits continue to update the
existing identity counter and invalidate saved-form caches under the original
rules. Deep clones have independent identities and edits. An `Arc` snapshot
shares the original section and any existing index; a copy-on-write deep clone
starts without an index while the original keeps its own.

The regression tests use an unpacked cell model, explicit expected packed words,
the retained pre-change section implementation, and an independent map model for
index deletion. They cover alias writes, every growth threshold, global palettes,
full-width IDs, padding, snapshots, invalid writes, slot recycling, vertical
fills, uniform collapse, compaction, and save/load round trips.

## Memory tradeoff

Both container structs gain one optional pointer: eight bytes on the measured
x86-64 host. A resident `Section` owns separate block and biome containers, so
their combined inline increase is 16 bytes; a generation `BlockSection` gains
eight bytes. A read-only core container does not allocate an index, and its clone
does not copy an index. Palettes with at most 16 entries also allocate none.

An admitted resident index uses 128–1,024 bytes of slots plus its 24-byte header,
depending on the palette width. A generation index uses four bytes per rounded
palette capacity plus its header, up to 16 KiB plus 24 bytes for a section with
4,096 distinct states. This is a bounded CPU-for-memory tradeoff. Both existing
`heap_bytes` methods include the allocation, so memory census and benchmark
figures account for it.

## Reproducing the measurements

The examples use deterministic synthetic states and public production storage
APIs. They require no Minecraft files. Build the **same example source** against
the baseline and the changed revision:

```sh
cargo build --locked --profile fast -j 2 \
  -p horizon-core --example paletted_mutation_bench \
  -p horizon-world --example block_section_mutation_bench

target/fast/examples/paletted_mutation_bench --json --repeats 7 --rounds 16
target/fast/examples/block_section_mutation_bench --json --repeats 7 --rounds 16
```

The baseline is `e25c1ce0419077fbf96cf33d0b7d2299fbb455d4`. Since it predates the
examples, copy these two example files into a detached baseline worktree before
building it. Keep the two target directories separate. Run the binaries
sequentially, with no compiler or other benchmark running; on Linux, pin both to
the same available CPU with `taskset`. Alternate baseline/changed and
changed/baseline passes.

Each case reports timing samples, returned-value checksums, final cell digests,
and the complete wire or NBT digest. Compare **all** checksums and digests before
comparing timings. Setup and final output checks are outside the timed regions;
fresh-section fill includes all storage growth, and clone-and-edit includes the
clone and the edit. The cases include small palettes, the first palette value,
sparse IDs, global palettes, reads, and snapshot edits as controls.

These are component benchmarks. They do not measure frame rate, server MSPT,
complete chunk-generation throughput, or whole-process memory. Those need an
asset-backed game run on representative player hardware.

## Measurements on 2026-12-13

The host was an AMD EPYC 9V74 x86-64 environment, using Rust 1.100.1 and the
repository's optimized `fast` profile (release optimization, no LTO, 16 codegen
units). Both revisions used identical benchmark sources and were pinned to CPU
0. The sequence was baseline, candidate, candidate, baseline, with seven samples
and 16 rounds per pass: 14 samples per case for each revision. No compiler or
other benchmark ran alongside these measurements.

The primary experiment covers 46 resident-container cases and 27 generation
section cases. Every returned-value checksum, cell digest, and complete wire or
NBT digest matches across all four passes. These are deterministic digest
comparisons; the unit tests separately assert exact arrays and encoded values.

The table below reports the median of all 14 samples. A write is one `set`; a
growth operation is the single write crossing the stated palette boundary; a
fill writes all 4,096 cells, including storage growth and its allocations. The
initial empty or uniform container construction is outside the fill timer.

| Workload | Baseline | Optimized | Baseline / optimized |
| --- | ---: | ---: | ---: |
| Resident random writes, 32 states | 18.99 ns | 7.43 ns | 2.56× |
| Resident random writes, 128 states | 49.04 ns | 7.62 ns | 6.43× |
| Resident random writes, 256 states | 90.58 ns | 8.57 ns | 10.57× |
| Resident growth, 16 → 17 states | 35.04 µs | 5.99 µs | 5.85× |
| Resident growth, 128 → 129 states | 183.41 µs | 9.70 µs | 18.91× |
| Resident full fill, 256 states | 408.01 µs | 67.83 µs | 6.02× |
| Generation random writes, 256 states | 58.56 ns | 7.51 ns | 7.80× |
| Generation random writes, 1,024 states | 223.07 ns | 8.04 ns | 27.75× |
| Generation full fill, 1,024 states | 1.379 ms | 0.142 ms | 9.73× |
| Generation retired-slot reuse, 1,024 states | 328.91 ns | 14.72 ns | 22.35× |
| Resident uniform write control | 2.71 ns | 3.07 ns | 0.88× |
| Generation random write control, four states | 5.65 ns | 5.72 ns | 0.99× |
| Generation full fill control, 16 states | 42.71 µs | 46.60 µs | 0.92× |
| Generation retired-slot reuse control, 16 states | 11.45 ns | 12.82 ns | 0.89× |

The small-palette costs are retained: the uniform resident write adds about
0.36 ns, and the 16-state generation fill adds about 3.89 µs per complete
section. The change is a tradeoff that removes much more expensive work in
diverse sections; it is not a speedup for every operation.

Several late resident read, clone, and biome controls varied sharply between
candidate passes. For example, the 256-state read medians were 2.77 and 4.71 ns,
while both baseline passes were about 2.71 ns. The variation may be environmental,
but that is an inference rather than a proven cause. The primary table retains
all these samples and their median absolute deviations; its noisy control
aggregates alone do not establish read or clone performance.

### Longer read, clone and biome controls

A separate supplementary experiment kept the production implementation fixed
and repeated the same four-pass order, with seven samples per pass. Reads used
4,096 rounds per sample; clone and biome cases used 256. All 17 supplementary
cases matched their returned-value checksums, cell digests and wire digests.
The longer read measurements were close to baseline:

| Read control | Baseline | Optimized | Baseline / optimized |
| --- | ---: | ---: | ---: |
| 16 states | 2.827 ns | 2.779 ns | 1.017× |
| 64 states | 2.546 ns | 2.510 ns | 1.014× |
| 256 states | 2.819 ns | 2.814 ns | 1.002× |

These longer samples had low median absolute deviations and did not reproduce
the large read penalty in the unstable primary aggregate. Warm clones measured
1.045–1.071× baseline speed, and clone-and-edit measured 0.977–1.009×. Ordinary
biome writes measured 0.980–1.020×. Uniform biome writes still cost 0.282 ns more
(2.779 → 3.061 ns); the first biome growth costs 1.844 ns more
(41.952 → 43.796 ns). Growth with two, four and eight existing biome values
improved by 2.48×, 2.24× and 1.58× respectively.

The supplementary build selected only the core example. Core and SIMD feature
sets were unchanged, and the measured palette/storage code has no production
feature branches. The serialization and build-dependency feature differences
are recorded in the [control metadata](palette-mutations/controls-metadata.json).
Affinity was pinned, but an exclusive CPU reservation was not established.
The primary samples remain intact alongside the longer controls.

To reproduce the supplementary cases, build the core example on each revision
and run each command in the same alternating order:

```sh
cargo build --locked --profile fast -j 2 \
  -p horizon-core --example paletted_mutation_bench
target/fast/examples/paletted_mutation_bench --json --repeats 7 --rounds 4096 --filter read
target/fast/examples/paletted_mutation_bench --json --repeats 7 --rounds 256 --filter clone
target/fast/examples/paletted_mutation_bench --json --repeats 7 --rounds 256 --filter biome
```

### Complete results and validation

The [complete primary results](palette-mutations/palette-mutations-abba-summary.md)
include all 73 cases. The [machine-readable summary](palette-mutations/palette-mutations-abba-summary.json)
retains all timing samples, per-pass medians, memory measurements, and verification
digests. The [experiment metadata](palette-mutations/metadata.json) records the
baseline, commands, compiler, source and binary hashes. The
[longer controls](palette-mutations/controls-summary.md) retain all 17
supplementary cases. Run the [comparison script](palette-mutations/compare.py)
without arguments for the primary results or with `--controls` for the
supplementary results to verify and regenerate the tables from the raw JSON.

The [validation record](palette-mutations/validation.md) reports 1,146 passing
core/world tests, the clean final all-targets Clippy and changed-file formatting
checks, and the full repository gate's baseline and environment limitations.
Asset-backed gameplay and vanilla-oracle runs were not available in this
environment.
