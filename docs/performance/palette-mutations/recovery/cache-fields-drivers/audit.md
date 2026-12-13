# Cache-field comparison: independent archive audit

Post-run audit of candidate `9483ad90b70d45dba103f9bb82a6271d19b9743b` against baseline `e25c1ce0419077fbf96cf33d0b7d2299fbb455d4`. This is a derived review of completed records. No raw records or measured summaries were rewritten. No additional timed runs were performed for this audit.

## Verification

All checks passed: every manifest page/artifact hash and byte count, raw stdout/stderr hashes, ABBA ordering, sample counts, benchmark medians/MAD, pooled medians/MAD, pair ratios/directions, return sums, cell/serialization digests, and all six independent literal-clear expectations. The three harness/support sources match between revisions. Recorded source/binary/runner fingerprints stayed unchanged during both campaigns. The current core executable also matches the preserved core evidence.

Both runner children received one unchanged captured environment, with SHA256 `ce8779daae8645f350261809d048572e3ba47c34fc0bcb4cd87a23c005ae4455`. Only nonsecret allowlisted performance values and this digest are retained in driver metadata. Normal ASLR and CPU 0 affinity were used; affinity does not establish exclusive host access.

The actual parent launcher is `run_palette_world_pair_batch.py`, SHA256 `93629b8e8e609b482be2a8f4375a272800d5db39ec66c9ffb954e0cd8e2046d6`. The original external driver files are `palette-fresh-cache-fields-{full,controls}.{json,stdout.log,stderr.log}`. Both exits were zero and both stderr logs were empty.

## Counts and actual durations

| Dataset | Cases | Timed processes | Timed samples | Calibration samples | Hashed artifacts | Artifact bytes | Actual sample min / median / max | Driver wall time |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- | ---: |
| full | 49 | 392 | 2744 | 98 | 153 | 949,318 | 7.625 / 20.089 / 396.212 ms | 182.706 s |
| controls | 10 | 320 | 1600 | 98 | 96 | 711,358 | 27.367 / 49.822 / 228.904 ms | 75.560 s |

The full run used a 20 ms target, seven samples per pass and two ABBA cycles. The ten controls used a 50 ms target, five samples per pass and eight ABBA cycles. Duration targets are calibration estimates, not minimums; no samples were filtered. Artifact counts exclude root manifests/index pages. All 4,344 timed samples and 196 calibration samples are retained.

## Every adverse full-comparison median

Positive time change means candidate/baseline minus one. Pair ratios are baseline/candidate, so a ratio below one means slower. Comparisons below are against the baseline recorded in the same campaign; no uncalibrated timing difference between campaigns is treated as a code effect.

| Case | Operation | Baseline ns | Candidate ns | Time change | Slower pairs | Pair ratio range |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| `world/fill_run/4` | fill_run_8 | 30.654 | 31.208 | +1.808% | 2/4 | 0.933653–1.067700 |
| `world/fill_run/8` | fill_run_8 | 32.183 | 33.407 | +3.805% | 4/4 | 0.915606–0.996977 |
| `world/fill_run/16` | fill_run_8 | 34.969 | 35.288 | +0.910% | 3/4 | 0.936502–1.009086 |
| `world/collapse_runs/16` | clear_section | 11390.092 | 12032.867 | +5.643% | 4/4 | 0.856101–0.964825 |
| `world/collapse_runs/256` | clear_section | 12659.851 | 12947.208 | +2.270% | 3/4 | 0.946988–1.012261 |
| `world/read/16` | get | 1.246 | 1.258 | +1.010% | 2/4 | 0.981568–1.045938 |
| `world/read/64` | get | 1.786 | 1.800 | +0.745% | 3/4 | 0.986127–1.037332 |
| `world/read/256` | get | 1.327 | 1.330 | +0.209% | 3/4 | 0.972520–1.021150 |

## Complete predefined controls

| Case | Operation | Baseline ns | Candidate ns | Time change | Slower pairs | Pair ratio range |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| `world/random_writes/2` | set | 5.181 | 4.773 | -7.861% | 0/16 | 1.031437–1.444667 |
| `world/random_writes/8` | set | 6.470 | 5.966 | -7.795% | 0/16 | 1.060680–1.162146 |
| `world/random_writes/16` | set | 7.756 | 6.911 | -10.891% | 0/16 | 1.013681–1.212580 |
| `world/fill/4` | fill_section | 30266.205 | 28582.898 | -5.562% | 2/16 | 0.941678–1.148308 |
| `world/fill/8` | fill_section | 35234.385 | 32725.573 | -7.120% | 1/16 | 0.982228–1.124539 |
| `world/fill_run/4` | fill_run_8 | 30.392 | 31.338 | +3.113% | 14/16 | 0.764589–1.208968 |
| `world/recycle/4` | set | 8.645 | 8.319 | -3.777% | 3/16 | 0.936995–1.279714 |
| `world/read/16` | get | 1.312 | 1.306 | -0.430% | 7/16 | 0.903019–1.064640 |
| `world/read/64` | get | 1.780 | 1.761 | -1.076% | 6/16 | 0.940547–1.037099 |
| `world/read/256` | get | 1.318 | 1.342 | +1.830% | 10/16 | 0.766775–1.090541 |

The full comparison has eight higher pooled medians; fill-run/8 and clear-by-runs/16 are slower in all four adjacent pairs. The longer fill-run/4 control is slower in 14/16 pairs. Read/256 is also adverse in the longer controls, with 10/16 slower pairs. These signals remain unresolved by this batch; no general zero-regression claim is supported. The ten-case control set does not include fill-run/8, fill-run/16 or either adverse run-clear case, so those primary observations cannot be described as resolved by it.

## Memory and retained core evidence

All 49 world memory observations match the prior value/layout archive exactly, and all ten controls match the corresponding new full cases. World inline size remains 176 B in both revisions. Packed-storage bytes remain unchanged. Uniform/small palettes retain baseline heap accounting; warm large indexes retain their documented memory cost (4,120 B at 1,024 states). Clearing releases the index and packed storage; palette/free-list retained capacities still match baseline, including 1,030 B for 256 states and 4,102 B for 1,024 states.

No core workloads were timed. The unchanged core source/executable/harness fingerprints bind the previously measured 46 core cases and 12 core controls in `fresh-value-layout`. Core inline size in that evidence remains 88 B baseline and 96 B candidate. No component benchmark establishes whole-game FPS or tick-time change.

## Binding hashes

| Item | SHA256 |
| --- | --- |
| full root manifest | `e734b7833c23602a68c3b2ad98f24bf5725ed91b736484780bb074f44cde23d1` |
| full metadata | `bbb9da40b6c42f2cb315225ead34bbb7beb535ddb4a521d9a470220fb213762e` |
| full driver metadata | `c2fc4f741f1ff8dbd47655d34c715d8c98df6ca01de7ee99fcb5d6d4ad435353` |
| controls root manifest | `9f335cdb0e728d0bef9394c2c51d7170446bc697a055871e84ae865d0800825b` |
| controls metadata | `8cc30f314a8143d44b5e4c4b5d3663b05076315a6100ae6449ec700d7991999c` |
| controls driver metadata | `67b881b3c43a6ccde7967ac8343143595a038f575491c145dc483cf35d7c6152` |
| Candidate world source | `b831b12399e19e7418d8eebf2432d8d07f12d1c587cc80f4c7c1b910a5dd45d1` |
| Candidate world executable | `e713c362cd2d0772dfcd47fa86428095d17bbb3a427674e1192f7f36d8e13fe1` |
| Candidate core source | `6f57faa54a563fb216507fc6616f8d38e4ce4a33b214862786ef91ace2f44d3c` |
| Candidate core executable | `75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3` |
| Baseline world executable | `a5ca58f548ab55ddc6fa3d1aac43efcdaf0d93875931ce6ae84532aa7b5a6b9e` |
| Comparison runner | `1f0480d51802f3c02c30be17708c33cfee44bf029052e3e2be3b82a7f4a340d5` |
