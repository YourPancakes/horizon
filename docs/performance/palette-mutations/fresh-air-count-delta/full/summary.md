# Palette mutation comparison

49 cases; 28 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [world/random_writes/1](cases/000-world-random_writes-1.json) | set | 3.681 | 2.884 | 1.2761 | -21.638% | 0/4 |
| [world/random_writes/2](cases/001-world-random_writes-2.json) | set | 5.258 | 4.944 | 1.0636 | -5.981% | 0/4 |
| [world/random_writes/3](cases/002-world-random_writes-3.json) | set | 5.553 | 5.096 | 1.0897 | -8.229% | 0/4 |
| [world/random_writes/4](cases/003-world-random_writes-4.json) | set | 5.926 | 5.509 | 1.0756 | -7.029% | 0/4 |
| [world/random_writes/8](cases/004-world-random_writes-8.json) | set | 6.556 | 5.989 | 1.0947 | -8.652% | 0/4 |
| [world/random_writes/15](cases/005-world-random_writes-15.json) | set | 7.813 | 6.965 | 1.1217 | -10.848% | 0/4 |
| [world/random_writes/16](cases/006-world-random_writes-16.json) | set | 7.495 | 6.903 | 1.0858 | -7.903% | 0/4 |
| [world/random_writes/32](cases/007-world-random_writes-32.json) | set | 10.439 | 8.203 | 1.2726 | -21.419% | 0/4 |
| [world/random_writes/33](cases/008-world-random_writes-33.json) | set | 10.580 | 8.099 | 1.3063 | -23.451% | 0/4 |
| [world/random_writes/64](cases/009-world-random_writes-64.json) | set | 16.645 | 8.679 | 1.9178 | -47.856% | 0/4 |
| [world/random_writes/128](cases/010-world-random_writes-128.json) | set | 31.960 | 8.490 | 3.7645 | -73.436% | 0/4 |
| [world/random_writes/256](cases/011-world-random_writes-256.json) | set | 53.217 | 9.632 | 5.5251 | -81.901% | 0/4 |
| [world/random_writes/1024](cases/012-world-random_writes-1024.json) | set | 183.497 | 9.721 | 18.8759 | -94.702% | 0/4 |
| [world/first_value_writes/16](cases/013-world-first_value_writes-16.json) | set | 4.307 | 4.024 | 1.0703 | -6.569% | 0/4 |
| [world/value_runs/16](cases/014-world-value_runs-16.json) | set | 5.837 | 5.194 | 1.1238 | -11.020% | 0/4 |
| [world/first_value_writes/256](cases/015-world-first_value_writes-256.json) | set | 4.305 | 4.142 | 1.0392 | -3.777% | 1/4 |
| [world/value_runs/256](cases/016-world-value_runs-256.json) | set | 7.393 | 5.397 | 1.3697 | -26.991% | 0/4 |
| [world/fill/2](cases/017-world-fill-2.json) | fill_section | 24431.798 | 22247.529 | 1.0982 | -8.940% | 0/4 |
| [world/fill/4](cases/018-world-fill-4.json) | fill_section | 29945.018 | 28921.308 | 1.0354 | -3.419% | 0/4 |
| [world/fill/8](cases/019-world-fill-8.json) | fill_section | 34777.093 | 31862.614 | 1.0915 | -8.380% | 0/4 |
| [world/fill/16](cases/020-world-fill-16.json) | fill_section | 45369.262 | 41086.144 | 1.1042 | -9.441% | 0/4 |
| [world/fill/64](cases/021-world-fill-64.json) | fill_section | 134642.104 | 88276.258 | 1.5252 | -34.436% | 0/4 |
| [world/fill/256](cases/022-world-fill-256.json) | fill_section | 426386.378 | 118453.793 | 3.5996 | -72.219% | 0/4 |
| [world/fill/1024](cases/023-world-fill-1024.json) | fill_section | 1341719.984 | 160079.523 | 8.3816 | -88.069% | 0/4 |
| [world/fill_run/2](cases/024-world-fill_run-2.json) | fill_run_8 | 30.017 | 29.372 | 1.0219 | -2.147% | 2/4 |
| [world/fill_run/4](cases/025-world-fill_run-4.json) | fill_run_8 | 35.969 | 37.035 | 0.9712 | +2.964% | 3/4 |
| [world/fill_run/8](cases/026-world-fill_run-8.json) | fill_run_8 | 32.783 | 32.197 | 1.0182 | -1.786% | 2/4 |
| [world/fill_run/16](cases/027-world-fill_run-16.json) | fill_run_8 | 36.146 | 35.575 | 1.0160 | -1.578% | 1/4 |
| [world/fill_run/32](cases/028-world-fill_run-32.json) | fill_run_8 | 87.507 | 79.058 | 1.1069 | -9.656% | 0/4 |
| [world/fill_run/33](cases/029-world-fill_run-33.json) | fill_run_8 | 86.150 | 72.230 | 1.1927 | -16.159% | 0/4 |
| [world/fill_run/64](cases/030-world-fill_run-64.json) | fill_run_8 | 103.349 | 72.907 | 1.4175 | -29.455% | 0/4 |
| [world/fill_run/128](cases/031-world-fill_run-128.json) | fill_run_8 | 142.116 | 74.629 | 1.9043 | -47.487% | 0/4 |
| [world/fill_run/256](cases/032-world-fill_run-256.json) | fill_run_8 | 105.450 | 40.343 | 2.6139 | -61.743% | 0/4 |
| [world/fill_run/1024](cases/033-world-fill_run-1024.json) | fill_run_8 | 555.958 | 76.132 | 7.3026 | -86.306% | 0/4 |
| [world/recycle/4](cases/034-world-recycle-4.json) | set | 8.477 | 8.293 | 1.0222 | -2.172% | 1/4 |
| [world/recycle/8](cases/035-world-recycle-8.json) | set | 9.746 | 9.103 | 1.0706 | -6.595% | 0/4 |
| [world/recycle/16](cases/036-world-recycle-16.json) | set | 11.811 | 10.639 | 1.1102 | -9.927% | 0/4 |
| [world/recycle/64](cases/037-world-recycle-64.json) | set | 30.219 | 16.868 | 1.7915 | -44.182% | 0/4 |
| [world/recycle/256](cases/038-world-recycle-256.json) | set | 89.226 | 16.530 | 5.3979 | -81.474% | 0/4 |
| [world/recycle/1024](cases/039-world-recycle-1024.json) | set | 309.206 | 16.389 | 18.8669 | -94.700% | 0/4 |
| [world/collapse/16](cases/040-world-collapse-16.json) | clear_section | 28845.601 | 26258.229 | 1.0985 | -8.970% | 0/4 |
| [world/collapse_runs/16](cases/041-world-collapse_runs-16.json) | clear_section | 11462.249 | 10967.262 | 1.0451 | -4.318% | 2/4 |
| [world/collapse/256](cases/042-world-collapse-256.json) | clear_section | 28826.203 | 26051.560 | 1.1065 | -9.625% | 0/4 |
| [world/collapse_runs/256](cases/043-world-collapse_runs-256.json) | clear_section | 12840.539 | 11783.671 | 1.0897 | -8.231% | 0/4 |
| [world/collapse/1024](cases/044-world-collapse-1024.json) | clear_section | 31162.228 | 28092.367 | 1.1093 | -9.851% | 1/4 |
| [world/collapse_runs/1024](cases/045-world-collapse_runs-1024.json) | clear_section | 35334.382 | 31211.041 | 1.1321 | -11.669% | 0/4 |
| [world/read/16](cases/046-world-read-16.json) | get | 1.330 | 1.318 | 1.0087 | -0.859% | 3/4 |
| [world/read/64](cases/047-world-read-64.json) | get | 1.801 | 1.856 | 0.9706 | +3.028% | 2/4 |
| [world/read/256](cases/048-world-read-256.json) | get | 1.261 | 1.275 | 0.9888 | +1.136% | 4/4 |
