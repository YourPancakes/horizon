# Palette mutation comparison

49 cases; 28 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [world/random_writes/1](cases/000-world-random_writes-1.json) | set | 3.794 | 2.910 | 1.3036 | -23.291% | 0/4 |
| [world/random_writes/2](cases/001-world-random_writes-2.json) | set | 5.314 | 5.000 | 1.0629 | -5.920% | 0/4 |
| [world/random_writes/3](cases/002-world-random_writes-3.json) | set | 5.669 | 5.327 | 1.0643 | -6.043% | 0/4 |
| [world/random_writes/4](cases/003-world-random_writes-4.json) | set | 5.824 | 5.375 | 1.0834 | -7.699% | 0/4 |
| [world/random_writes/8](cases/004-world-random_writes-8.json) | set | 6.519 | 6.005 | 1.0855 | -7.877% | 0/4 |
| [world/random_writes/15](cases/005-world-random_writes-15.json) | set | 8.008 | 6.938 | 1.1543 | -13.364% | 0/4 |
| [world/random_writes/16](cases/006-world-random_writes-16.json) | set | 7.933 | 7.005 | 1.1324 | -11.694% | 0/4 |
| [world/random_writes/32](cases/007-world-random_writes-32.json) | set | 11.159 | 8.770 | 1.2724 | -21.410% | 0/4 |
| [world/random_writes/33](cases/008-world-random_writes-33.json) | set | 11.660 | 10.805 | 1.0791 | -7.333% | 0/4 |
| [world/random_writes/64](cases/009-world-random_writes-64.json) | set | 16.783 | 8.810 | 1.9050 | -47.507% | 0/4 |
| [world/random_writes/128](cases/010-world-random_writes-128.json) | set | 31.692 | 9.100 | 3.4827 | -71.287% | 0/4 |
| [world/random_writes/256](cases/011-world-random_writes-256.json) | set | 55.637 | 9.775 | 5.6919 | -82.431% | 0/4 |
| [world/random_writes/1024](cases/012-world-random_writes-1024.json) | set | 185.427 | 9.139 | 20.2898 | -95.071% | 0/4 |
| [world/first_value_writes/16](cases/013-world-first_value_writes-16.json) | set | 4.267 | 3.921 | 1.0882 | -8.107% | 0/4 |
| [world/value_runs/16](cases/014-world-value_runs-16.json) | set | 5.743 | 5.107 | 1.1245 | -11.073% | 0/4 |
| [world/first_value_writes/256](cases/015-world-first_value_writes-256.json) | set | 4.504 | 4.176 | 1.0786 | -7.283% | 0/4 |
| [world/value_runs/256](cases/016-world-value_runs-256.json) | set | 7.120 | 5.552 | 1.2823 | -22.018% | 0/4 |
| [world/fill/2](cases/017-world-fill-2.json) | fill_section | 23666.662 | 22180.665 | 1.0670 | -6.279% | 0/4 |
| [world/fill/4](cases/018-world-fill-4.json) | fill_section | 29560.929 | 28621.977 | 1.0328 | -3.176% | 1/4 |
| [world/fill/8](cases/019-world-fill-8.json) | fill_section | 34999.276 | 32926.922 | 1.0629 | -5.921% | 1/4 |
| [world/fill/16](cases/020-world-fill-16.json) | fill_section | 43441.895 | 38020.201 | 1.1426 | -12.480% | 0/4 |
| [world/fill/64](cases/021-world-fill-64.json) | fill_section | 136454.067 | 84551.883 | 1.6139 | -38.036% | 0/4 |
| [world/fill/256](cases/022-world-fill-256.json) | fill_section | 455228.009 | 120555.790 | 3.7761 | -73.517% | 0/4 |
| [world/fill/1024](cases/023-world-fill-1024.json) | fill_section | 1401987.848 | 169538.859 | 8.2694 | -87.907% | 0/4 |
| [world/fill_run/2](cases/024-world-fill_run-2.json) | fill_run_8 | 28.347 | 27.522 | 1.0300 | -2.911% | 0/4 |
| [world/fill_run/4](cases/025-world-fill_run-4.json) | fill_run_8 | 30.654 | 31.208 | 0.9822 | +1.808% | 2/4 |
| [world/fill_run/8](cases/026-world-fill_run-8.json) | fill_run_8 | 32.183 | 33.407 | 0.9633 | +3.805% | 4/4 |
| [world/fill_run/16](cases/027-world-fill_run-16.json) | fill_run_8 | 34.969 | 35.288 | 0.9910 | +0.910% | 3/4 |
| [world/fill_run/32](cases/028-world-fill_run-32.json) | fill_run_8 | 85.152 | 75.806 | 1.1233 | -10.976% | 0/4 |
| [world/fill_run/33](cases/029-world-fill_run-33.json) | fill_run_8 | 87.929 | 73.983 | 1.1885 | -15.860% | 0/4 |
| [world/fill_run/64](cases/030-world-fill_run-64.json) | fill_run_8 | 102.115 | 76.548 | 1.3340 | -25.038% | 0/4 |
| [world/fill_run/128](cases/031-world-fill_run-128.json) | fill_run_8 | 136.742 | 72.038 | 1.8982 | -47.319% | 0/4 |
| [world/fill_run/256](cases/032-world-fill_run-256.json) | fill_run_8 | 103.321 | 41.178 | 2.5091 | -60.146% | 0/4 |
| [world/fill_run/1024](cases/033-world-fill_run-1024.json) | fill_run_8 | 571.379 | 75.521 | 7.5658 | -86.783% | 0/4 |
| [world/recycle/4](cases/034-world-recycle-4.json) | set | 9.239 | 8.480 | 1.0896 | -8.224% | 0/4 |
| [world/recycle/8](cases/035-world-recycle-8.json) | set | 9.579 | 8.945 | 1.0709 | -6.620% | 0/4 |
| [world/recycle/16](cases/036-world-recycle-16.json) | set | 11.448 | 10.557 | 1.0844 | -7.781% | 0/4 |
| [world/recycle/64](cases/037-world-recycle-64.json) | set | 28.387 | 18.473 | 1.5367 | -34.924% | 0/4 |
| [world/recycle/256](cases/038-world-recycle-256.json) | set | 89.385 | 18.543 | 4.8203 | -79.254% | 0/4 |
| [world/recycle/1024](cases/039-world-recycle-1024.json) | set | 312.242 | 17.887 | 17.4568 | -94.272% | 0/4 |
| [world/collapse/16](cases/040-world-collapse-16.json) | clear_section | 27902.970 | 25405.587 | 1.0983 | -8.950% | 0/4 |
| [world/collapse_runs/16](cases/041-world-collapse_runs-16.json) | clear_section | 11390.092 | 12032.867 | 0.9466 | +5.643% | 4/4 |
| [world/collapse/256](cases/042-world-collapse-256.json) | clear_section | 29413.619 | 27624.484 | 1.0648 | -6.083% | 0/4 |
| [world/collapse_runs/256](cases/043-world-collapse_runs-256.json) | clear_section | 12659.851 | 12947.208 | 0.9778 | +2.270% | 3/4 |
| [world/collapse/1024](cases/044-world-collapse-1024.json) | clear_section | 30909.166 | 27031.080 | 1.1435 | -12.547% | 0/4 |
| [world/collapse_runs/1024](cases/045-world-collapse_runs-1024.json) | clear_section | 34413.430 | 30842.089 | 1.1158 | -10.378% | 0/4 |
| [world/read/16](cases/046-world-read-16.json) | get | 1.246 | 1.258 | 0.9900 | +1.010% | 2/4 |
| [world/read/64](cases/047-world-read-64.json) | get | 1.786 | 1.800 | 0.9926 | +0.745% | 3/4 |
| [world/read/256](cases/048-world-read-256.json) | get | 1.327 | 1.330 | 0.9979 | +0.209% | 3/4 |
