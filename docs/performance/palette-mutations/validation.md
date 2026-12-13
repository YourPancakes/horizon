# Palette mutation validation

Baseline: `e25c1ce0419077fbf96cf33d0b7d2299fbb455d4`.
Toolchain: Rust 1.100.1, x86-64 Linux.

The repository verification was invoked with:

```sh
CARGO_BUILD_JOBS=2 python3 tools/pr_ready.py --quick --verbose
```

The check uses the repository's complete workspace Clippy command, its separate
server feature configuration, tests for the changed libraries, and additional
launcher checks selected by the repository's dependency rules. `--quick` leaves
the asset-backed vanilla parity harnesses unrun.

## Completed repository checks

| Check | Result |
| --- | --- |
| Public-file policy | Passed |
| Repository hygiene | Passed |
| Dependency layers | Passed |
| Built-in address policy | Passed |
| Export lists | Passed |
| Test stand-ins | Passed |
| Python tests | 2,802 passed, 13 skipped, one environment failure |
| Server feature Clippy | Passed |
| Final core/world all-targets Clippy | Passed with no warnings |
| Final formatting of all eight changed Rust files | Passed |
| `horizon-core` library tests | 281 passed, 10 ignored |
| `horizon-core` integration tests | 9 passed |
| `horizon-world` library tests | 740 passed, 257 ignored |
| `horizon-world` main integration tests | 115 passed, five ignored |
| Player block-speed integration test | One passed |
| Core/world documentation tests | Passed; no executed examples, one ignored |
| Launcher formatting | Passed |
| Launcher Clippy and tests | Blocked by missing system `fontconfig.pc` |

The final core/world test command completed with **1,146 passed, zero failed,
and 272 ignored**. It includes all eight added Rust tests. The ignored
documentation example is reported separately from that total.

The Python failure is
`test_network_guard.NetworkGuard.test_unix_socket_is_allowed`. This execution
environment rejects creating an `AF_UNIX` socket with `PermissionError` / errno
1. The test and its network-guard implementation are unchanged.

The complete formatting scan reports differences in 87 unchanged paths: 81 in
`horizon-client`, two in `horizon-mod-api`, and four in `horizon-mod-vocab`.
None intersects the modified files. The health check also reports pre-existing
client file-size and ignored-test-count increases; the affected files and its
baseline are unchanged by this branch.

The first workspace Clippy pass could not compile `hidapi` because its C compiler
did not receive the include directory for the genuine, locally extracted
`libudev` development header. It also found two redundant `i32` casts in the new
world benchmark's `fill_run` call. Both casts were removed from the final
benchmark sources; the original measured source hash and an exact reversible
description of this lint-only edit are retained in the experiment metadata.

Separate, nonfatal manifest diagnostics report unused dependencies in the
unchanged `horizon-client-input`, `horizon-client-lib`, and dispatch-tests
manifests. These are distinct from the two benchmark lints counted as fatal by
the warnings wrapper. The task-local environment was subsequently given an
explicit C include path. The separate server feature Clippy pass completed
successfully; it did not report errors in the production changes or their server
integration.

The benchmark corrections and the remaining baseline/environment limitations
are recorded separately. The initial full repository gate is not being
represented as a clean pass.

The one-shot command completed with exit status 1 after 42 minutes 10 seconds.
Launcher Clippy and test compilation both stopped at `yeslogic-fontconfig-sys`,
which could not locate `fontconfig.pc`; launcher tests therefore did not run.

The command also correctly records that the worktree changed during its run:
benchmark reports were added, the resident benchmark CLI's maximum round count
was increased, and the two world benchmark casts were removed. The production
storage implementations did not change during that run. Their hashes remain
the ones recorded for the primary measurements. The final focused checks cover
the corrected benchmark sources separately.

## Final focused checks

After fixing the benchmark casts and completing the CLI bound adjustment, the
following check passed with exit status zero and no warnings:

```sh
CARGO_BUILD_JOBS=2 python3 tools/ci/check_warnings.py \
  cargo clippy --keep-going --locked \
  -p horizon-core -p horizon-world --all-targets
```

The command ran with the task-local native dependency paths configured. It
completed in 39.70 seconds and covered the examples as well as both libraries
and their test targets. `rustfmt --check` also passed on all eight changed Rust
files. No Rust source changed after these final checks.

## Behavioral and measurement checks

The primary benchmark comparison verifies all 73 workloads across four passes.
Returned-value checksums, complete-cell digests, and complete wire or NBT digests
match between the baseline and optimized implementations. Raw samples are
retained, including slower and unstable controls.

The longer supplementary suite verifies 17 read, clone and biome cases across
another four passes. All returned-value checksums, cell digests and wire digests
match. Reads used 4,096 rounds per sample; clone and biome cases used 256. The
longer read timings remain close to baseline. The primary and supplementary
data are retained separately, and both comparison commands pass:

```sh
python3 docs/performance/palette-mutations/compare.py
python3 docs/performance/palette-mutations/compare.py --controls
```

The added Rust regression tests separately assert exact values and encodings
against simple independent models. Their coverage includes every local palette
growth threshold, duplicate and unused imported entries, full-width IDs, packed
padding bits, clone identity and saved-form behavior, dead-slot recycling,
compaction, vertical fills, uniform collapse, invalid writes, and save/load.

This validation does not establish a full-game FPS or server-tick improvement.
The [performance report](../palette-mutations.md) distinguishes the measured
storage operations from that unmeasured result.
