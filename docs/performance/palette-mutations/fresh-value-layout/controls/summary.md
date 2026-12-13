# Palette mutation comparison

17 cases; 80 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [core/random_writes/dense/1](cases/000-core-random_writes-dense-1.json) | set | 2.971 | 2.031 | 1.4628 | -31.637% | 0/16 |
| [core/random_writes/dense/4](cases/001-core-random_writes-dense-4.json) | set | 6.970 | 5.873 | 1.1867 | -15.730% | 0/16 |
| [core/random_writes/dense/16](cases/002-core-random_writes-dense-16.json) | set | 9.246 | 8.291 | 1.1152 | -10.327% | 1/16 |
| [core/clone_warm/dense/16](cases/003-core-clone_warm-dense-16.json) | clone | 88.169 | 88.291 | 0.9986 | +0.139% | 7/16 |
| [core/clone_warm_and_edit/dense/16](cases/004-core-clone_warm_and_edit-dense-16.json) | clone_and_set | 91.124 | 87.910 | 1.0366 | -3.527% | 0/16 |
| [core/read/dense/16](cases/005-core-read-dense-16.json) | get | 2.887 | 2.739 | 1.0540 | -5.128% | 1/16 |
| [core/clone_warm/dense/64](cases/006-core-clone_warm-dense-64.json) | clone | 116.050 | 110.047 | 1.0546 | -5.173% | 3/16 |
| [core/clone_warm_and_edit/dense/64](cases/007-core-clone_warm_and_edit-dense-64.json) | clone_and_set | 114.504 | 112.796 | 1.0151 | -1.492% | 5/16 |
| [core/read/dense/64](cases/008-core-read-dense-64.json) | get | 2.737 | 2.727 | 1.0037 | -0.372% | 8/16 |
| [core/clone_warm/dense/256](cases/009-core-clone_warm-dense-256.json) | clone | 129.913 | 127.122 | 1.0220 | -2.148% | 9/16 |
| [core/clone_warm_and_edit/dense/256](cases/010-core-clone_warm_and_edit-dense-256.json) | clone_and_set | 202.683 | 139.890 | 1.4489 | -30.981% | 0/16 |
| [core/read/dense/256](cases/011-core-read-dense-256.json) | get | 2.909 | 2.792 | 1.0419 | -4.018% | 4/16 |
| [world/random_writes/16](cases/012-world-random_writes-16.json) | set | 8.151 | 7.287 | 1.1186 | -10.600% | 1/16 |
| [world/fill/4](cases/013-world-fill-4.json) | fill_section | 31077.356 | 30534.795 | 1.0178 | -1.746% | 6/16 |
| [world/fill/8](cases/014-world-fill-8.json) | fill_section | 35144.332 | 34390.880 | 1.0219 | -2.144% | 5/16 |
| [world/fill_run/4](cases/015-world-fill_run-4.json) | fill_run_8 | 30.916 | 30.055 | 1.0286 | -2.782% | 6/16 |
| [world/recycle/4](cases/016-world-recycle-4.json) | set | 8.622 | 8.690 | 0.9922 | +0.786% | 8/16 |
