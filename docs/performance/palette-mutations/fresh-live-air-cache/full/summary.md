# Palette mutation comparison

49 cases; 28 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [world/random_writes/1](cases/000-world-random_writes-1.json) | set | 3.723 | 2.906 | 1.2812 | -21.946% | 0/4 |
| [world/random_writes/2](cases/001-world-random_writes-2.json) | set | 5.128 | 4.790 | 1.0707 | -6.599% | 0/4 |
| [world/random_writes/3](cases/002-world-random_writes-3.json) | set | 5.449 | 5.094 | 1.0698 | -6.526% | 0/4 |
| [world/random_writes/4](cases/003-world-random_writes-4.json) | set | 5.799 | 5.428 | 1.0684 | -6.403% | 0/4 |
| [world/random_writes/8](cases/004-world-random_writes-8.json) | set | 6.511 | 6.188 | 1.0523 | -4.966% | 0/4 |
| [world/random_writes/15](cases/005-world-random_writes-15.json) | set | 7.364 | 6.734 | 1.0937 | -8.563% | 0/4 |
| [world/random_writes/16](cases/006-world-random_writes-16.json) | set | 7.658 | 7.007 | 1.0928 | -8.491% | 0/4 |
| [world/random_writes/32](cases/007-world-random_writes-32.json) | set | 10.281 | 8.488 | 1.2113 | -17.441% | 0/4 |
| [world/random_writes/33](cases/008-world-random_writes-33.json) | set | 10.623 | 8.462 | 1.2553 | -20.336% | 0/4 |
| [world/random_writes/64](cases/009-world-random_writes-64.json) | set | 16.303 | 8.273 | 1.9707 | -49.255% | 0/4 |
| [world/random_writes/128](cases/010-world-random_writes-128.json) | set | 31.892 | 8.942 | 3.5665 | -71.961% | 0/4 |
| [world/random_writes/256](cases/011-world-random_writes-256.json) | set | 52.595 | 8.364 | 6.2883 | -84.097% | 0/4 |
| [world/random_writes/1024](cases/012-world-random_writes-1024.json) | set | 182.809 | 8.979 | 20.3590 | -95.088% | 0/4 |
| [world/first_value_writes/16](cases/013-world-first_value_writes-16.json) | set | 4.473 | 4.306 | 1.0389 | -3.741% | 2/4 |
| [world/value_runs/16](cases/014-world-value_runs-16.json) | set | 6.633 | 6.221 | 1.0663 | -6.218% | 1/4 |
| [world/first_value_writes/256](cases/015-world-first_value_writes-256.json) | set | 4.572 | 4.208 | 1.0865 | -7.963% | 1/4 |
| [world/value_runs/256](cases/016-world-value_runs-256.json) | set | 7.298 | 5.938 | 1.2292 | -18.646% | 0/4 |
| [world/fill/2](cases/017-world-fill-2.json) | fill_section | 24643.185 | 22967.264 | 1.0730 | -6.801% | 1/4 |
| [world/fill/4](cases/018-world-fill-4.json) | fill_section | 30211.985 | 29672.645 | 1.0182 | -1.785% | 0/4 |
| [world/fill/8](cases/019-world-fill-8.json) | fill_section | 34710.069 | 31881.931 | 1.0887 | -8.148% | 0/4 |
| [world/fill/16](cases/020-world-fill-16.json) | fill_section | 42158.422 | 37613.545 | 1.1208 | -10.780% | 0/4 |
| [world/fill/64](cases/021-world-fill-64.json) | fill_section | 139724.443 | 88645.938 | 1.5762 | -36.557% | 0/4 |
| [world/fill/256](cases/022-world-fill-256.json) | fill_section | 438974.117 | 119991.011 | 3.6584 | -72.666% | 0/4 |
| [world/fill/1024](cases/023-world-fill-1024.json) | fill_section | 1388622.960 | 163243.676 | 8.5064 | -88.244% | 0/4 |
| [world/fill_run/2](cases/024-world-fill_run-2.json) | fill_run_8 | 29.036 | 28.173 | 1.0306 | -2.973% | 2/4 |
| [world/fill_run/4](cases/025-world-fill_run-4.json) | fill_run_8 | 31.161 | 33.045 | 0.9430 | +6.045% | 4/4 |
| [world/fill_run/8](cases/026-world-fill_run-8.json) | fill_run_8 | 32.817 | 33.411 | 0.9822 | +1.809% | 2/4 |
| [world/fill_run/16](cases/027-world-fill_run-16.json) | fill_run_8 | 39.722 | 37.667 | 1.0545 | -5.172% | 0/4 |
| [world/fill_run/32](cases/028-world-fill_run-32.json) | fill_run_8 | 86.454 | 77.836 | 1.1107 | -9.968% | 0/4 |
| [world/fill_run/33](cases/029-world-fill_run-33.json) | fill_run_8 | 91.591 | 78.464 | 1.1673 | -14.331% | 0/4 |
| [world/fill_run/64](cases/030-world-fill_run-64.json) | fill_run_8 | 106.675 | 76.194 | 1.4001 | -28.574% | 0/4 |
| [world/fill_run/128](cases/031-world-fill_run-128.json) | fill_run_8 | 141.786 | 81.406 | 1.7417 | -42.585% | 0/4 |
| [world/fill_run/256](cases/032-world-fill_run-256.json) | fill_run_8 | 101.903 | 42.846 | 2.3783 | -57.954% | 0/4 |
| [world/fill_run/1024](cases/033-world-fill_run-1024.json) | fill_run_8 | 567.373 | 80.489 | 7.0491 | -85.814% | 0/4 |
| [world/recycle/4](cases/034-world-recycle-4.json) | set | 9.096 | 8.871 | 1.0253 | -2.471% | 2/4 |
| [world/recycle/8](cases/035-world-recycle-8.json) | set | 9.974 | 9.110 | 1.0948 | -8.660% | 0/4 |
| [world/recycle/16](cases/036-world-recycle-16.json) | set | 12.111 | 10.708 | 1.1310 | -11.584% | 0/4 |
| [world/recycle/64](cases/037-world-recycle-64.json) | set | 29.163 | 16.072 | 1.8145 | -44.889% | 0/4 |
| [world/recycle/256](cases/038-world-recycle-256.json) | set | 88.784 | 16.947 | 5.2390 | -80.912% | 0/4 |
| [world/recycle/1024](cases/039-world-recycle-1024.json) | set | 308.064 | 16.445 | 18.7326 | -94.662% | 0/4 |
| [world/collapse/16](cases/040-world-collapse-16.json) | clear_section | 28365.629 | 25231.048 | 1.1242 | -11.051% | 0/4 |
| [world/collapse_runs/16](cases/041-world-collapse_runs-16.json) | clear_section | 11967.782 | 12545.864 | 0.9539 | +4.830% | 4/4 |
| [world/collapse/256](cases/042-world-collapse-256.json) | clear_section | 30111.782 | 27186.947 | 1.1076 | -9.713% | 0/4 |
| [world/collapse_runs/256](cases/043-world-collapse_runs-256.json) | clear_section | 13444.799 | 13127.114 | 1.0242 | -2.363% | 0/4 |
| [world/collapse/1024](cases/044-world-collapse-1024.json) | clear_section | 32342.019 | 28096.738 | 1.1511 | -13.126% | 0/4 |
| [world/collapse_runs/1024](cases/045-world-collapse_runs-1024.json) | clear_section | 35022.841 | 30146.348 | 1.1618 | -13.924% | 0/4 |
| [world/read/16](cases/046-world-read-16.json) | get | 1.279 | 1.278 | 1.0012 | -0.123% | 3/4 |
| [world/read/64](cases/047-world-read-64.json) | get | 1.869 | 1.823 | 1.0253 | -2.466% | 1/4 |
| [world/read/256](cases/048-world-read-256.json) | get | 1.265 | 1.279 | 0.9892 | +1.096% | 1/4 |
