# Live-air guard for deferred cache cleanup

## Change and invariant

Only `crates/horizon-world/src/chunk.rs` changed. The resolved `air_id` is mutable. When a changed non-target cell retires that ID, the method first counts the cell as air and preserves the existing free-slot push order, then changes `air_id` to `u32::MAX`. The existing final cached-ID/count cleanup now runs only for that sentinel. The countdown comment was changed to a plain description; loop expressions, fallback paths, early returns and collapse behavior are unchanged. No tests, fields, dependencies or harnesses changed.

A successful air lookup caches the live air slot. The fixed loop does not look up states, reuse slots, change palette values or modify the cache. A non-target count reaching zero therefore proves no later cell can hold that retired ID; only the target's added references are deferred, and target-ID cells take the unchanged branch. Switching the air ID to the sentinel after counting the retiring cell preserves later air comparisons. A non-sentinel ID at exit proves cached air remains live and needs no check. The sentinel covers both retired air and initially absent air, where another cached value may have retired. This includes a no-op head. When state equals air, the target stays live. Uniform collapse resets the cache afterward.

The existing deterministic vertical-fill test retires the 16 air cells of its first column and asserts the returned count. Independent reference tests check air counts, palette/count/free order and packed words across widths. The recently added literal test protects absent air with a no-op head and retirement/reintroduction of a different cached state. Test bytes are unchanged and no tests ran during this task.

## Build and preservation

The original `19a349...` world executable is preserved as `before-block_section_mutation_bench`, with a verified complete SHA-256 in `before.json`. Actual before/after assembly for `set`, `set_indexed`, and `fill_run`, the narrow `source.diff`, source fingerprints and full build log are retained here. The build used the restored Rust 1.100.1 environment and exactly `CARGO_BUILD_JOBS=2 cargo build --profile fast --locked -j 2 -p horizon-world --example block_section_mutation_bench`.

Build exit: **0**. Elapsed: **48.464 seconds**. All 9,010 protected source/config/runner fingerprints were verified; only `chunk.rs` changed. Tests, the core executable, and harness/runner hashes are unchanged. No tests, timings, or layout smoke were run. Fields are unchanged; the planned full comparison will record memory.

Raw assembly and diff files are archived as JSON envelopes containing their original filename, byte length, SHA-256 and complete UTF-8 content. This preserves significant whitespace without introducing trailing whitespace into the repository.

## Generated code: intended effect and counterevidence

After the target count update at `0xb41d2`, `cmp r8d,0xffffffff` at `0xb41d7` enters cached-slot cleanup only for the sentinel. A live air ID falls directly through to the existing target-count/collapse path, skipping both the cached encoded-ID load and the dependent cached-slot count load. Mutable air ID remains in `r8d`, removing the former common-tail reload from the stack.

**Counterfinding:** the compiler now spills the air-comparison flag on every changed cell: `sete BYTE PTR [rsp+0x3]` at `0xb4081`, followed by `movzx ecx,BYTE PTR [rsp+0x3]` at `0xb4116`. In the preceding executable, the flag stayed in a register unless a slot retired. The stride spill/load and other word-loop stack accesses also remain. Consequently, this static change cannot be described as eliminating loop spills or as a proven speedup.

The stack allocation decreased from 168 to 152 bytes. `fill_run` grew from 1,512 bytes/355 instructions to 1,523 bytes/362 instructions. The normalized helper-call sequence is unchanged; the existing `word_run` and `unwrap_or_else` calls remain. Public `set` (1,496 bytes/369 instructions) and `set_indexed` (2,821 bytes/650 instructions) are instruction-identical after normalization. No `write_resolved` symbol or call survived.

Normalization removes instruction addresses, absolute direct-call/jump addresses, RIP displacements and trailing address comments. It preserves registers, stack offsets, relative function offsets, full symbol names including closure numbers, and other instruction operands. Raw assembly and all normalized diffs are retained, including empty diffs for both set methods.

## Final SHA-256

| Item | SHA-256 |
| --- | --- |
| World executable | `b8ae7917eacd2ae1bd7b03b7cdc38d73d3ce7bd398417a94142a0df9f1469268` |
| Core executable (unchanged) | `75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3` |
| chunk.rs | `3cfb369c09f626e7ed09824e77d6161dae0e3283f329a9f976f3b1674b27ebda` |
| Tests (unchanged) | `fac6f9b8f73e61cf3379ef645cdf6490fdc98952287f4f77404cbe5306892b7a` |
