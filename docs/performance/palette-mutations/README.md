# Palette mutation measurements

See [the performance report](../palette-mutations.md) for the change, results,
limitations and reproduction commands. This directory retains the measurements
and the comparison program, including controls that got slower or had unstable
timings.

## Primary comparison

- `final-*.json`: four passes in baseline/candidate/candidate/baseline order,
  each with both production-storage examples; 73 workloads, seven samples per
  pass and 16 rounds per sample.
- `palette-mutations-abba-summary.md` and `.json`: all workloads, aggregate
  medians and median absolute deviations; the JSON also retains each pass's
  median, all samples, heap sizes and the checked output digests.
- `metadata.json`: baseline commit, toolchain, hardware, build profile, commands,
  binary and source SHA256s, and the reversible harness-only changes made after
  the primary run: the core CLI limit and two redundant world-harness casts.

Affinity was pinned, but an exclusive CPU reservation was not established.
Some read, clone and biome controls varied materially between passes. No samples
were removed or substituted. These measurements
describe synthetic storage operations, not full-game frame or tick rates.

## Longer controls

The supplementary `control-*.json`, `controls-summary.md`,
`controls-summary.json` and `controls-metadata.json` use the same production
code. The read group uses 4,096 rounds per sample; clone and biome groups use
256. These additional measurements address variation in the short controls
without replacing the primary results.

The supplementary build selects the core example only. Core and SIMD feature
sets are unchanged; `controls-metadata.json` records the package selections and
the resulting serialization/build-dependency feature differences. The measured
palette and packed-storage code has no production feature branches.

## Verify the results

The comparison requires only Python's standard library. It checks matching
case sets, operation counts, return sums, full-cell and complete wire/NBT
digests across all passes before calculating timings. All samples contribute
to the reported medians and deviations.

```sh
python3 docs/performance/palette-mutations/compare.py
python3 docs/performance/palette-mutations/compare.py --controls
```

JSON is compact to keep generated measurement data separate from source-code
review. It preserves the complete samples and can be pretty-printed with
`python3 -m json.tool`.
