# Palette mutation comparison

14 cases; 80 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [world/random_writes/2](cases/000-world-random_writes-2.json) | set | 5.260 | 4.843 | 1.0861 | -7.929% | 1/16 |
| [world/random_writes/8](cases/001-world-random_writes-8.json) | set | 6.600 | 6.079 | 1.0858 | -7.906% | 0/16 |
| [world/random_writes/16](cases/002-world-random_writes-16.json) | set | 7.765 | 6.925 | 1.1213 | -10.815% | 1/16 |
| [world/fill/4](cases/003-world-fill-4.json) | fill_section | 29993.741 | 28922.565 | 1.0370 | -3.571% | 3/16 |
| [world/fill/8](cases/004-world-fill-8.json) | fill_section | 34461.507 | 31907.433 | 1.0800 | -7.411% | 1/16 |
| [world/fill_run/4](cases/005-world-fill_run-4.json) | fill_run_8 | 30.390 | 30.165 | 1.0075 | -0.741% | 11/16 |
| [world/fill_run/8](cases/006-world-fill_run-8.json) | fill_run_8 | 32.308 | 33.914 | 0.9526 | +4.972% | 11/16 |
| [world/fill_run/16](cases/007-world-fill_run-16.json) | fill_run_8 | 35.008 | 35.137 | 0.9963 | +0.367% | 9/16 |
| [world/recycle/4](cases/008-world-recycle-4.json) | set | 9.038 | 8.575 | 1.0539 | -5.113% | 1/16 |
| [world/collapse_runs/16](cases/009-world-collapse_runs-16.json) | clear_section | 12100.489 | 12247.661 | 0.9880 | +1.216% | 8/16 |
| [world/collapse_runs/256](cases/010-world-collapse_runs-256.json) | clear_section | 13016.740 | 12642.234 | 1.0296 | -2.877% | 4/16 |
| [world/read/16](cases/011-world-read-16.json) | get | 1.370 | 1.362 | 1.0065 | -0.644% | 6/16 |
| [world/read/64](cases/012-world-read-64.json) | get | 1.756 | 1.745 | 1.0064 | -0.638% | 6/16 |
| [world/read/256](cases/013-world-read-256.json) | get | 1.310 | 1.312 | 0.9983 | +0.174% | 9/16 |
