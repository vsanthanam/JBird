
## Comparing results between 'foundation' and 'jbird'

```
Host 'Kepler.local' with 15 'arm64' processors with 24 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## EncodeBenchmarks

### Encode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3401 |      3570 |      3619 |      3678 |      3746 |      4172 |      4352 |       275 |
|                  jbird                   |      2148 |      2183 |      2204 |      2222 |      2243 |      2787 |      8396 |       447 |
|                    Δ                     |     -1253 |     -1387 |     -1415 |     -1456 |     -1503 |     -1385 |      4044 |       172 |
|              Improvement %               |        37 |        39 |        39 |        40 |        40 |        33 |       -93 |       172 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3406 |      3572 |      3619 |      3676 |      3748 |      4174 |      4355 |       275 |
|                  jbird                   |      2150 |      2185 |      2204 |      2224 |      2243 |      2789 |      3216 |       447 |
|                    Δ                     |     -1256 |     -1387 |     -1415 |     -1452 |     -1505 |     -1385 |     -1139 |       172 |
|              Improvement %               |        37 |        39 |        39 |        39 |        40 |        33 |        26 |       172 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       294 |       280 |       276 |       272 |       267 |       240 |       230 |       275 |
|                  jbird                   |       465 |       458 |       454 |       450 |       446 |       359 |       119 |       447 |
|                    Δ                     |       171 |       178 |       178 |       178 |       179 |       119 |      -111 |       172 |
|              Improvement %               |        58 |        64 |        64 |        65 |        67 |        50 |       -48 |       172 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       275 |
|                  jbird                   |        20 |        22 |        22 |        22 |        22 |        22 |        22 |       447 |
|                    Δ                     |         0 |         2 |         2 |         2 |         2 |         2 |         2 |       172 |
|              Improvement %               |         0 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       172 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       275 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       447 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       172 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       172 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       275 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       447 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       172 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       172 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       275 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       447 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       172 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       172 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6332 |      6332 |      6332 |      6332 |      6332 |      6332 |      6332 |       275 |
|                  jbird                   |      5165 |      5165 |      6197 |      6213 |      6213 |      6213 |      6213 |       447 |
|                    Δ                     |     -1167 |     -1167 |      -135 |      -119 |      -119 |      -119 |      -119 |       172 |
|              Improvement %               |        18 |        18 |         2 |         2 |         2 |         2 |         2 |       172 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        97 |        97 |        97 |        97 |        98 |        98 |        98 |       275 |
|                  jbird                   |        56 |        57 |        57 |        57 |        57 |        57 |        57 |       447 |
|                    Δ                     |       -41 |       -40 |       -40 |       -40 |       -41 |       -41 |       -41 |       172 |
|              Improvement %               |        42 |        41 |        41 |        41 |        42 |        42 |        42 |       172 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       275 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       447 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       172 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       172 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       877 |       901 |       910 |       923 |       941 |      1001 |      1358 |      1088 |
|                  jbird                   |       540 |       552 |       558 |       564 |       571 |       588 |      6283 |      1766 |
|                    Δ                     |      -337 |      -349 |      -352 |      -359 |      -370 |      -413 |      4925 |       678 |
|              Improvement %               |        38 |        39 |        39 |        39 |        39 |        41 |      -363 |       678 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       879 |       902 |       911 |       924 |       941 |       995 |      1260 |      1088 |
|                  jbird                   |       541 |       554 |       560 |       566 |       572 |       587 |       657 |      1766 |
|                    Δ                     |      -338 |      -348 |      -351 |      -358 |      -369 |      -408 |      -603 |       678 |
|              Improvement %               |        38 |        39 |        39 |        39 |        39 |        41 |        48 |       678 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1140 |      1111 |      1100 |      1084 |      1063 |       999 |       737 |      1088 |
|                  jbird                   |      1853 |      1811 |      1793 |      1773 |      1751 |      1702 |       159 |      1766 |
|                    Δ                     |       713 |       700 |       693 |       689 |       688 |       703 |      -578 |       678 |
|              Improvement %               |        63 |        63 |        63 |        64 |        65 |        70 |       -78 |       678 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1088 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1766 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1088 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1766 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1088 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1766 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1088 |
|                  jbird                   |      3202 |      3202 |      3202 |      3202 |      3202 |      3202 |      3202 |      1766 |
|                    Δ                     |     -3148 |     -3148 |     -3148 |     -3148 |     -3148 |     -3148 |     -3148 |       678 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       678 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1088 |
|                  jbird                   |      1287 |      1287 |      1287 |      1287 |      1287 |      1287 |      1287 |      1766 |
|                    Δ                     |      -296 |      -296 |      -296 |      -296 |      -296 |      -296 |      -296 |       678 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       678 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        25 |        25 |      1088 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1766 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -11 |       -11 |       678 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        44 |        44 |       678 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1088 |
|                  jbird                   |      3202 |      3202 |      3202 |      3202 |      3202 |      3202 |      3202 |      1766 |
|                    Δ                     |     -3148 |     -3148 |     -3148 |     -3148 |     -3148 |     -3148 |     -3148 |       678 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       678 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1746 |      1823 |      1962 |      2486 |      2654 |      2828 |      2836 |       467 |
|                  jbird                   |      1073 |      1106 |      1121 |      1139 |      1158 |      1192 |      6920 |       882 |
|                    Δ                     |      -673 |      -717 |      -841 |     -1347 |     -1496 |     -1636 |      4084 |       415 |
|              Improvement %               |        39 |        39 |        43 |        54 |        56 |        58 |      -144 |       415 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1748 |      1819 |      1954 |      2480 |      2658 |      2830 |      2837 |       467 |
|                  jbird                   |      1074 |      1107 |      1122 |      1140 |      1159 |      1192 |      1251 |       882 |
|                    Δ                     |      -674 |      -712 |      -832 |     -1340 |     -1499 |     -1638 |     -1586 |       415 |
|              Improvement %               |        39 |        39 |        43 |        54 |        56 |        58 |        56 |       415 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       573 |       549 |       510 |       402 |       377 |       354 |       353 |       467 |
|                  jbird                   |       932 |       905 |       892 |       879 |       864 |       839 |       145 |       882 |
|                    Δ                     |       359 |       356 |       382 |       477 |       487 |       485 |      -208 |       415 |
|              Improvement %               |        63 |        65 |        75 |       119 |       129 |       137 |       -59 |       415 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       467 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       882 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       415 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       415 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       467 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       882 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       415 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       415 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       467 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       882 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       415 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       415 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       467 |
|                  jbird                   |      6372 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       882 |
|                    Δ                     |     -6315 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |       415 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       415 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |       467 |
|                  jbird                   |      2574 |      2574 |      2574 |      3098 |      3098 |      3098 |      3098 |       882 |
|                    Δ                     |      -592 |      -592 |      -592 |       -68 |       -68 |       -68 |       -68 |       415 |
|              Improvement %               |        19 |        19 |        19 |         2 |         2 |         2 |         2 |       415 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        49 |        49 |        49 |        49 |        49 |        49 |        49 |       467 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        28 |        29 |       882 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -20 |       415 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        41 |       415 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       467 |
|                  jbird                   |      6372 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       882 |
|                    Δ                     |     -6315 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |       415 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       415 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        18 |        19 |        20 |        20 |        55 |
|                  jbird                   |        11 |        11 |        11 |        11 |        12 |        12 |        12 |        90 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -8 |        -8 |        35 |
|              Improvement %               |        39 |        39 |        39 |        39 |        37 |        40 |        40 |        35 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        18 |        19 |        20 |        20 |        55 |
|                  jbird                   |        11 |        11 |        11 |        11 |        12 |        12 |        12 |        90 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -8 |        -8 |        35 |
|              Improvement %               |        39 |        39 |        39 |        39 |        37 |        40 |        40 |        35 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        56 |        55 |        55 |        54 |        54 |        51 |        51 |        55 |
|                  jbird                   |        93 |        91 |        91 |        89 |        86 |        86 |        86 |        90 |
|                    Δ                     |        37 |        36 |        36 |        35 |        32 |        35 |        35 |        35 |
|              Improvement %               |        66 |        65 |        65 |        65 |        59 |        69 |        69 |        35 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        45 |        55 |
|                  jbird                   |        46 |        49 |        49 |        49 |        49 |        49 |        49 |        90 |
|                    Δ                     |         1 |         4 |         4 |         4 |         4 |         4 |         4 |        35 |
|              Improvement %               |        -2 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        35 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        55 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        90 |
|                    Δ                     |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |        35 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |        35 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        31 |        31 |        31 |        31 |        31 |        31 |        55 |
|                  jbird                   |        30 |        30 |        30 |        32 |        32 |        32 |        32 |        90 |
|                    Δ                     |        -1 |        -1 |        -1 |         1 |         1 |         1 |         1 |        35 |
|              Improvement %               |         3 |         3 |         3 |        -3 |        -3 |        -3 |        -3 |        35 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       486 |       486 |       486 |       486 |       486 |       487 |       487 |        55 |
|                  jbird                   |       283 |       283 |       283 |       283 |       283 |       284 |       284 |        90 |
|                    Δ                     |      -203 |      -203 |      -203 |      -203 |      -203 |      -203 |      -203 |        35 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |        35 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        55 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        90 |
|                    Δ                     |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |        35 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |        35 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       223 |       226 |       229 |       234 |       251 |       278 |      4337 |
|                  jbird                   |       135 |       140 |       144 |       147 |       150 |       189 |       218 |      6675 |
|                    Δ                     |       -83 |       -83 |       -82 |       -82 |       -84 |       -62 |       -60 |      2338 |
|              Improvement %               |        38 |        37 |        36 |        36 |        36 |        25 |        22 |      2338 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       219 |       225 |       227 |       231 |       236 |       245 |       280 |      4337 |
|                  jbird                   |       137 |       142 |       146 |       148 |       153 |       191 |       236 |      6675 |
|                    Δ                     |       -82 |       -83 |       -81 |       -83 |       -83 |       -54 |       -44 |      2338 |
|              Improvement %               |        37 |        37 |        36 |        36 |        35 |        22 |        16 |      2338 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4593 |      4479 |      4431 |      4371 |      4283 |      3981 |      3593 |      4337 |
|                  jbird                   |      7396 |      7139 |      6951 |      6827 |      6659 |      5295 |      4592 |      6675 |
|                    Δ                     |      2803 |      2660 |      2520 |      2456 |      2376 |      1314 |       999 |      2338 |
|              Improvement %               |        61 |        59 |        57 |        56 |        55 |        33 |        28 |      2338 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      4337 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      6675 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2338 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |      2338 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4337 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6675 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2338 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2338 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4337 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6675 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2338 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2338 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4337 |
|                  jbird                   |       817 |       817 |       820 |       820 |       820 |       820 |       820 |      6675 |
|                    Δ                     |      -771 |      -771 |      -768 |      -768 |      -768 |      -768 |      -768 |      2338 |
|              Improvement %               |        49 |        49 |        48 |        48 |        48 |        48 |        48 |      2338 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       394 |       394 |       394 |       394 |       394 |       394 |       394 |      4337 |
|                  jbird                   |       321 |       321 |       386 |       386 |       386 |       386 |       386 |      6675 |
|                    Δ                     |       -73 |       -73 |        -8 |        -8 |        -8 |        -8 |        -8 |      2338 |
|              Improvement %               |        19 |        19 |         2 |         2 |         2 |         2 |         2 |      2338 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6057 |      6058 |      6058 |      6058 |      6058 |      6087 |      6105 |      4337 |
|                  jbird                   |      3553 |      3553 |      3566 |      3566 |      3566 |      3594 |      3667 |      6675 |
|                    Δ                     |     -2504 |     -2505 |     -2492 |     -2492 |     -2492 |     -2493 |     -2438 |      2338 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        40 |      2338 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4337 |
|                  jbird                   |       817 |       817 |       820 |       820 |       820 |       820 |       820 |      6675 |
|                    Δ                     |      -771 |      -771 |      -768 |      -768 |      -768 |      -768 |      -768 |      2338 |
|              Improvement %               |        49 |        49 |        48 |        48 |        48 |        48 |        48 |      2338 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       103 |       108 |       112 |       115 |       118 |       130 |       156 |      8655 |
|                  jbird                   |       102 |       107 |       109 |       112 |       113 |       125 |       160 |      8805 |
|                    Δ                     |        -1 |        -1 |        -3 |        -3 |        -5 |        -5 |         4 |       150 |
|              Improvement %               |         1 |         1 |         3 |         3 |         4 |         4 |        -3 |       150 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       104 |       110 |       114 |       117 |       119 |       128 |       158 |      8655 |
|                  jbird                   |       104 |       109 |       111 |       113 |       115 |       124 |       162 |      8805 |
|                    Δ                     |         0 |        -1 |        -3 |        -4 |        -4 |        -4 |         4 |       150 |
|              Improvement %               |         0 |         1 |         3 |         3 |         3 |         3 |        -3 |       150 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9740 |      9247 |      8927 |      8687 |      8511 |      7671 |      6410 |      8655 |
|                  jbird                   |      9760 |      9335 |      9143 |      8959 |      8871 |      7983 |      6247 |      8805 |
|                    Δ                     |        20 |        88 |       216 |       272 |       360 |       312 |      -163 |       150 |
|              Improvement %               |         0 |         1 |         2 |         3 |         4 |         4 |        -3 |       150 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      8655 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      8805 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       150 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       150 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8655 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8805 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       150 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       150 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8655 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8805 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       150 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       150 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8655 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8805 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       150 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |       150 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       173 |       173 |       173 |       173 |       173 |       173 |       173 |      8655 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      8805 |
|                    Δ                     |       214 |       214 |       214 |       214 |       214 |       214 |       214 |       150 |
|              Improvement %               |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |       150 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3395 |      3396 |      3396 |      3396 |      3396 |      3412 |      3419 |      8655 |
|                  jbird                   |      2630 |      2632 |      2632 |      2632 |      2632 |      2646 |      2780 |      8805 |
|                    Δ                     |      -765 |      -764 |      -764 |      -764 |      -764 |      -766 |      -639 |       150 |
|              Improvement %               |        23 |        22 |        22 |        22 |        22 |        22 |        19 |       150 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8655 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8805 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       150 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |       150 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13490 |     13885 |     14123 |     14516 |     14770 |     15369 |     15369 |        71 |
|                  jbird                   |      7949 |      8004 |      8040 |      8073 |      8110 |      8163 |      8250 |       125 |
|                    Δ                     |     -5541 |     -5881 |     -6083 |     -6443 |     -6660 |     -7206 |     -7119 |        54 |
|              Improvement %               |        41 |        42 |        43 |        44 |        45 |        47 |        46 |        54 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13489 |     13877 |     14123 |     14516 |     14754 |     15361 |     15361 |        71 |
|                  jbird                   |      7942 |      8004 |      8036 |      8073 |      8106 |      8159 |      8243 |       125 |
|                    Δ                     |     -5547 |     -5873 |     -6087 |     -6443 |     -6648 |     -7202 |     -7118 |        54 |
|              Improvement %               |        41 |        42 |        43 |        44 |        45 |        47 |        46 |        54 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        72 |        71 |        69 |        68 |        65 |        65 |        71 |
|                  jbird                   |       126 |       125 |       124 |       124 |       123 |       123 |       121 |       125 |
|                    Δ                     |        52 |        53 |        53 |        55 |        55 |        58 |        56 |        54 |
|              Improvement %               |        70 |        74 |        75 |        80 |        81 |        89 |        86 |        54 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        32 |        32 |        32 |        32 |        32 |        32 |        71 |
|                  jbird                   |        36 |        39 |        39 |        39 |        39 |        39 |        39 |       125 |
|                    Δ                     |         6 |         7 |         7 |         7 |         7 |         7 |         7 |        54 |
|              Improvement %               |       -20 |       -22 |       -22 |       -22 |       -22 |       -22 |       -22 |        54 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        71 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       125 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        71 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       125 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       158 |       158 |       158 |       158 |       158 |       158 |        71 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       125 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |        54 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |        54 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        22 |        22 |        22 |        22 |        22 |        22 |        22 |        71 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       125 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        54 |
|              Improvement %               |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        54 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       420 |       420 |       420 |       420 |       420 |       421 |       421 |        71 |
|                  jbird                   |       229 |       229 |       229 |       229 |       229 |       230 |       230 |       125 |
|                    Δ                     |      -191 |      -191 |      -191 |      -191 |      -191 |      -191 |      -191 |        54 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |        54 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       158 |       158 |       158 |       158 |       158 |       158 |        71 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       125 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |        54 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |        54 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       153 |       159 |       161 |       163 |       165 |       181 |       225 |      6066 |
|                  jbird                   |        82 |        89 |        93 |        95 |        96 |       104 |       124 |     10387 |
|                    Δ                     |       -71 |       -70 |       -68 |       -68 |       -69 |       -77 |      -101 |      4321 |
|              Improvement %               |        46 |        44 |        42 |        42 |        42 |        43 |        45 |      4321 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       155 |       160 |       163 |       165 |       167 |       178 |       219 |      6066 |
|                  jbird                   |        84 |        91 |        95 |        97 |        98 |       105 |       124 |     10387 |
|                    Δ                     |       -71 |       -69 |       -68 |       -68 |       -69 |       -73 |       -95 |      4321 |
|              Improvement %               |        46 |        43 |        42 |        41 |        41 |        41 |        43 |      4321 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6522 |      6307 |      6199 |      6127 |      6059 |      5527 |      4453 |      6066 |
|                  jbird                   |     12164 |     11191 |     10719 |     10543 |     10431 |      9607 |      8037 |     10387 |
|                    Δ                     |      5642 |      4884 |      4520 |      4416 |      4372 |      4080 |      3584 |      4321 |
|              Improvement %               |        87 |        77 |        73 |        72 |        72 |        74 |        80 |      4321 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      6066 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     10387 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      4321 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      4321 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6066 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10387 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4321 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4321 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6066 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10387 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4321 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4321 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6066 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10387 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4321 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4321 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       342 |       342 |       342 |       342 |       342 |       342 |       342 |      6066 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |     10387 |
|                    Δ                     |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      4321 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      4321 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3947 |      3949 |      3949 |      3949 |      3949 |      3965 |      4053 |      6066 |
|                  jbird                   |      1990 |      1991 |      1991 |      1991 |      1991 |      2006 |      2130 |     10387 |
|                    Δ                     |     -1957 |     -1958 |     -1958 |     -1958 |     -1958 |     -1959 |     -1923 |      4321 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        49 |        47 |      4321 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6066 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10387 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4321 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4321 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       203 |       212 |       215 |       220 |       227 |       241 |       265 |      4538 |
|                  jbird                   |       101 |       104 |       105 |       107 |       108 |       124 |       147 |      9192 |
|                    Δ                     |      -102 |      -108 |      -110 |      -113 |      -119 |      -117 |      -118 |      4654 |
|              Improvement %               |        50 |        51 |        51 |        51 |        52 |        49 |        45 |      4654 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       204 |       214 |       217 |       222 |       228 |       238 |       265 |      4538 |
|                  jbird                   |       102 |       106 |       106 |       108 |       109 |       121 |       141 |      9192 |
|                    Δ                     |      -102 |      -108 |      -111 |      -114 |      -119 |      -117 |      -124 |      4654 |
|              Improvement %               |        50 |        50 |        51 |        51 |        52 |        49 |        47 |      4654 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4934 |      4723 |      4659 |      4547 |      4415 |      4159 |      3767 |      4538 |
|                  jbird                   |      9926 |      9639 |      9567 |      9391 |      9311 |      8063 |      6818 |      9192 |
|                    Δ                     |      4992 |      4916 |      4908 |      4844 |      4896 |      3904 |      3051 |      4654 |
|              Improvement %               |       101 |       104 |       105 |       107 |       111 |        94 |        81 |      4654 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      4538 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      9192 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      4654 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      4654 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4538 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4654 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4654 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4538 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4654 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4654 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4538 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9192 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4654 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4654 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       327 |       327 |       327 |       327 |       327 |       327 |       327 |      4538 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       213 |       213 |      9192 |
|                    Δ                     |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      4654 |
|              Improvement %               |        35 |        35 |        35 |        35 |        35 |        35 |        35 |      4654 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5364 |      5366 |      5366 |      5366 |      5366 |      5382 |      5454 |      4538 |
|                  jbird                   |      2397 |      2398 |      2398 |      2398 |      2398 |      2413 |      2462 |      9192 |
|                    Δ                     |     -2967 |     -2968 |     -2968 |     -2968 |     -2968 |     -2969 |     -2992 |      4654 |
|              Improvement %               |        55 |        55 |        55 |        55 |        55 |        55 |        55 |      4654 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4538 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9192 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4654 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4654 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7750 |      8255 |      8335 |      8423 |      8631 |      9127 |     35458 |     85595 |
|                  jbird                   |      7250 |      7751 |      7795 |      7835 |      7919 |      8167 |     34417 |     90033 |
|                    Δ                     |      -500 |      -504 |      -540 |      -588 |      -712 |      -960 |     -1041 |      4438 |
|              Improvement %               |         6 |         6 |         6 |         7 |         8 |        11 |         3 |      4438 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9332 |      9919 |     10007 |     10127 |     10423 |     10879 |     35917 |     85595 |
|                  jbird                   |      8791 |      9423 |      9463 |      9543 |      9631 |     10047 |     27791 |     90033 |
|                    Δ                     |      -541 |      -496 |      -544 |      -584 |      -792 |      -832 |     -8126 |      4438 |
|              Improvement %               |         6 |         5 |         5 |         6 |         8 |         8 |        23 |      4438 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       129 |       121 |       120 |       119 |       116 |       110 |        28 |     85595 |
|                  jbird                   |       138 |       129 |       128 |       128 |       126 |       122 |        29 |     90033 |
|                    Δ                     |         9 |         8 |         8 |         9 |        10 |        12 |         1 |      4438 |
|              Improvement %               |         7 |         7 |         7 |         8 |         9 |        11 |         4 |      4438 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     85595 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     90033 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      4438 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      4438 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85595 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90033 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4438 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4438 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85595 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90033 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4438 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4438 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     85595 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     90033 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      4438 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      4438 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     85595 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     90033 |
|                    Δ                     |       176 |       176 |       176 |       176 |       176 |       176 |       176 |      4438 |
|              Improvement %               |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      4438 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       193 |       193 |       193 |       193 |       193 |       193 |       211 |     85595 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       214 |     90033 |
|                    Δ                     |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |         3 |      4438 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        -1 |      4438 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     85595 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     90033 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      4438 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      4438 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2531 |      2609 |      2632 |      2662 |      2701 |      2779 |      2860 |       379 |
|                  jbird                   |      1665 |      1693 |      1702 |      1716 |      1733 |      1860 |      2619 |       583 |
|                    Δ                     |      -866 |      -916 |      -930 |      -946 |      -968 |      -919 |      -241 |       204 |
|              Improvement %               |        34 |        35 |        35 |        36 |        36 |        33 |         8 |       204 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2533 |      2609 |      2632 |      2662 |      2701 |      2781 |      2852 |       379 |
|                  jbird                   |      1667 |      1694 |      1704 |      1717 |      1733 |      1852 |      2226 |       583 |
|                    Δ                     |      -866 |      -915 |      -928 |      -945 |      -968 |      -929 |      -626 |       204 |
|              Improvement %               |        34 |        35 |        35 |        35 |        36 |        33 |        22 |       204 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       395 |       383 |       380 |       376 |       370 |       360 |       350 |       379 |
|                  jbird                   |       600 |       591 |       588 |       583 |       578 |       538 |       382 |       583 |
|                    Δ                     |       205 |       208 |       208 |       207 |       208 |       178 |        32 |       204 |
|              Improvement %               |        52 |        54 |        55 |        55 |        56 |        49 |         9 |       204 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       379 |
|                  jbird                   |        17 |        18 |        18 |        18 |        18 |        18 |        18 |       583 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       204 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       204 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       583 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       204 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       583 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       204 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       379 |
|                  jbird                   |      7943 |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |       583 |
|                    Δ                     |     -2450 |     -2450 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |       204 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       204 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |       379 |
|                  jbird                   |      3568 |      3570 |      3585 |      3585 |      3585 |      3585 |      3585 |       583 |
|                    Δ                     |      -630 |      -628 |      -613 |      -613 |      -613 |      -613 |      -613 |       204 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       204 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        60 |        60 |       379 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        39 |        39 |       583 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       204 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        35 |        35 |       204 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       379 |
|                  jbird                   |      7943 |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |       583 |
|                    Δ                     |     -2450 |     -2450 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |       204 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       204 |

<p>
</details>

