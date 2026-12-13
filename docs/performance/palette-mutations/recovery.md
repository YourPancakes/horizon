# Palette mutation regression follow-up

The follow-up is being validated on reconstructed source after an earlier execution environment was lost. Unpublished results from that environment are not used as evidence for this source.

## Current candidate

- Uniform and small-palette paths, grouped cold-clone lookup, fused packed replacement, and deferred index cleanup retain the original mutation and encoding rules.
- Resolved world writes are inlined. The earlier extra call and its five-register save/restore sequence are gone.
- Small world lookup compares the value before checking its count; emitted code skips the count probe on nonmatches.
- Core read fields occupy offsets 0–50 in an explicit private-field layout. The measured container size stays 96 bytes; `get` retains the same instruction count. Eight-byte alignment does not guarantee a single cache line.

Both optimized examples build. [Value-first code-generation evidence](recovery/assembly/value-first/findings.md), [core layout evidence](recovery/assembly/layout/findings.md), exact source hashes and build logs are retained. Performance results for these final two changes and functional validation are pending.

## Preserved comparisons

| Source | Comparison | Result |
| --- | --- | --- |
| `571ae76` | [First 95 cases](fresh-followup/summary.md) | 71 lower and 24 higher pooled medians; small-world losses remained. |
| `29eb2df` | [Inlined-write 95 cases](fresh-inline/summary.md) | 84 lower and 11 higher pooled medians. |
| `29eb2df` | [Longer 20-case comparison](fresh-inline-residual/comparison/summary.md) | 13 lower and 7 higher medians; fill/4, fill/8, recycle/4 and read/16 remained adverse. |
| Same executable on both labels | [Baseline A/A](fresh-inline-residual/baseline-aa/summary.md), [candidate A/A](fresh-inline-residual/candidate-aa/summary.md) | Variation is retained; different environment hashes prevent a clean explanation of the comparison's fill-run/4 bands. |

All samples, process outputs, paired directions, memory observations, content checks and fingerprints remain in their archives. These are component workloads; whole-game FPS and tick-time changes are not measured. The next full comparison and 17 predefined controls will share one captured environment.
