# Count-difference air accounting in fixed vertical fills

Published evidence is indexed in [manifest.json](manifest.json). Original assembly and diff bytes are preserved in JSON envelopes using `original_name`, `bytes`, `sha256`, and `content_utf8`. Executables, full source copies, full fingerprint lists, and proposal-only artifacts mentioned below are outside this published subset.

## Applied change and correctness

Only `crates/horizon-world/src/chunk.rs` changed, exactly matching the reviewed external proposal plus the authorized comment explaining the head contribution. `air_id` is immutable. The fixed path snapshots its count after the first write and after the non-fixed fallback. The word/count/free loop keeps the same traversal and free-slot order without per-cell air comparisons, air-count increments or sentinel updates. After adding the target references, it reads the final air count and adds the difference only when the target ID differs from air. The existing cache cleanup runs only when the final air count is zero, before the unchanged collapse check.

The head was already counted separately. For a non-air target, air references can only decrease during the fixed loop, so the count difference exactly equals the lower air cells replaced. When the target is air, skipping the difference preserves the existing head-only contribution and avoids unsigned underflow in checked builds. Missing air safely yields zero through `get`. Positive final air count proves the successful air lookup's cached ID is still live, because the loop performs no lookup, slot reuse or palette overwrite. Zero preserves cleanup for retired air or another cached value when air was absent, including a no-op head. Fallback widths, early returns, validation, fields and serialization are unchanged.

An independent exact-diff review found no correctness blocker. Existing independent reference fills cover return values, counts, free order and packed words across widths; the deterministic vertical-fill test retires all 16 air cells of its first column; the literal no-op-head test covers absent air and retirement/reintroduction of another cached state. No tests changed or ran during this task.

## Build and preservation

The original `b8ae7917...` executable is preserved as `before-block_section_mutation_bench`. Actual before/after assembly, normalized diffs, the applied `source.diff`, full source fingerprints and build output are retained. `proposal-source.diff`, `chunk-proposed.rs`, `proposal.json` and `rationale.md` preserve the pre-application review copy and its expected hash; the applied copy adds the authorized explanatory comment.

Build command: `CARGO_BUILD_JOBS=2 cargo build --profile fast --locked -j 2 -p horizon-world --example block_section_mutation_bench`, using the restored Rust 1.100.1 environment. Exit **0**, elapsed **65.684 seconds**. All 9,010 protected-file fingerprints were verified: only `chunk.rs` changed. Tests, the core executable, harnesses and runner remain unchanged. No tests, comparative timing or layout smoke ran.

## Generated code

The fixed loop is `0xaa727..0xaa81c` (exclusive). It contains no air-ID access/comparison, no air-flag `setcc`/spill, and no update to the head/air return counter in `ebp`. The only per-changed-cell increment is the target's gained-reference counter in `r11d`. The previous per-cell air accounting is absent.

The final count is read at `0xaa85c`, after the target-reference update at `0xaa83d`. At `0xaa860` the optimized fast build computes the difference speculatively; `cmp` at `0xaa866` and `cmovne` at `0xaa86b` select a zero contribution when the IDs match. The selected contribution is added to the head count at `0xaa872`. Thus the source's `id != air_id` guard is implemented through conditional selection, not a branch around the machine subtraction. The zero-final-air test at `0xaa875..0xaa878` controls cached-slot cleanup.

Other code-generation changes are preserved rather than treated as evidence of speed: stack allocation grew **152 to 168 bytes**, and `fill_run` grew **1,523 bytes/362 instructions to 1,578 bytes/375 instructions**. A mask spill/reload remains at `0xaa768`/`0xaa785`, as do packed-word parameter and stride reads. The fallback block moved earlier in assembly, changing the physical call order; the normalized call multiset is unchanged, and the existing `word_run` and `unwrap_or_else` helper calls remain. Public `set` (1,496 bytes/369 instructions) and `set_indexed` (2,821 bytes/650 instructions) are instruction-identical after normalization. `write_resolved` still has no surviving symbol or call.

Normalization removes instruction addresses, absolute direct-call/jump addresses, RIP displacements and trailing address comments. Registers, stack offsets, relative function offsets, complete symbols and other operands are retained. Raw assembly, focused loop/delta excerpts and `assembly-proof.json` accompany these observations. No performance gain is claimed before measurement.

## Final SHA-256

| Item | SHA-256 |
| --- | --- |
| World executable | `2ede84473782002c3b1dcbf95464e657634192b9206a7f8653381ea6bab91e18` |
| Core executable (unchanged) | `75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3` |
| chunk.rs | `d966034c9250a5f1bf471a55a7d56ce1f5d6ea55d722f1ddfd536c724c4bc4fe` |
| Tests (unchanged) | `fac6f9b8f73e61cf3379ef645cdf6490fdc98952287f4f77404cbe5306892b7a` |
