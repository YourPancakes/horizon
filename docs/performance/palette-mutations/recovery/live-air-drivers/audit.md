# Live-air cache comparison: independent audit

This is a post-run review of candidate `1a6c0f341fb37a9a74c079213c624786454fb37e` against baseline `e25c1ce0419077fbf96cf33d0b7d2299fbb455d4`. It contains no additional timed experiment. Every original sample and every adverse result remain preserved.

## Verification

All independent checks passed: artifact/manifest hashes and byte counts, exact raw stdout/stderr hashes, complete ABBA ordering, sample counts, benchmark and pooled medians/MAD, adjacent-pair directions/ratios, return sums, cell/NBT digests, and all six independently expected whole-section clears. Both revisions used identical copies of the three harness/support sources. Source, test, executable and runner fingerprints remained unchanged through each campaign.

Both driver children received one unchanged captured environment, SHA256 `1eafb125e709b779e013f27dfedc9ebdbabcf095193eade539b9583b17b00266`. Metadata retains only the nonsecret performance-variable allowlist and full-environment digest. Normal ASLR and CPU 0 affinity were used; affinity is not a claim of exclusive host access.

The executed parent launcher is `run_palette_live_air_cache_batch.py`, SHA256 `2d5c47f0338759dc48c3b66cc4dda76451cca50587af3c1e898c6c0b5e495cba`. Original driver artifacts use `palette-fresh-live-air-cache-{full,controls}.{json,stdout.log,stderr.log}`. Both exits were zero; both stderr logs are empty.

## Protocol and completeness

| Dataset | Cases | Timed processes | Timed samples | Calibration samples | Hashed artifacts | Complete archive |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| full | 49 | 392 | 2744 | 98 | 153 | 155 files; 971,666 B |
| controls | 14 | 448 | 2240 | 98 | 132 | 134 files; 992,513 B |

The full campaign used all 49 world cases, a 20 ms target, seven samples per pass and two ABBA cycles. The 14 controls used a 50 ms target, five samples per pass and eight ABBA cycles. All 4,984 timed samples and 196 calibration samples are retained. The 285 hashed artifacts exclude four root/index manifest files. No core timings were repeated.

| Dataset | Actual sample minimum / median / maximum | Sum of timed sample durations | Driver wall time |
| --- | --- | ---: | ---: |
| full | 11.360 / 20.939 / 414.816 ms | 92.127 s | 209.352 s |
| controls | 28.790 / 48.695 / 146.370 ms | 103.363 s | 330.481 s |

Duration targets are calibration estimates, not minimums. No shorter or longer sample was filtered. Fresh fixture construction and validation contribute to wall time outside measured regions.

## Every adverse full-comparison median

Positive time change means candidate/baseline minus one. Pair ratios are baseline/candidate, so values below one mean slower. All comparisons use the baseline recorded within the same campaign; uncalibrated timing differences between separate campaigns are not treated as code effects.

| Case | Operation | Baseline ns | Candidate ns | Time change | Slower pairs | Pair ratio range |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| `world/fill_run/4` | fill_run_8 | 31.161 | 33.045 | +6.045% | 4/4 | 0.747417–0.962104 |
| `world/fill_run/8` | fill_run_8 | 32.817 | 33.411 | +1.809% | 2/4 | 0.908553–1.048688 |
| `world/collapse_runs/16` | clear_section | 11967.782 | 12545.864 | +4.830% | 4/4 | 0.893958–0.989602 |
| `world/read/256` | get | 1.265 | 1.279 | +1.096% | 1/4 | 0.969235–1.061419 |

The other 45 full pooled medians were lower. Read/16 had a lower pooled median (−0.123%) but 3/4 slower pairs. Read/256 had a higher pooled median (+1.096%) but only 1/4 slower pairs. These differing summaries are retained, not resolved by selecting one of them. Fill-run/4 and run-clear/16 were slower in all four primary pairs.

## Complete predefined longer controls

| Case | Operation | Baseline ns | Candidate ns | Time change | Slower pairs | Pair ratio range |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| `world/random_writes/2` | set | 5.265 | 4.835 | -8.159% | 0/16 | 1.024402–1.132982 |
| `world/random_writes/8` | set | 6.471 | 5.987 | -7.477% | 0/16 | 1.037286–1.119814 |
| `world/random_writes/16` | set | 7.725 | 6.974 | -9.721% | 1/16 | 0.932494–1.164638 |
| `world/fill/4` | fill_section | 29770.638 | 28726.999 | -3.506% | 1/16 | 0.947194–1.083620 |
| `world/fill/8` | fill_section | 34616.308 | 31546.321 | -8.869% | 0/16 | 1.071344–1.230212 |
| `world/fill_run/4` | fill_run_8 | 30.130 | 30.187 | +0.190% | 10/16 | 0.938520–1.221239 |
| `world/fill_run/8` | fill_run_8 | 31.801 | 33.162 | +4.279% | 11/16 | 0.887334–1.068571 |
| `world/fill_run/16` | fill_run_8 | 34.940 | 34.793 | -0.419% | 8/16 | 0.964111–1.059743 |
| `world/recycle/4` | set | 8.545 | 8.233 | -3.645% | 3/16 | 0.978525–1.309009 |
| `world/collapse_runs/16` | clear_section | 11605.436 | 11862.635 | +2.216% | 11/16 | 0.890887–1.015906 |
| `world/collapse_runs/256` | clear_section | 12842.401 | 12693.219 | -1.162% | 5/16 | 0.951527–1.075771 |
| `world/read/16` | get | 1.269 | 1.261 | -0.580% | 5/16 | 0.968729–1.104923 |
| `world/read/64` | get | 1.784 | 1.766 | -0.964% | 4/16 | 0.848899–1.046475 |
| `world/read/256` | get | 1.309 | 1.305 | -0.366% | 5/16 | 0.938366–1.072993 |

The longer controls retain three higher medians: fill-run/4 (+0.190%, 10/16 slower pairs), fill-run/8 (+4.279%, 11/16), and run-clear/16 (+2.216%, 11/16). Fill-run/16 has a lower pooled median but an even 8/16 paired split. All three read-control medians are lower, while their primary observations remain visible. The run-fill and 16-state run-clear costs remain unresolved; these measurements do not support a formal zero-regression claim.

## Representative primary gains

| Case | Baseline/candidate ratio | Time change | Slower pairs |
| --- | ---: | ---: | ---: |
| `world/random_writes/1` | 1.2812× | -21.946% | 0/4 |
| `world/random_writes/2` | 1.0707× | -6.599% | 0/4 |
| `world/random_writes/8` | 1.0523× | -4.966% | 0/4 |
| `world/random_writes/16` | 1.0928× | -8.491% | 0/4 |
| `world/random_writes/1024` | 20.3590× | -95.088% | 0/4 |
| `world/fill/1024` | 8.5064× | -88.244% | 0/4 |
| `world/recycle/1024` | 18.7326× | -94.662% | 0/4 |
| `world/collapse/16` | 1.1242× | -11.051% | 0/4 |
| `world/collapse/256` | 1.1076× | -9.713% | 0/4 |
| `world/collapse/1024` | 1.1511× | -13.126% | 0/4 |
| `world/collapse_runs/1024` | 1.1618× | -13.924% | 0/4 |

Component benchmarks do not establish a whole-game FPS or tick-time change.

## Memory and preserved core evidence

All 49 world memory observations match `fresh-deferred-cache-clear/full` exactly; all 14 controls match their corresponding cases. World inline size remains 176 B in both revisions. Packed-storage bytes are unchanged. Uniform/small palettes retain baseline heap accounting; the warm 1,024-state index retains its documented 4,120 B cost. Full clears release the index and packed storage, with retained palette/free-list capacity matching baseline, including 1,030 B for 256 states and 4,102 B for 1,024 states.

The previously recorded 46 core cases and 12 core controls in `fresh-value-layout` retain matching core source, executable and harness fingerprints. Core inline size in those records remains 88 B baseline and 96 B candidate.

## Binding hashes

| Item | SHA256 |
| --- | --- |
| full root manifest | `e57b6a0b4c0d29198c2fcdd7577074158273fbcffae6c212b3211a455eb7e767` |
| full metadata | `34317d29a0f3e49ca38242194928f353f37b3876010be8943bced337ed32338b` |
| full driver metadata | `67e128ceaf3eda8d52a3c5f499c096f0f34728371cc5fb71022b73f463046923` |
| controls root manifest | `d4bb4834c34bb492ff69203f3bc270ed9cd5996d1643ac72167c4cce358c6479` |
| controls metadata | `972c3a40ab4d0abad6f942719913cb191afa18c073cdafd5ae2ccda8d19e6365` |
| controls driver metadata | `42f63503e04b0b796fd58172f2d190b5f93091b124141af8ef9ce108a2f2d1df` |
| world source | `3cfb369c09f626e7ed09824e77d6161dae0e3283f329a9f976f3b1674b27ebda` |
| world test | `fac6f9b8f73e61cf3379ef645cdf6490fdc98952287f4f77404cbe5306892b7a` |
| world executable | `b8ae7917eacd2ae1bd7b03b7cdc38d73d3ce7bd398417a94142a0df9f1469268` |
| core source | `6f57faa54a563fb216507fc6616f8d38e4ce4a33b214862786ef91ace2f44d3c` |
| core executable | `75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3` |
| runner | `1f0480d51802f3c02c30be17708c33cfee44bf029052e3e2be3b82a7f4a340d5` |
| launcher | `2d5c47f0338759dc48c3b66cc4dda76451cca50587af3c1e898c6c0b5e495cba` |
| audit script | `dbfefe2c366d20b0ecbbab726286ddaa9bfb734589804d96f306ee212e656652` |

The exact machine-readable audit is `palette-fresh-live-air-cache-audit.json`, SHA256 `b8da922d45b3455db3763d74a2582e848c1584f5a7ebce71d0d172b8e161195a`. No later-candidate measurements are included.
