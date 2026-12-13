# Palette mutation comparison

20 cases; 80 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [core/clone_warm/dense/16](cases/000-core-clone_warm-dense-16.json) | clone | 91.021 | 86.151 | 1.0565 | -5.351% | 1/16 |
| [core/clone_warm_and_edit/dense/16](cases/001-core-clone_warm_and_edit-dense-16.json) | clone_and_set | 91.552 | 91.206 | 1.0038 | -0.378% | 7/16 |
| [core/read/dense/16](cases/002-core-read-dense-16.json) | get | 2.927 | 2.993 | 0.9779 | +2.260% | 12/16 |
| [core/clone_warm/dense/64](cases/003-core-clone_warm-dense-64.json) | clone | 112.312 | 106.902 | 1.0506 | -4.817% | 2/16 |
| [core/clone_warm_and_edit/dense/64](cases/004-core-clone_warm_and_edit-dense-64.json) | clone_and_set | 114.327 | 111.386 | 1.0264 | -2.572% | 5/16 |
| [core/read/dense/64](cases/005-core-read-dense-64.json) | get | 2.614 | 2.614 | 0.9998 | +0.016% | 11/16 |
| [core/clone_warm/dense/256](cases/006-core-clone_warm-dense-256.json) | clone | 126.594 | 121.441 | 1.0424 | -4.071% | 1/16 |
| [core/clone_warm_and_edit/dense/256](cases/007-core-clone_warm_and_edit-dense-256.json) | clone_and_set | 212.190 | 150.208 | 1.4126 | -29.210% | 0/16 |
| [core/read/dense/256](cases/008-core-read-dense-256.json) | get | 2.997 | 2.972 | 1.0084 | -0.834% | 8/16 |
| [world/random_writes/8](cases/009-world-random_writes-8.json) | set | 6.778 | 6.691 | 1.0130 | -1.281% | 5/16 |
| [world/random_writes/16](cases/010-world-random_writes-16.json) | set | 8.155 | 8.109 | 1.0057 | -0.566% | 7/16 |
| [world/fill/4](cases/011-world-fill-4.json) | fill_section | 31067.486 | 32157.190 | 0.9661 | +3.508% | 12/16 |
| [world/fill/8](cases/012-world-fill-8.json) | fill_section | 36992.801 | 37940.138 | 0.9750 | +2.561% | 12/16 |
| [world/fill_run/4](cases/013-world-fill_run-4.json) | fill_run_8 | 32.245 | 37.434 | 0.8614 | +16.092% | 9/16 |
| [world/recycle/4](cases/014-world-recycle-4.json) | set | 8.770 | 9.027 | 0.9715 | +2.929% | 12/16 |
| [world/collapse_runs/16](cases/015-world-collapse_runs-16.json) | clear_section | 11979.611 | 12035.023 | 0.9954 | +0.463% | 8/16 |
| [world/collapse_runs/256](cases/016-world-collapse_runs-256.json) | clear_section | 13647.909 | 12966.697 | 1.0525 | -4.991% | 4/16 |
| [world/read/16](cases/017-world-read-16.json) | get | 1.295 | 1.287 | 1.0061 | -0.609% | 8/16 |
| [world/read/64](cases/018-world-read-64.json) | get | 1.804 | 1.779 | 1.0137 | -1.348% | 6/16 |
| [world/read/256](cases/019-world-read-256.json) | get | 1.339 | 1.334 | 1.0030 | -0.301% | 8/16 |
