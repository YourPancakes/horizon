# Palette mutation regression follow-up

The follow-up is being validated on reconstructed source after an earlier execution environment was lost. Unpublished results from that environment are not used as evidence for this source.

## Current candidate

- Uniform and small-palette paths, grouped cold-clone lookup, fused packed replacement, and deferred index cleanup retain the original mutation and encoding rules.
- Resolved world writes are inlined. The earlier extra call and its five-register save/restore sequence are gone.
- Small world lookup compares the value before checking its count; emitted code skips the count probe on nonmatches.
- Core read fields occupy offsets 0–50 in an explicit private-field layout. The measured container size stays 96 bytes; `get` retains the same instruction count. Eight-byte alignment does not guarantee a single cache line.
- The last-state cache now uses two 32-bit fields instead of a packed word. Direct loads and stores remove packing shifts while retaining the eight-byte cache and 176-byte world section.

Both optimized examples build. [Value-first code generation](recovery/assembly/value-first/findings.md), [core layout](recovery/assembly/layout/findings.md), [cache field evidence](recovery/assembly/cache-fields/findings.md), exact source hashes and build logs are retained. The cache-only change still needs its 49 world cases and ten predefined long controls; functional validation is pending. The core source and executable remain identical to the completed `4b3aba9` comparisons.

## Preserved comparisons

| Source | Comparison | Result |
| --- | --- | --- |
| `571ae76` | [First 95 cases](fresh-followup/summary.md) | 71 lower and 24 higher pooled medians; small-world losses remained. |
| `29eb2df` | [Inlined-write 95 cases](fresh-inline/summary.md) | 84 lower and 11 higher pooled medians. |
| `29eb2df` | [Longer 20-case comparison](fresh-inline-residual/comparison/summary.md) | 13 lower and 7 higher medians; fill/4, fill/8, recycle/4 and read/16 remained adverse. |
| Same executable on both labels | [Baseline A/A](fresh-inline-residual/baseline-aa/summary.md), [candidate A/A](fresh-inline-residual/candidate-aa/summary.md) | Variation is retained; different environment hashes prevent a clean explanation of the comparison's fill-run/4 bands. |
| `4b3aba9` | [Value/layout 95 cases](fresh-value-layout/full/summary.md) | 90 lower and 5 higher medians; random/2 remains an adverse world result. |
| `4b3aba9` | [Seventeen long controls](fresh-value-layout/controls/summary.md) | 15 lower and 2 higher medians; clone-only/16 +0.139% and recycle/4 +0.786% have mixed paired directions. |

The last two comparisons shared one captured environment. Their [independent audit](recovery/value-layout-drivers/audit.md) retains every adverse observation, verifies 8,040 timed samples, and explains why longer controls do not erase earlier losses. The next two world-only comparisons will also share one environment; unchanged core cases will not be timed again.

All samples, process outputs, paired directions, memory observations, content checks and fingerprints remain in their archives. These are component workloads; whole-game FPS and tick-time changes are not measured.
