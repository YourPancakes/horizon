# Deferred cache cleanup in fixed vertical fills

Only `crates/horizon-world/src/chunk.rs` and its existing test module changed. The production change removes cache invalidation and the cache/palette borrows from the fixed-shift word loop. After the target count is increased, the method decodes the one cached slot with `checked_sub(1)`, checks its final count, and uses the existing exact-state/ID `clear_if` method before the existing collapse check. Free-slot pushes keep their original order. There are no new fields, heap allocations, arrays, or persistent deferred state.

## Correctness argument

The fixed loop performs no palette lookup, slot reuse, or palette overwrite. Only the target gains references; all other slots can only lose references. Consequently, a non-target cached slot that reaches zero during the loop cannot become live again before the final check. Its palette value is unchanged, so a single final exact-match clear produces the same cache state as clearing at retirement. An empty cache remains empty; the checked subtraction guards its zero sentinel. The target remains live and is never wrongly cleared. Cleanup precedes uniform collapse. Length-one, uniform, and non-fixed-width paths are unchanged.

The new directed test starts with uniform zero, writes state 1 to the run head and state 2 below it, then fills the eight-cell column with state 1 while the declared air state 3 is absent. The head is a no-op and the sole cached state 2 is retired. Subsequent outside writes reintroduce 2 and then reuse a free slot for 3. All 4096 cells are checked against literal expected values, along with the old-state returns and zero air count. Existing tests and independent reference algorithms are unchanged. The new test has not been executed here; root owns the final validation gate.

## Build and scope

Command: `CARGO_BUILD_JOBS=2 cargo build --profile fast --locked -j 2 -p horizon-world --example block_section_mutation_bench`, after sourcing the restored build environment. The build succeeded in 73.001 seconds. Full command, toolchain/environment, start/end timestamps, exit status, and output are retained in `build-start.json`, `build-result.json`, and `build.log`.

The post-build fingerprint check covers 9,010 protected source/config/runner files; only the two authorized files changed. The core benchmark executable and benchmark harness/runner bytes are unchanged. `freeze.json` records the final hashes. The single authorized layout smoke reports **176 bytes per BlockSection** and exit 0. Its raw timing fields are retained but are **not performance evidence**. No tests or comparative measurements ran.

## Generated code

`before-fill_run.asm` and `after-fill_run.asm` bind the observations to the preserved and new executables. In the new ordinary changed-cell path, `sete r8b` at `0xb4096` keeps the air flag in a register. Its stack store at `0xb40a5` and reload at `0xb410c` occur only on retirement, after the zero-count branch. The per-cell flag store/load pair is therefore removed from ordinary changed cells. A common-tail air-ID reload remains at `0xb412b`; this change does not eliminate every loop stack read.

The one cache cleanup is outside the loop backedge: the target count is updated at `0xb41da`, the encoded cache ID is loaded/tested at `0xb41df`–`0xb41ed`, its final count is tested at `0xb41fc`, and the exact-state check and clear occur at `0xb4214`–`0xb4221`. Collapse follows.

Public `set` is instruction-identical after address normalization: 1,496 bytes and 369 instructions before and after. `write_resolved` remains fully inlined with no surviving symbol or calls. The unchanged-source `set_indexed` is **not** instruction-identical: it grew from 1,685 bytes/416 instructions to 2,821 bytes/650 instructions, with additional inlined index work and changed register allocation. This counterfinding is preserved in `set_indexed-normalized.diff`; its performance effect has not been measured. `fill_run` changed from 1,473 bytes/345 instructions to 1,512 bytes/355 instructions. All before/after disassemblies and normalized diffs are retained, including the empty public-set diff.

Normalization removes absolute instruction/direct-branch addresses and RIP displacements, retaining registers, stack offsets, relative function offsets, symbols, and all other instruction operands. These static observations establish the intended work removal, not a measured performance gain.

## Final hashes

| Item | SHA-256 |
| --- | --- |
| world_binary | `19a349dfc102aee8ca1b4ebce4f2fa79d248b348e362be705582126c36957843` |
| core_binary | `75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3` |
| chunk_source | `7a2d871425e3b4e161987171f1c4d3a962804f9e98a317ab8064bd9fe0a68fdc` |
| chunk_tests | `fac6f9b8f73e61cf3379ef645cdf6490fdc98952287f4f77404cbe5306892b7a` |
| preserved_world_binary | `e713c362cd2d0772dfcd47fa86428095d17bbb3a427674e1192f7f36d8e13fe1` |
