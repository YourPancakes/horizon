# Palette mutation regression follow-up

The follow-up is being validated on reconstructed source after an earlier execution environment was lost. Unpublished results from that environment are not used as evidence for this source.

## Current candidate

- Uniform and small-palette paths, grouped cold-clone lookup, fused packed replacement, and deferred index cleanup retain the original mutation and encoding rules.
- Resolved world writes are inlined. The earlier extra call and its five-register save/restore sequence are gone.
- Small world lookup compares the value before checking its count; emitted code skips the count probe on nonmatches.
- Core read fields occupy offsets 0–50 in an explicit private-field layout. The measured container size stays 96 bytes; `get` retains the same instruction count. Eight-byte alignment does not guarantee a single cache line.
- The last-state cache now uses two 32-bit fields instead of a packed word. Direct loads and stores remove packing shifts while retaining the eight-byte cache and 176-byte world section.
- Fixed-width column fills invalidate a retired cached state once after updating all counts. Palette values and slot identities do not change within that loop. A directed test checks retirement after an unchanged head, followed by reintroduction and free-slot reuse.
- Fixed-width fills now count replaced air cells from the difference between the air count after the head write and after the word loop. The head remains separate; an air target keeps only that contribution. Zero final air count retains cleanup for a potentially dead cached state.

Both optimized examples build. [Value-first code generation](recovery/assembly/value-first/findings.md), [core layout](recovery/assembly/layout/findings.md), [cache fields](recovery/assembly/cache-fields/findings.md), [deferred cleanup](recovery/assembly/deferred-cache-clear/findings.md), and the [live-air guard](recovery/assembly/live-air-cache/findings.md) retain exact hashes and build logs. The current [count-difference candidate](recovery/assembly/air-count-delta/findings.md), source hash `d966034c`, removes per-cell air comparisons, flag spills and air-count increments from the emitted fixed loop. Its larger frame and function are also recorded. The new 49-case world comparison, fourteen predefined long controls, and fresh functional validation are pending. The core source and executable remain identical to the completed `4b3aba9` comparisons.

## Preserved comparisons

| Source | Comparison | Result |
| --- | --- | --- |
| `571ae76` | [First 95 cases](fresh-followup/summary.md) | 71 lower and 24 higher pooled medians; small-world losses remained. |
| `29eb2df` | [Inlined-write 95 cases](fresh-inline/summary.md) | 84 lower and 11 higher pooled medians. |
| `29eb2df` | [Longer 20-case comparison](fresh-inline-residual/comparison/summary.md) | 13 lower and 7 higher medians; fill/4, fill/8, recycle/4 and read/16 remained adverse. |
| Same executable on both labels | [Baseline A/A](fresh-inline-residual/baseline-aa/summary.md), [candidate A/A](fresh-inline-residual/candidate-aa/summary.md) | Variation is retained; different environment hashes prevent a clean explanation of the comparison's fill-run/4 bands. |
| `4b3aba9` | [Value/layout 95 cases](fresh-value-layout/full/summary.md) | 90 lower and 5 higher medians; random/2 remains an adverse world result. |
| `4b3aba9` | [Seventeen long controls](fresh-value-layout/controls/summary.md) | 15 lower and 2 higher medians; clone-only/16 +0.139% and recycle/4 +0.786% have mixed paired directions. |
| `9483ad9` | [Cache-field 49 cases](fresh-cache-fields/full/summary.md) | 41 lower and 8 higher medians; run fills and run clears remained adverse. |
| `9483ad9` | [Ten long controls](fresh-cache-fields/controls/summary.md) | 8 lower and 2 higher medians; fill-run/4 +3.113% was slower in 14/16 pairs. |
| `bd6e594` | [Deferred-cleanup 49 cases](fresh-deferred-cache-clear/full/summary.md) | 44 lower and 5 higher medians; fill-run/8 and run-clear/16 were slower in 4/4 pairs. |
| `bd6e594` | [Fourteen long controls](fresh-deferred-cache-clear/controls/summary.md) | 10 lower and 4 higher medians; fill-run/8 +4.972% remained adverse. |
| `1a6c0f3` | [Live-air 49 cases](fresh-live-air-cache/full/summary.md) | 45 lower and 4 higher medians; fill-run/4 and run-clear/16 were slower in 4/4 pairs. |
| `1a6c0f3` | [Fourteen long controls](fresh-live-air-cache/controls/summary.md) | 11 lower and 3 higher medians: `fill_run/4` +0.190% (10/16 slower pairs), `fill_run/8` +4.279% (11/16), and `collapse_runs/16` +2.216% (11/16). |

Each full/control batch pair shared one captured environment. The [value/layout audit](recovery/value-layout-drivers/audit.md) verifies 8,040 timed samples; the [cache-field audit](recovery/cache-fields-drivers/audit.md) verifies 4,344; the [deferred-cleanup audit](recovery/deferred-cache-drivers/audit.md) verifies 4,984; the [live-air audit](recovery/live-air-drivers/audit.md) verifies another 4,984. Every adverse observation and mixed paired direction remains visible. Longer controls do not erase earlier losses. The next world-only pair will also share one environment; unchanged core cases will not be timed again.

All samples, process outputs, paired directions, memory observations, content checks and fingerprints remain in their archives. These are component workloads; whole-game FPS and tick-time changes are not measured.
