# Palette mutation longer controls

All cases are retained. Speedup is baseline median divided by candidate median; values below one are regressions. These are storage microbenchmarks, not whole-game measurements.

Affinity was pinned, but an exclusive CPU reservation was not established. Some primary pass medians varied substantially; the raw samples, per-pass medians and longer supplementary control suite are retained so those cases can be assessed without discarding data.

## paletted_mutation_bench / read

3 cases, 14 samples per revision; 4096 rounds per sample. All return, values and serialization digests match across all four passes.

| Case | Baseline ns | Candidate ns | Speedup | Baseline MAD | Candidate MAD |
| --- | ---: | ---: | ---: | ---: | ---: |
| read/dense/16 | 2.827 | 2.779 | 1.017× | 0.061 | 0.015 |
| read/dense/64 | 2.546 | 2.510 | 1.014× | 0.036 | 0.018 |
| read/dense/256 | 2.819 | 2.814 | 1.002× | 0.034 | 0.039 |

## paletted_mutation_bench / clone

6 cases, 14 samples per revision; 256 rounds per sample. All return, values and serialization digests match across all four passes.

| Case | Baseline ns | Candidate ns | Speedup | Baseline MAD | Candidate MAD |
| --- | ---: | ---: | ---: | ---: | ---: |
| clone_warm/dense/16 | 85.780 | 82.125 | 1.045× | 1.344 | 2.119 |
| clone_warm_and_edit/dense/16 | 86.529 | 88.523 | 0.977× | 4.428 | 1.415 |
| clone_warm/dense/64 | 103.262 | 96.441 | 1.071× | 5.005 | 2.251 |
| clone_warm_and_edit/dense/64 | 101.655 | 100.740 | 1.009× | 1.104 | 1.900 |
| clone_warm/dense/256 | 122.359 | 114.438 | 1.069× | 3.941 | 1.046 |
| clone_warm_and_edit/dense/256 | 161.421 | 160.409 | 1.006× | 3.793 | 1.022 |

## paletted_mutation_bench / biome

8 cases, 14 samples per revision; 256 rounds per sample. All return, values and serialization digests match across all four passes.

| Case | Baseline ns | Candidate ns | Speedup | Baseline MAD | Candidate MAD |
| --- | ---: | ---: | ---: | ---: | ---: |
| random_writes/biome/1 | 2.779 | 3.061 | 0.908× | 0.023 | 0.039 |
| random_writes/biome/4 | 6.877 | 6.776 | 1.015× | 0.155 | 0.030 |
| random_writes/biome/8 | 6.719 | 6.859 | 0.980× | 0.076 | 0.074 |
| random_writes/biome/16 | 5.373 | 5.270 | 1.020× | 0.099 | 0.023 |
| grow/biome/1 | 41.952 | 43.796 | 0.958× | 0.453 | 0.466 |
| grow/biome/2 | 325.000 | 130.942 | 2.482× | 7.409 | 1.256 |
| grow/biome/4 | 389.928 | 173.842 | 2.243× | 16.379 | 1.228 |
| grow/biome/8 | 303.107 | 191.867 | 1.580× | 29.063 | 1.090 |
