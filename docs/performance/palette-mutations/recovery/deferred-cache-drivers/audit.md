# Deferred cache-clear comparison: independent audit

This post-run review covers candidate `bd6e59444834424aeb89cb39cf235d1372d6f589` against baseline `e25c1ce0419077fbf96cf33d0b7d2299fbb455d4`. It is derived from the preserved records, not an additional timing experiment. Every adverse result remains in the archives.

## Verification

All independent checks passed: manifest-page and artifact hashes/byte counts, raw stdout/stderr hashes, complete ABBA ordering, sample counts, pooled and per-process medians/MAD, adjacent-pair ratios/directions, return sums, cell/NBT digests, and all six literal whole-section-clear expectations. The three harness/support sources matched between revisions. Recorded source, test, executable and runner fingerprints remained unchanged through both campaigns.

The full and controls runners received one unchanged captured environment. Its SHA256 is `533b3a2ccaafcb0527264533d988952cc7393be2d29997a8bd6ab7686db9faa2`. Driver metadata retains only the nonsecret performance-variable allowlist and full-environment digest. Normal ASLR and CPU 0 affinity were used; affinity does not assert exclusive host access.

The original launcher is `run_palette_deferred_cache_clear_batch.py`, SHA256 `6194a511c5b2ad305b6037b9aaf2825aef083eab210359d07cc9ce0f6518122c`. Original external driver artifacts use `palette-fresh-deferred-cache-clear-{full,controls}.{json,stdout.log,stderr.log}`. Both drivers exited zero and both stderr logs are empty.

## Protocol and counts

| Dataset | Cases | Timed processes | Timed samples | Calibration samples | Hashed artifacts | Complete archive |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| full | 49 | 392 | 2744 | 98 | 153 | 155 files; 973,752 B |
| controls | 14 | 448 | 2240 | 98 | 132 | 134 files; 995,409 B |

The full campaign used all 49 world cases, a 20 ms target, seven samples per pass and two ABBA cycles. The 14 controls used a 50 ms target, five samples per pass and eight ABBA cycles. All 4,984 timed samples and 196 calibration samples are retained. The 285 hashed artifacts exclude the four root/index manifest files. No core workloads were timed.

| Dataset | Actual sample minimum / median / maximum | Sum of timed sample durations | Driver wall time |
| --- | --- | ---: | ---: |
| full | 4.251 / 20.378 / 442.897 ms | 88.992 s | 206.055 s |
| controls | 28.195 / 50.354 / 85.563 ms | 105.170 s | 333.511 s |

Targets are calibration estimates, not guaranteed minimum durations. Shorter samples remain included. Fresh clear-fixture construction and validation run outside the measured regions and contribute to driver wall time.

## Every adverse full-comparison median

All timings below compare candidate against the baseline recorded in the same campaign. A positive time change means slower. Pair ratios are baseline/candidate, so below one means slower. These are descriptive results, without a formal zero-regression claim. No uncalibrated timing difference between separate campaigns is attributed to a code change.

| Case | Operation | Baseline ns | Candidate ns | Time change | Slower pairs | Pair ratio range |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| `world/fill_run/8` | fill_run_8 | 31.029 | 31.833 | +2.590% | 4/4 | 0.937967–0.999865 |
| `world/recycle/4` | set | 8.734 | 8.746 | +0.139% | 2/4 | 0.940344–1.065948 |
| `world/collapse_runs/16` | clear_section | 11816.977 | 12307.584 | +4.152% | 4/4 | 0.900483–0.976450 |
| `world/collapse_runs/256` | clear_section | 12957.404 | 13275.620 | +2.456% | 2/4 | 0.938120–1.011788 |
| `world/read/64` | get | 1.758 | 1.763 | +0.254% | 2/4 | 0.976149–1.010950 |

The other 44 full pooled medians were lower. A lower pooled median also concealed mixed paired directions for `fill_run/4`: −0.123% time, but 3/4 pairs slower. The full `fill_run/8` and `collapse_runs/16` cases were slower in all four adjacent pairs.

## Complete predefined longer controls

| Case | Operation | Baseline ns | Candidate ns | Time change | Slower pairs | Pair ratio range |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| `world/random_writes/2` | set | 5.260 | 4.843 | -7.929% | 1/16 | 0.985048–1.217916 |
| `world/random_writes/8` | set | 6.600 | 6.079 | -7.906% | 0/16 | 1.014676–1.176755 |
| `world/random_writes/16` | set | 7.765 | 6.925 | -10.815% | 1/16 | 0.977957–1.250134 |
| `world/fill/4` | fill_section | 29993.741 | 28922.565 | -3.571% | 3/16 | 0.962113–1.124379 |
| `world/fill/8` | fill_section | 34461.507 | 31907.433 | -7.411% | 1/16 | 0.916893–1.129222 |
| `world/fill_run/4` | fill_run_8 | 30.390 | 30.165 | -0.741% | 11/16 | 0.948777–1.117992 |
| `world/fill_run/8` | fill_run_8 | 32.308 | 33.914 | +4.972% | 11/16 | 0.912308–1.049459 |
| `world/fill_run/16` | fill_run_8 | 35.008 | 35.137 | +0.367% | 9/16 | 0.926491–1.198007 |
| `world/recycle/4` | set | 9.038 | 8.575 | -5.113% | 1/16 | 0.966134–1.188065 |
| `world/collapse_runs/16` | clear_section | 12100.489 | 12247.661 | +1.216% | 8/16 | 0.866816–1.111323 |
| `world/collapse_runs/256` | clear_section | 13016.740 | 12642.234 | -2.877% | 4/16 | 0.957053–1.106526 |
| `world/read/16` | get | 1.370 | 1.362 | -0.644% | 6/16 | 0.892552–1.061609 |
| `world/read/64` | get | 1.756 | 1.745 | -0.638% | 6/16 | 0.980728–1.021364 |
| `world/read/256` | get | 1.310 | 1.312 | +0.174% | 9/16 | 0.951379–1.063034 |

The longer `fill_run/8` control remains adverse at +4.972% with 11/16 slower pairs. `fill_run/16`, `collapse_runs/16` and `read/256` also have higher pooled medians with mixed paired directions. `fill_run/4` has a lower pooled median but 11/16 slower pairs, so it must not be described as a consistent paired win. The primary and control observations are both retained; the controls do not erase any primary negative.

## Representative full-comparison results

| Case | Baseline/candidate ratio | Time change | Slower pairs |
| --- | ---: | ---: | ---: |
| `world/random_writes/1` | 1.2832× | -22.072% | 0/4 |
| `world/random_writes/2` | 1.0700× | -6.540% | 1/4 |
| `world/random_writes/8` | 1.1084× | -9.781% | 0/4 |
| `world/random_writes/16` | 1.1014× | -9.207% | 1/4 |
| `world/random_writes/1024` | 20.1375× | -95.034% | 0/4 |
| `world/fill/1024` | 7.8388× | -87.243% | 0/4 |
| `world/recycle/1024` | 18.5412× | -94.607% | 0/4 |
| `world/collapse/16` | 1.1097× | -9.884% | 0/4 |
| `world/collapse/256` | 1.1126× | -10.120% | 0/4 |
| `world/collapse/1024` | 1.1024× | -9.285% | 1/4 |
| `world/collapse_runs/1024` | 1.1426× | -12.478% | 0/4 |

Component benchmarks do not establish a whole-game FPS or tick-time change.

## Memory and retained core evidence

All 49 world memory observations match the previous `fresh-cache-fields/full` archive exactly, and all 14 controls match the corresponding cases. World inline size remains 176 B in both revisions. Packed-storage bytes are unchanged. Uniform/small palettes retain baseline heap accounting; warm large indexes retain their documented cost, including 4,120 B at 1,024 states. Full clears release the index and packed storage, with retained palette/free-list capacities matching baseline (1,030 B at 256 states and 4,102 B at 1,024 states).

The previously recorded 46 core cases and 12 core controls in `fresh-value-layout` retain matching core source, executable and harness fingerprints. Core inline size in that evidence remains 88 B baseline and 96 B candidate. No core timings were repeated.

## Binding hashes

| Item | SHA256 |
| --- | --- |
| full root manifest | `f61bedd6593f8c12e648ed95ed485e8b45af1819e4926dc5126ba8e525b537d6` |
| full metadata | `ec6f06c0a1c0a1eaae805de61813a61c60164321193b54e72bf64db2d6347ed6` |
| full driver metadata | `3de446f66a7239b57e85c28a4c388ac85c30698e9c01229d6dcf7b9fac5fdf7f` |
| controls root manifest | `e4769f7493a321b39db1c283d413b19b5dc3d338dfc3cce8c6b30471c3c82d46` |
| controls metadata | `4b38d8423ac916692fea085abcdc32a1edb777f7e83d17976667fef49b6ddb95` |
| controls driver metadata | `cc9de1134e5fba5e0aec230ce11f8042774c26f1c6cf4b2d2ec6403c73768f46` |
| Candidate world source | `7a2d871425e3b4e161987171f1c4d3a962804f9e98a317ab8064bd9fe0a68fdc` |
| Candidate world tests | `fac6f9b8f73e61cf3379ef645cdf6490fdc98952287f4f77404cbe5306892b7a` |
| Candidate world executable | `19a349dfc102aee8ca1b4ebce4f2fa79d248b348e362be705582126c36957843` |
| Candidate core source | `6f57faa54a563fb216507fc6616f8d38e4ce4a33b214862786ef91ace2f44d3c` |
| Candidate core executable | `75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3` |
| Candidate runner | `1f0480d51802f3c02c30be17708c33cfee44bf029052e3e2be3b82a7f4a340d5` |
| Candidate launcher | `6194a511c5b2ad305b6037b9aaf2825aef083eab210359d07cc9ce0f6518122c` |

The machine-readable post-run audit is `palette-fresh-deferred-cache-clear-audit.json`, SHA256 `25e901738429cd1178352cdfa6330938edf80da55349c48fa07f2c5076819e96`. No later candidate measurements are part of this review.
