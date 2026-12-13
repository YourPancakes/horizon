# Value/layout comparison: independent archive audit

This is a post-run, read-only audit of the completed measurements at candidate commit `4b3aba973bd0a6b5d314fd91c394149d66ad5c11`. It is a derived review, not an original timing record. No samples, metadata, summaries or source files were changed. No additional timed runs were performed during this audit.

## Scope and provenance

The baseline is `e25c1ce0419077fbf96cf33d0b7d2299fbb455d4`. The two archives are `docs/performance/palette-mutations/fresh-value-layout/full` and `docs/performance/palette-mutations/fresh-value-layout/controls`.

Both campaigns ran sequentially from one parent process and received the same unchanged captured environment. Their recorded full-environment SHA256 is `afaed74a1c87296356e2a15f0f1a2c638a215ad0a228d028b00f87b7441531eb`. The driver metadata stores only the approved nonsecret performance-variable allowlist and the full-environment digest. Full environment values were not published. Normal ASLR and CPU 0 affinity were used; affinity is not a claim of exclusive host access.

The parent launcher was executed inline and was not saved as a separate file. The original driver manifests preserve the exact child commands, timing boundaries, exit status, shared environment digest and log hashes. A later world-only launcher is a separate artifact and must not be represented as the original launcher.

The original external driver artifacts are:

- `palette-fresh-value-layout-full-driver.json`
- `palette-fresh-value-layout-full-driver.stdout.log`
- `palette-fresh-value-layout-full-driver.stderr.log`
- `palette-fresh-value-layout-controls-driver.json`
- `palette-fresh-value-layout-controls-driver.stdout.log`
- `palette-fresh-value-layout-controls-driver.stderr.log`

## Verification result

All independent checks passed. The audit verified every manifest-page and artifact byte count/SHA256, exact raw stdout/stderr hashes, complete ABBA order, sample counts, process medians, pooled medians, MADs, adjacent-pair ratios and direction counts. It recomputed all reported summaries from the retained raw samples rather than trusting the Markdown tables.

Return sums, cell digests and wire/NBT digests matched between revisions and passes. All six whole-section-clear cases also matched their independently expected return sums and literal uniform-content digests. Both revisions used identical copies of the three benchmark/support sources. Recorded source, executable and runner fingerprints were unchanged between each campaign's start and end. Driver output hashes and the shared environment hash also matched.

| Dataset | Cases | Timed processes | Timed samples | Calibration samples | Hashed artifacts | Artifact bytes | Largest artifact |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Full | 95 | 760 | 5,320 | 190 | 293 | 1,775,015 | 36,421 B |
| Controls | 17 | 544 | 2,720 | 190 | 161 | 1,176,663 | 36,413 B |
| Total | 112 case observations | 1,304 | 8,040 | 380 | 454 | 2,951,678 | 36,421 B |

Artifact counts and bytes exclude the root manifests and their index pages. The full archive additionally contains three manifest files; the controls archive contains two. Both driver exit codes were zero, and both stderr logs are empty.

| Dataset | Target | Samples/pass | ABBA cycles | Actual sample minimum / median / maximum | Sum of measured sample durations | Driver wall time |
| --- | ---: | ---: | ---: | --- | ---: | ---: |
| Full | 20 ms | 7 | 2 | 10.818 / 21.033 / 456.779 ms | 204.009 s | 326.548 s |
| Controls | 50 ms | 5 | 8 | 25.796 / 51.170 / 98.574 ms | 136.085 s | 155.168 s |

The target controls calibration, not a guaranteed minimum duration. Every shorter or longer sample is retained.

## Every higher pooled median in the full comparison

Time change is candidate/baseline minus one. Positive means slower. Adjacent-pair ratios are baseline/candidate; a ratio below one means slower. These are descriptive comparisons, without a formal equivalence or zero-regression claim.

| Case | Baseline ns/operation | Candidate ns/operation | Time change | Slower pairs | Pair ratio range |
| --- | ---: | ---: | ---: | ---: | --- |
| `core/clone_warm_and_edit/dense/16` | 94.467 | 96.366 | +2.010% | 2/4 | 0.903085–1.016514 |
| `world/random_writes/2` | 5.505 | 5.810 | +5.536% | 3/4 | 0.820212–1.049823 |
| `world/fill/4` | 30,452.215 | 30,704.708 | +0.829% | 2/4 | 0.885607–1.065770 |
| `world/fill/8` | 35,548.503 | 37,055.377 | +4.239% | 3/4 | 0.876334–1.037706 |
| `world/read/64` | 1.784 | 1.792 | +0.401% | 3/4 | 0.985948–1.009616 |

The remaining 90 full-comparison pooled medians were lower. No full-comparison case was slower in all four adjacent pairs. The five adverse observations above remain part of the primary evidence; longer controls do not erase them.

## Complete predefined control set

| Case | Time change | Slower pairs | Pair ratio range |
| --- | ---: | ---: | --- |
| `core/random_writes/dense/1` | −31.637% | 0/16 | 1.257467–1.530605 |
| `core/random_writes/dense/4` | −15.730% | 0/16 | 1.157279–1.257375 |
| `core/random_writes/dense/16` | −10.327% | 1/16 | 0.987473–1.311977 |
| `core/clone_warm/dense/16` | +0.139% | 7/16 | 0.878534–1.098395 |
| `core/clone_warm_and_edit/dense/16` | −3.527% | 0/16 | 1.001973–1.108044 |
| `core/read/dense/16` | −5.128% | 1/16 | 0.954990–1.108611 |
| `core/clone_warm/dense/64` | −5.173% | 3/16 | 0.902950–1.209968 |
| `core/clone_warm_and_edit/dense/64` | −1.492% | 5/16 | 0.935113–1.081788 |
| `core/read/dense/64` | −0.372% | 8/16 | 0.940168–1.073704 |
| `core/clone_warm/dense/256` | −2.148% | 9/16 | 0.836316–1.086874 |
| `core/clone_warm_and_edit/dense/256` | −30.981% | 0/16 | 1.370081–1.586979 |
| `core/read/dense/256` | −4.018% | 4/16 | 0.910534–1.161384 |
| `world/random_writes/16` | −10.600% | 1/16 | 0.892924–1.213747 |
| `world/fill/4` | −1.746% | 6/16 | 0.955160–1.142361 |
| `world/fill/8` | −2.144% | 5/16 | 0.959163–1.068756 |
| `world/fill_run/4` | −2.782% | 6/16 | 0.776092–1.353006 |
| `world/recycle/4` | +0.786% | 8/16 | 0.727707–1.029222 |

The control negatives are clone-only/16 and recycle/4, both with mixed paired directions. Clone-only/256 has a lower pooled median but 9/16 slower pairs; that discrepancy is preserved. The world random/2 primary signal was not among these 17 controls and must not be described as resolved by them.

Representative full-comparison ratios were 1.415× for core uniform writes, 1.175× for core four-value writes, 1.135× for core 16-value writes, 11.246× for core 256-value writes, and 17.938× for core growth from 128 values. World 1,024-value random writes, fill and recycle measured 18.310×, 8.066× and 17.038× respectively. Each of these examples had zero slower pairs out of four. Component benchmarks do not establish an overall game FPS or tick-time improvement.

## Memory

Every memory observation in the 95-case archive matches the earlier `fresh-inline` archive exactly; the 17 controls also match their corresponding full cases. Core inline storage is 88 B at baseline and 96 B in the candidate. World inline storage remains 176 B in both revisions.

Uniform and small palettes have unchanged heap accounting. Warm core indexes at 32/64/128/256 values add 152/280/536/1,048 B; the world 1,024-value index adds 4,120 B. Core read-only and cloned results avoid the warm index allocation. Packed-storage bytes are unchanged. Full clears release the index and packed storage; retained palette/free-list capacity matches baseline, including 1,030 B after clearing 256 values and 4,102 B after clearing 1,024 values.

## Binding hashes

| Item | SHA256 |
| --- | --- |
| Full root manifest | `4251307643bedadda29bd0702babc27d2fd562ba75373e43dc9cb8eaa4a50d6c` |
| Full metadata | `a272dcd3dec1311c11a79ff030b8f3090185eae2f2466c52241e2cca16c46d73` |
| Controls root manifest | `c335fadf0821ab64a36b7dfb3ce1929dfc25632c385989c14f23f51fe1763adf` |
| Controls metadata | `b1c5d3b7a3c13044605773bdd65070c6a502e959304d74507ecbfd7573b4af8d` |
| Comparison runner | `1f0480d51802f3c02c30be17708c33cfee44bf029052e3e2be3b82a7f4a340d5` |
| Candidate core source | `6f57faa54a563fb216507fc6616f8d38e4ce4a33b214862786ef91ace2f44d3c` |
| Candidate world source | `6d047f55285d4ad2276e716f59f212bfc5c52f0d007f579b8311149a5f35db82` |
| Candidate core executable | `75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3` |
| Candidate world executable | `f8a8bed7eb9f5281c8a9bd0f405f58c284980d3109580581d6a339e2ffa79af2` |
| Baseline core executable | `375bf6d2c9011aa15134fca911b4a5584cd8f10dda0c94d4e025afae1a2a4805` |
| Baseline world executable | `a5ca58f548ab55ddc6fa3d1aac43efcdaf0d93875931ce6ae84532aa7b5a6b9e` |

The planned next comparison concerns a new world-cache representation and requires a new source/build checkpoint. The existing 46 core cases and 12 core controls remain reusable only while their source, executable and harness fingerprints remain identical. No next-candidate timing was included in this audit.
