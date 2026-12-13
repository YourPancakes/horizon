# Palette mutation comparison

6 cases; 80 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [core/read/dense/16](cases/000-core-read-dense-16.json) | get | 2.885 | 2.861 | 1.0082 | -0.809% | 8/16 |
| [core/read/dense/64](cases/001-core-read-dense-64.json) | get | 2.559 | 2.546 | 1.0050 | -0.493% | 6/16 |
| [core/read/dense/256](cases/002-core-read-dense-256.json) | get | 2.881 | 2.872 | 1.0033 | -0.328% | 6/16 |
| [world/fill/8](cases/003-world-fill-8.json) | fill_section | 34868.593 | 34725.751 | 1.0041 | -0.410% | 10/16 |
| [world/fill_run/4](cases/004-world-fill_run-4.json) | fill_run_8 | 30.631 | 30.720 | 0.9971 | +0.291% | 8/16 |
| [world/recycle/4](cases/005-world-recycle-4.json) | set | 8.798 | 8.898 | 0.9887 | +1.143% | 8/16 |
