# Palette mutation ABBA measurements

All cases are retained. Speedup is baseline median divided by candidate median; values below one are regressions. These are storage microbenchmarks, not whole-game measurements.

Affinity was pinned, but an exclusive CPU reservation was not established. Some primary pass medians varied substantially; the raw samples, per-pass medians and longer supplementary control suite are retained so those cases can be assessed without discarding data.

## paletted_mutation_bench

46 cases, 14 samples per revision; 16 rounds per sample. All return, values and serialization digests match across all four passes.

| Case | Baseline ns | Candidate ns | Speedup | Baseline MAD | Candidate MAD |
| --- | ---: | ---: | ---: | ---: | ---: |
| random_writes/dense/1 | 2.709 | 3.068 | 0.883× | 0.000 | 0.089 |
| random_writes/dense/4 | 7.072 | 7.257 | 0.974× | 0.332 | 0.357 |
| random_writes/dense/16 | 11.449 | 8.745 | 1.309× | 1.303 | 0.146 |
| random_writes/dense/32 | 18.991 | 7.429 | 2.556× | 1.433 | 0.235 |
| random_writes/dense/64 | 27.260 | 7.758 | 3.514× | 0.396 | 0.597 |
| random_writes/dense/128 | 49.036 | 7.624 | 6.432× | 1.741 | 0.390 |
| random_writes/dense/256 | 90.576 | 8.569 | 10.570× | 9.425 | 0.672 |
| random_writes/dense/512 | 8.817 | 5.810 | 1.517× | 2.003 | 0.114 |
| value_runs/dense/16 | 13.599 | 9.284 | 1.465× | 4.199 | 0.281 |
| first_value_writes/dense/16 | 9.950 | 6.602 | 1.507× | 1.417 | 0.373 |
| value_runs/dense/64 | 34.747 | 7.729 | 4.495× | 11.993 | 0.487 |
| first_value_writes/dense/64 | 7.744 | 6.048 | 1.280× | 2.023 | 0.287 |
| value_runs/dense/256 | 80.408 | 8.174 | 9.837× | 6.452 | 0.191 |
| first_value_writes/dense/256 | 6.664 | 6.398 | 1.042× | 0.433 | 0.170 |
| random_writes/sparse/32 | 25.160 | 7.427 | 3.387× | 5.557 | 0.206 |
| random_writes/sparse/128 | 49.305 | 7.566 | 6.517× | 3.238 | 0.275 |
| random_writes/sparse/256 | 82.794 | 8.194 | 10.104× | 1.558 | 0.435 |
| random_writes/sparse/512 | 5.933 | 6.407 | 0.926× | 0.245 | 0.714 |
| grow/dense/1 | 86.188 | 88.508 | 0.974× | 4.666 | 7.188 |
| grow/dense/16 | 35042.357 | 5988.932 | 5.851× | 977.029 | 145.597 |
| grow/dense/32 | 57664.538 | 9114.814 | 6.326× | 3368.341 | 380.283 |
| grow/dense/64 | 99746.776 | 9565.170 | 10.428× | 8292.141 | 566.985 |
| grow/dense/128 | 183410.138 | 9701.688 | 18.905× | 4331.887 | 234.616 |
| grow/dense/256 | 15712.491 | 7657.104 | 2.052× | 1182.577 | 119.304 |
| grow/sparse/128 | 187590.708 | 9835.690 | 19.072× | 5603.425 | 213.510 |
| fill/dense/64 | 123178.066 | 46416.023 | 2.654× | 6727.918 | 1247.867 |
| fill/dense/256 | 408007.574 | 67829.289 | 6.015× | 17095.477 | 1086.703 |
| fill/dense/1024 | 115890.051 | 65293.945 | 1.775× | 8111.957 | 664.703 |
| fill/sparse/256 | 391348.512 | 68995.570 | 5.672× | 11555.488 | 1973.660 |
| clone_warm/dense/16 | 78.179 | 96.943 | 0.806× | 1.513 | 20.539 |
| clone_warm_and_edit/dense/16 | 80.567 | 123.550 | 0.652× | 2.415 | 21.859 |
| read/dense/16 | 2.709 | 3.661 | 0.740× | 0.000 | 0.952 |
| clone_warm/dense/64 | 96.024 | 131.237 | 0.732× | 2.416 | 17.339 |
| clone_warm_and_edit/dense/64 | 96.949 | 122.539 | 0.791× | 2.784 | 23.770 |
| read/dense/64 | 2.440 | 3.617 | 0.675× | 0.000 | 0.948 |
| clone_warm/dense/256 | 121.618 | 149.912 | 0.811× | 3.285 | 33.498 |
| clone_warm_and_edit/dense/256 | 191.462 | 231.135 | 0.828× | 6.707 | 48.860 |
| read/dense/256 | 2.712 | 4.648 | 0.583× | 0.003 | 0.938 |
| random_writes/biome/1 | 2.709 | 4.631 | 0.585× | 0.000 | 1.422 |
| random_writes/biome/4 | 6.830 | 9.229 | 0.740× | 0.186 | 2.500 |
| random_writes/biome/8 | 6.842 | 7.041 | 0.972× | 0.164 | 0.389 |
| random_writes/biome/16 | 5.250 | 5.165 | 1.016× | 0.092 | 0.006 |
| grow/biome/1 | 45.162 | 47.788 | 0.945× | 1.017 | 0.821 |
| grow/biome/2 | 321.982 | 132.640 | 2.427× | 3.946 | 1.091 |
| grow/biome/4 | 395.184 | 176.979 | 2.233× | 7.588 | 0.695 |
| grow/biome/8 | 276.771 | 192.147 | 1.440× | 6.497 | 0.450 |

## block_section_mutation_bench

27 cases, 14 samples per revision; 16 rounds per sample. All return, values and serialization digests match across all four passes.

| Case | Baseline ns | Candidate ns | Speedup | Baseline MAD | Candidate MAD |
| --- | ---: | ---: | ---: | ---: | ---: |
| random_writes/1 | 3.674 | 3.411 | 1.077× | 0.035 | 0.048 |
| random_writes/4 | 5.653 | 5.716 | 0.989× | 0.269 | 0.241 |
| random_writes/16 | 7.897 | 8.480 | 0.931× | 0.188 | 0.134 |
| random_writes/32 | 11.425 | 6.940 | 1.646× | 0.190 | 0.357 |
| random_writes/64 | 19.438 | 6.840 | 2.842× | 0.156 | 0.226 |
| random_writes/128 | 34.041 | 6.963 | 4.889× | 0.222 | 0.117 |
| random_writes/256 | 58.564 | 7.507 | 7.801× | 0.172 | 0.523 |
| random_writes/1024 | 223.070 | 8.038 | 27.751× | 0.897 | 0.579 |
| fill/4 | 28569.430 | 30573.770 | 0.934× | 75.273 | 1140.168 |
| fill/16 | 42711.074 | 46604.363 | 0.916× | 1091.914 | 365.156 |
| fill/64 | 131353.547 | 67145.562 | 1.956× | 1173.207 | 423.891 |
| fill/256 | 414236.414 | 97366.855 | 4.254× | 11070.277 | 1359.098 |
| fill/1024 | 1378716.398 | 141675.402 | 9.732× | 47029.508 | 1824.879 |
| fill_run/4 | 29.622 | 33.491 | 0.884× | 1.151 | 3.696 |
| fill_run/16 | 35.713 | 37.845 | 0.944× | 1.033 | 3.076 |
| fill_run/32 | 85.823 | 75.261 | 1.140× | 0.821 | 4.264 |
| fill_run/64 | 102.620 | 71.779 | 1.430× | 2.299 | 1.320 |
| fill_run/128 | 141.419 | 70.386 | 2.009× | 2.208 | 0.825 |
| fill_run/256 | 105.798 | 35.882 | 2.948× | 0.588 | 0.818 |
| fill_run/1024 | 648.494 | 72.179 | 8.985× | 7.210 | 1.489 |
| recycle/16 | 11.454 | 12.822 | 0.893× | 0.141 | 0.027 |
| recycle/64 | 26.678 | 13.836 | 1.928× | 0.241 | 0.140 |
| recycle/256 | 84.914 | 14.306 | 5.936× | 1.018 | 0.544 |
| recycle/1024 | 328.914 | 14.719 | 22.346× | 24.557 | 0.309 |
| read/16 | 0.918 | 0.920 | 0.999× | 0.001 | 0.001 |
| read/64 | 1.667 | 1.671 | 0.998× | 0.001 | 0.006 |
| read/256 | 0.919 | 0.919 | 1.000× | 0.001 | 0.001 |
