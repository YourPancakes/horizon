# Palette mutation comparison

49 cases; 28 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [world/random_writes/1](cases/000-world-random_writes-1.json) | set | 3.692 | 2.877 | 1.2832 | -22.072% | 0/4 |
| [world/random_writes/2](cases/001-world-random_writes-2.json) | set | 5.291 | 4.945 | 1.0700 | -6.540% | 1/4 |
| [world/random_writes/3](cases/002-world-random_writes-3.json) | set | 5.697 | 5.210 | 1.0934 | -8.540% | 1/4 |
| [world/random_writes/4](cases/003-world-random_writes-4.json) | set | 5.753 | 5.262 | 1.0933 | -8.531% | 0/4 |
| [world/random_writes/8](cases/004-world-random_writes-8.json) | set | 6.398 | 5.772 | 1.1084 | -9.781% | 0/4 |
| [world/random_writes/15](cases/005-world-random_writes-15.json) | set | 7.463 | 6.857 | 1.0883 | -8.112% | 1/4 |
| [world/random_writes/16](cases/006-world-random_writes-16.json) | set | 8.266 | 7.505 | 1.1014 | -9.207% | 1/4 |
| [world/random_writes/32](cases/007-world-random_writes-32.json) | set | 10.529 | 8.463 | 1.2441 | -19.623% | 0/4 |
| [world/random_writes/33](cases/008-world-random_writes-33.json) | set | 10.564 | 8.122 | 1.3005 | -23.109% | 0/4 |
| [world/random_writes/64](cases/009-world-random_writes-64.json) | set | 20.426 | 8.732 | 2.3392 | -57.250% | 0/4 |
| [world/random_writes/128](cases/010-world-random_writes-128.json) | set | 31.845 | 8.947 | 3.5591 | -71.903% | 0/4 |
| [world/random_writes/256](cases/011-world-random_writes-256.json) | set | 55.437 | 8.938 | 6.2025 | -83.877% | 0/4 |
| [world/random_writes/1024](cases/012-world-random_writes-1024.json) | set | 182.837 | 9.079 | 20.1375 | -95.034% | 0/4 |
| [world/first_value_writes/16](cases/013-world-first_value_writes-16.json) | set | 4.304 | 3.998 | 1.0765 | -7.103% | 0/4 |
| [world/value_runs/16](cases/014-world-value_runs-16.json) | set | 5.877 | 5.397 | 1.0888 | -8.160% | 0/4 |
| [world/first_value_writes/256](cases/015-world-first_value_writes-256.json) | set | 4.207 | 3.970 | 1.0596 | -5.620% | 1/4 |
| [world/value_runs/256](cases/016-world-value_runs-256.json) | set | 6.763 | 5.388 | 1.2553 | -20.336% | 0/4 |
| [world/fill/2](cases/017-world-fill-2.json) | fill_section | 22930.147 | 21306.756 | 1.0762 | -7.080% | 0/4 |
| [world/fill/4](cases/018-world-fill-4.json) | fill_section | 29354.949 | 27845.350 | 1.0542 | -5.143% | 0/4 |
| [world/fill/8](cases/019-world-fill-8.json) | fill_section | 34643.702 | 31929.378 | 1.0850 | -7.835% | 0/4 |
| [world/fill/16](cases/020-world-fill-16.json) | fill_section | 42340.714 | 36626.725 | 1.1560 | -13.495% | 0/4 |
| [world/fill/64](cases/021-world-fill-64.json) | fill_section | 141296.425 | 88026.935 | 1.6051 | -37.701% | 0/4 |
| [world/fill/256](cases/022-world-fill-256.json) | fill_section | 431825.131 | 123449.952 | 3.4980 | -71.412% | 0/4 |
| [world/fill/1024](cases/023-world-fill-1024.json) | fill_section | 1435418.238 | 183118.125 | 7.8388 | -87.243% | 0/4 |
| [world/fill_run/2](cases/024-world-fill_run-2.json) | fill_run_8 | 28.647 | 26.705 | 1.0727 | -6.778% | 1/4 |
| [world/fill_run/4](cases/025-world-fill_run-4.json) | fill_run_8 | 29.899 | 29.862 | 1.0012 | -0.123% | 3/4 |
| [world/fill_run/8](cases/026-world-fill_run-8.json) | fill_run_8 | 31.029 | 31.833 | 0.9748 | +2.590% | 4/4 |
| [world/fill_run/16](cases/027-world-fill_run-16.json) | fill_run_8 | 34.392 | 34.043 | 1.0103 | -1.015% | 2/4 |
| [world/fill_run/32](cases/028-world-fill_run-32.json) | fill_run_8 | 86.215 | 72.564 | 1.1881 | -15.833% | 0/4 |
| [world/fill_run/33](cases/029-world-fill_run-33.json) | fill_run_8 | 88.211 | 79.177 | 1.1141 | -10.241% | 0/4 |
| [world/fill_run/64](cases/030-world-fill_run-64.json) | fill_run_8 | 102.528 | 75.063 | 1.3659 | -26.787% | 0/4 |
| [world/fill_run/128](cases/031-world-fill_run-128.json) | fill_run_8 | 137.957 | 75.039 | 1.8385 | -45.607% | 0/4 |
| [world/fill_run/256](cases/032-world-fill_run-256.json) | fill_run_8 | 102.949 | 40.994 | 2.5113 | -60.180% | 0/4 |
| [world/fill_run/1024](cases/033-world-fill_run-1024.json) | fill_run_8 | 595.940 | 77.291 | 7.7104 | -87.030% | 0/4 |
| [world/recycle/4](cases/034-world-recycle-4.json) | set | 8.734 | 8.746 | 0.9986 | +0.139% | 2/4 |
| [world/recycle/8](cases/035-world-recycle-8.json) | set | 9.786 | 8.616 | 1.1358 | -11.955% | 0/4 |
| [world/recycle/16](cases/036-world-recycle-16.json) | set | 12.030 | 10.530 | 1.1425 | -12.472% | 0/4 |
| [world/recycle/64](cases/037-world-recycle-64.json) | set | 30.064 | 16.317 | 1.8424 | -45.724% | 0/4 |
| [world/recycle/256](cases/038-world-recycle-256.json) | set | 90.089 | 16.929 | 5.3217 | -81.209% | 0/4 |
| [world/recycle/1024](cases/039-world-recycle-1024.json) | set | 311.626 | 16.807 | 18.5412 | -94.607% | 0/4 |
| [world/collapse/16](cases/040-world-collapse-16.json) | clear_section | 28263.696 | 25470.102 | 1.1097 | -9.884% | 0/4 |
| [world/collapse_runs/16](cases/041-world-collapse_runs-16.json) | clear_section | 11816.977 | 12307.584 | 0.9601 | +4.152% | 4/4 |
| [world/collapse/256](cases/042-world-collapse-256.json) | clear_section | 29623.729 | 26625.939 | 1.1126 | -10.120% | 0/4 |
| [world/collapse_runs/256](cases/043-world-collapse_runs-256.json) | clear_section | 12957.404 | 13275.620 | 0.9760 | +2.456% | 2/4 |
| [world/collapse/1024](cases/044-world-collapse-1024.json) | clear_section | 30992.529 | 28114.879 | 1.1024 | -9.285% | 1/4 |
| [world/collapse_runs/1024](cases/045-world-collapse_runs-1024.json) | clear_section | 35454.270 | 31030.462 | 1.1426 | -12.478% | 0/4 |
| [world/read/16](cases/046-world-read-16.json) | get | 1.286 | 1.272 | 1.0107 | -1.059% | 1/4 |
| [world/read/64](cases/047-world-read-64.json) | get | 1.758 | 1.763 | 0.9975 | +0.254% | 2/4 |
| [world/read/256](cases/048-world-read-256.json) | get | 1.339 | 1.321 | 1.0139 | -1.370% | 1/4 |
