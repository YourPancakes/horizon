# Isolated shared-write inlining experiment

Only source change: `write_resolved` attribute `#[inline]` to `#[inline(always)]`.
All 9,010 recorded Rust/manifests/harness source fingerprints were rechecked;
only `crates/horizon-world/src/chunk.rs` changed, by exactly that replacement.
No source formatting was needed for this one-line attribute edit.

## Build

`CARGO_BUILD_JOBS=2 cargo build --profile fast --locked -j 2 -p horizon-world --example block_section_mutation_bench`

The restored environment supplied Rust 1.100.1 and the restored task-local native
dependency environment. Build exited 0 after 48.593 seconds. Complete output and exact
start/end/environment metadata are in `build.log`, `build-start.json`, and
`build-result.json`. No tests or timings ran.

## Binary-bound assembly result

- Before binary: `1958f6aad68ae25b62ec408352dd84ada7e7391008bea667363700f8302175b7`
- Verified preserved before binary: `/workspace/scratch/385da34ebe58/palette-recovery-v1-binaries/block_section_mutation_bench`
- After binary: `ba90f46b8adc0cd1d8707e677e847b14639ccf2bbcd4ecf4e40506084b8b295b`
- After chunk.rs: `66ac319ea8392041f975daec989f1c16c769c4365a88bbd07b565edaadc3597c`
- Before: the 276-byte `write_resolved` function was called from both public
  `set` paths (cached target and scalar lookup hit) and `set_indexed`.
- After: no `write_resolved` symbol remains; neither public `set` nor
  `set_indexed` contains a helper call. The write/count body is inlined.
- Public `set` grows from 1,024 to 1,486 bytes, with its local stack frame
  changing from 40 to 56 bytes. Both versions save six registers. The separate
  callee's five-register save/restore sequence is removed from the hot writes.
- `set_indexed` grows from 1,512 to 1,693 bytes.

These are code-generation findings, not performance results. The source and
binaries are ready for a separately authorized comparison.

Original indexed-path helper call:

```asm
a7af5:	call   a8670 <<horizon_world::chunk::BlockSection>::write_resolved>
```
