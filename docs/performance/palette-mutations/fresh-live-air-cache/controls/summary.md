# Palette mutation comparison

14 cases; 80 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [world/random_writes/2](cases/000-world-random_writes-2.json) | set | 5.265 | 4.835 | 1.0888 | -8.159% | 0/16 |
| [world/random_writes/8](cases/001-world-random_writes-8.json) | set | 6.471 | 5.987 | 1.0808 | -7.477% | 0/16 |
| [world/random_writes/16](cases/002-world-random_writes-16.json) | set | 7.725 | 6.974 | 1.1077 | -9.721% | 1/16 |
| [world/fill/4](cases/003-world-fill-4.json) | fill_section | 29770.638 | 28726.999 | 1.0363 | -3.506% | 1/16 |
| [world/fill/8](cases/004-world-fill-8.json) | fill_section | 34616.308 | 31546.321 | 1.0973 | -8.869% | 0/16 |
| [world/fill_run/4](cases/005-world-fill_run-4.json) | fill_run_8 | 30.130 | 30.187 | 0.9981 | +0.190% | 10/16 |
| [world/fill_run/8](cases/006-world-fill_run-8.json) | fill_run_8 | 31.801 | 33.162 | 0.9590 | +4.279% | 11/16 |
| [world/fill_run/16](cases/007-world-fill_run-16.json) | fill_run_8 | 34.940 | 34.793 | 1.0042 | -0.419% | 8/16 |
| [world/recycle/4](cases/008-world-recycle-4.json) | set | 8.545 | 8.233 | 1.0378 | -3.645% | 3/16 |
| [world/collapse_runs/16](cases/009-world-collapse_runs-16.json) | clear_section | 11605.436 | 11862.635 | 0.9783 | +2.216% | 11/16 |
| [world/collapse_runs/256](cases/010-world-collapse_runs-256.json) | clear_section | 12842.401 | 12693.219 | 1.0118 | -1.162% | 5/16 |
| [world/read/16](cases/011-world-read-16.json) | get | 1.269 | 1.261 | 1.0058 | -0.580% | 5/16 |
| [world/read/64](cases/012-world-read-64.json) | get | 1.784 | 1.766 | 1.0097 | -0.964% | 4/16 |
| [world/read/256](cases/013-world-read-256.json) | get | 1.309 | 1.305 | 1.0037 | -0.366% | 5/16 |
