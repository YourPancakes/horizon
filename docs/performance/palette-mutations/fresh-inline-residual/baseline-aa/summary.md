# Palette mutation comparison

6 cases; 80 samples per revision and case. Every sample is retained.

Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.
Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.
These component workloads do not establish a whole-game FPS or tick-time change.

| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [core/read/dense/16](cases/000-core-read-dense-16.json) | get | 2.824 | 2.832 | 0.9972 | +0.277% | 7/16 |
| [core/read/dense/64](cases/001-core-read-dense-64.json) | get | 2.615 | 2.616 | 0.9997 | +0.028% | 7/16 |
| [core/read/dense/256](cases/002-core-read-dense-256.json) | get | 2.882 | 2.937 | 0.9813 | +1.903% | 13/16 |
| [world/fill/8](cases/003-world-fill-8.json) | fill_section | 34265.368 | 33853.316 | 1.0122 | -1.203% | 7/16 |
| [world/fill_run/4](cases/004-world-fill_run-4.json) | fill_run_8 | 29.993 | 29.568 | 1.0144 | -1.419% | 4/16 |
| [world/recycle/4](cases/005-world-recycle-4.json) | set | 8.698 | 8.399 | 1.0355 | -3.427% | 4/16 |
