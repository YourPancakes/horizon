# Palette mutation comparison

10 cases; 80 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [world/random_writes/2](cases/000-world-random_writes-2.json) | set | 5.181 | 4.773 | 1.0853 | -7.861% | 0/16 |
| [world/random_writes/8](cases/001-world-random_writes-8.json) | set | 6.470 | 5.966 | 1.0845 | -7.795% | 0/16 |
| [world/random_writes/16](cases/002-world-random_writes-16.json) | set | 7.756 | 6.911 | 1.1222 | -10.891% | 0/16 |
| [world/fill/4](cases/003-world-fill-4.json) | fill_section | 30266.205 | 28582.898 | 1.0589 | -5.562% | 2/16 |
| [world/fill/8](cases/004-world-fill-8.json) | fill_section | 35234.385 | 32725.573 | 1.0767 | -7.120% | 1/16 |
| [world/fill_run/4](cases/005-world-fill_run-4.json) | fill_run_8 | 30.392 | 31.338 | 0.9698 | +3.113% | 14/16 |
| [world/recycle/4](cases/006-world-recycle-4.json) | set | 8.645 | 8.319 | 1.0392 | -3.777% | 3/16 |
| [world/read/16](cases/007-world-read-16.json) | get | 1.312 | 1.306 | 1.0043 | -0.430% | 7/16 |
| [world/read/64](cases/008-world-read-64.json) | get | 1.780 | 1.761 | 1.0109 | -1.076% | 6/16 |
| [world/read/256](cases/009-world-read-256.json) | get | 1.318 | 1.342 | 0.9820 | +1.830% | 10/16 |
