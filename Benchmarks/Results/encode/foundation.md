
## Comparing results between 'foundation' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## EncodeBenchmarks

### Encode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3360 |      3504 |      3572 |      3619 |      3707 |      4198 |      4593 |       279 |
|                  jbird                   |      2016 |      2171 |      2195 |      2226 |      2247 |      2847 |      7550 |       450 |
|                    Δ                     |     -1344 |     -1333 |     -1377 |     -1393 |     -1460 |     -1351 |      2957 |       171 |
|              Improvement %               |        40 |        38 |        39 |        38 |        39 |        32 |       -64 |       171 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3362 |      3504 |      3570 |      3621 |      3709 |      4207 |      4598 |       279 |
|                  jbird                   |      2018 |      2173 |      2200 |      2228 |      2253 |      2769 |      3151 |       450 |
|                    Δ                     |     -1344 |     -1331 |     -1370 |     -1393 |     -1456 |     -1438 |     -1447 |       171 |
|              Improvement %               |        40 |        38 |        38 |        38 |        39 |        34 |        31 |       171 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       298 |       286 |       280 |       276 |       270 |       238 |       218 |       279 |
|                  jbird                   |       496 |       461 |       456 |       450 |       445 |       351 |       132 |       450 |
|                    Δ                     |       198 |       175 |       176 |       174 |       175 |       113 |       -86 |       171 |
|              Improvement %               |        66 |        61 |        63 |        63 |        65 |        47 |       -39 |       171 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       279 |
|                  jbird                   |        21 |        22 |        22 |        22 |        22 |        22 |        22 |       450 |
|                    Δ                     |         1 |         2 |         2 |         2 |         2 |         2 |         2 |       171 |
|              Improvement %               |        -5 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       171 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       279 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       450 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       171 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       171 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       279 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       450 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       171 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       171 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       279 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       450 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       171 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       171 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6332 |      6332 |      6332 |      6332 |      6332 |      6332 |      6332 |       279 |
|                  jbird                   |      5165 |      5165 |      6197 |      6213 |      6213 |      6213 |      6213 |       450 |
|                    Δ                     |     -1167 |     -1167 |      -135 |      -119 |      -119 |      -119 |      -119 |       171 |
|              Improvement %               |        18 |        18 |         2 |         2 |         2 |         2 |         2 |       171 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        95 |        95 |        95 |        95 |        95 |        97 |        98 |       279 |
|                  jbird                   |        55 |        55 |        55 |        55 |        55 |        56 |        57 |       450 |
|                    Δ                     |       -40 |       -40 |       -40 |       -40 |       -40 |       -41 |       -41 |       171 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       171 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       279 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       450 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       171 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       171 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       859 |       928 |       948 |       973 |      1023 |      1096 |      1113 |      1041 |
|                  jbird                   |       537 |       554 |       565 |       574 |       581 |       602 |      5669 |      1747 |
|                    Δ                     |      -322 |      -374 |      -383 |      -399 |      -442 |      -494 |      4556 |       706 |
|              Improvement %               |        37 |        40 |        40 |        41 |        43 |        45 |      -409 |       706 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       861 |       930 |       950 |       975 |      1023 |      1095 |      1116 |      1041 |
|                  jbird                   |       539 |       556 |       567 |       577 |       583 |       600 |       684 |      1747 |
|                    Δ                     |      -322 |      -374 |      -383 |      -398 |      -440 |      -495 |      -432 |       706 |
|              Improvement %               |        37 |        40 |        40 |        41 |        43 |        45 |        39 |       706 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1164 |      1078 |      1055 |      1028 |       977 |       913 |       899 |      1041 |
|                  jbird                   |      1863 |      1806 |      1770 |      1741 |      1722 |      1663 |       176 |      1747 |
|                    Δ                     |       699 |       728 |       715 |       713 |       745 |       750 |      -723 |       706 |
|              Improvement %               |        60 |        68 |        68 |        69 |        76 |        82 |       -80 |       706 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1041 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1747 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       706 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       706 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1041 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1747 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       706 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       706 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1041 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1747 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       706 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       706 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1041 |
|                  jbird                   |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      1747 |
|                    Δ                     |     -3146 |     -3146 |     -3146 |     -3146 |     -3146 |     -3146 |     -3146 |       706 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       706 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1041 |
|                  jbird                   |      1549 |      1549 |      1549 |      1549 |      1549 |      1549 |      1549 |      1747 |
|                    Δ                     |       -34 |       -34 |       -34 |       -34 |       -34 |       -34 |       -34 |       706 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       706 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        25 |        25 |      1041 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1747 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -11 |       -10 |       706 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        44 |        40 |       706 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1041 |
|                  jbird                   |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      3204 |      1747 |
|                    Δ                     |     -3146 |     -3146 |     -3146 |     -3146 |     -3146 |     -3146 |     -3146 |       706 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       706 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1671 |      1765 |      1800 |      1845 |      1914 |      2022 |      2402 |       551 |
|                  jbird                   |      1018 |      1098 |      1121 |      1150 |      1183 |      1245 |      6470 |       881 |
|                    Δ                     |      -653 |      -667 |      -679 |      -695 |      -731 |      -777 |      4068 |       330 |
|              Improvement %               |        39 |        38 |        38 |        38 |        38 |        38 |      -169 |       330 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1673 |      1766 |      1802 |      1846 |      1910 |      2011 |      2279 |       551 |
|                  jbird                   |      1020 |      1100 |      1123 |      1152 |      1185 |      1246 |      1268 |       881 |
|                    Δ                     |      -653 |      -666 |      -679 |      -694 |      -725 |      -765 |     -1011 |       330 |
|              Improvement %               |        39 |        38 |        38 |        38 |        38 |        38 |        44 |       330 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       598 |       567 |       556 |       542 |       523 |       495 |       416 |       551 |
|                  jbird                   |       982 |       911 |       892 |       870 |       846 |       803 |       155 |       881 |
|                    Δ                     |       384 |       344 |       336 |       328 |       323 |       308 |      -261 |       330 |
|              Improvement %               |        64 |        61 |        60 |        61 |        62 |        62 |       -63 |       330 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       551 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       881 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       330 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       330 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       551 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       330 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       330 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       551 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       330 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       330 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       551 |
|                  jbird                   |      6371 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       881 |
|                    Δ                     |     -6316 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |       330 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       330 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |       551 |
|                  jbird                   |      2574 |      2574 |      3082 |      3098 |      3098 |      3098 |      3098 |       881 |
|                    Δ                     |      -592 |      -592 |       -84 |       -68 |       -68 |       -68 |       -68 |       330 |
|              Improvement %               |        19 |        19 |         3 |         2 |         2 |         2 |         2 |       330 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        48 |        48 |        48 |        48 |        48 |        49 |        49 |       551 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        29 |        29 |       881 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       330 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        41 |        41 |       330 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       551 |
|                  jbird                   |      6371 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       881 |
|                    Δ                     |     -6316 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |       330 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       330 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        19 |        19 |        20 |        20 |        55 |
|                  jbird                   |        10 |        11 |        11 |        11 |        11 |        11 |        11 |        94 |
|                    Δ                     |        -7 |        -7 |        -7 |        -8 |        -8 |        -9 |        -9 |        39 |
|              Improvement %               |        41 |        39 |        39 |        42 |        42 |        45 |        45 |        39 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        19 |        19 |        20 |        20 |        55 |
|                  jbird                   |        10 |        11 |        11 |        11 |        11 |        11 |        11 |        94 |
|                    Δ                     |        -7 |        -7 |        -7 |        -8 |        -8 |        -9 |        -9 |        39 |
|              Improvement %               |        41 |        39 |        39 |        42 |        42 |        45 |        45 |        39 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        57 |        56 |        54 |        52 |        49 |        49 |        55 |
|                  jbird                   |        96 |        94 |        93 |        93 |        92 |        90 |        90 |        94 |
|                    Δ                     |        38 |        37 |        37 |        39 |        40 |        41 |        41 |        39 |
|              Improvement %               |        66 |        65 |        66 |        72 |        77 |        84 |        84 |        39 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        55 |
|                  jbird                   |        46 |        50 |        50 |        50 |        50 |        50 |        50 |        94 |
|                    Δ                     |         2 |         5 |         5 |         5 |         5 |         5 |         5 |        39 |
|              Improvement %               |        -5 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |        39 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        39 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        55 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        94 |
|                    Δ                     |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |        39 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |        39 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        31 |        31 |        31 |        31 |        31 |        31 |        55 |
|                  jbird                   |        30 |        30 |        30 |        32 |        32 |        32 |        32 |        94 |
|                    Δ                     |        -1 |        -1 |        -1 |         1 |         1 |         1 |         1 |        39 |
|              Improvement %               |         3 |         3 |         3 |        -3 |        -3 |        -3 |        -3 |        39 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       478 |       478 |       478 |       478 |       478 |       480 |       480 |        55 |
|                  jbird                   |       277 |       277 |       277 |       277 |       277 |       279 |       279 |        94 |
|                    Δ                     |      -201 |      -201 |      -201 |      -201 |      -201 |      -201 |      -201 |        39 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |        39 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        55 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        94 |
|                    Δ                     |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |        39 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |        39 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       206 |       225 |       237 |       248 |       258 |       278 |       299 |      4142 |
|                  jbird                   |       126 |       133 |       136 |       140 |       143 |       161 |       182 |      7107 |
|                    Δ                     |       -80 |       -92 |      -101 |      -108 |      -115 |      -117 |      -117 |      2965 |
|              Improvement %               |        39 |        41 |        43 |        44 |        45 |        42 |        39 |      2965 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       208 |       227 |       239 |       250 |       260 |       276 |       296 |      4142 |
|                  jbird                   |       128 |       135 |       138 |       142 |       145 |       158 |       173 |      7107 |
|                    Δ                     |       -80 |       -92 |      -101 |      -108 |      -115 |      -118 |      -123 |      2965 |
|              Improvement %               |        38 |        41 |        42 |        43 |        44 |        43 |        42 |      2965 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4855 |      4447 |      4223 |      4031 |      3875 |      3603 |      3340 |      4142 |
|                  jbird                   |      7910 |      7523 |      7335 |      7139 |      7015 |      6203 |      5491 |      7107 |
|                    Δ                     |      3055 |      3076 |      3112 |      3108 |      3140 |      2600 |      2151 |      2965 |
|              Improvement %               |        63 |        69 |        74 |        77 |        81 |        72 |        64 |      2965 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      4142 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      7107 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2965 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2965 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4142 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7107 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2965 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2965 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4142 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7107 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2965 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2965 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4142 |
|                  jbird                   |       819 |       819 |       819 |       820 |       820 |       820 |       820 |      7107 |
|                    Δ                     |      -769 |      -769 |      -769 |      -768 |      -768 |      -768 |      -768 |      2965 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2965 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       394 |       394 |       394 |       394 |       394 |       394 |       394 |      4142 |
|                  jbird                   |       370 |       370 |       370 |       386 |       386 |       386 |       386 |      7107 |
|                    Δ                     |       -24 |       -24 |       -24 |        -8 |        -8 |        -8 |        -8 |      2965 |
|              Improvement %               |         6 |         6 |         6 |         2 |         2 |         2 |         2 |      2965 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5921 |      5923 |      5923 |      5923 |      5927 |      6132 |      6156 |      4142 |
|                  jbird                   |      3488 |      3490 |      3492 |      3492 |      3492 |      3609 |      3695 |      7107 |
|                    Δ                     |     -2433 |     -2433 |     -2431 |     -2431 |     -2435 |     -2523 |     -2461 |      2965 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        40 |      2965 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4142 |
|                  jbird                   |       819 |       819 |       819 |       820 |       820 |       820 |       820 |      7107 |
|                    Δ                     |      -769 |      -769 |      -769 |      -768 |      -768 |      -768 |      -768 |      2965 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2965 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        99 |       108 |       110 |       115 |       138 |       148 |       206 |      8461 |
|                  jbird                   |        94 |       101 |       105 |       109 |       113 |       127 |       149 |      9168 |
|                    Δ                     |        -5 |        -7 |        -5 |        -6 |       -25 |       -21 |       -57 |       707 |
|              Improvement %               |         5 |         6 |         5 |         5 |        18 |        14 |        28 |       707 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       110 |       112 |       117 |       140 |       150 |       208 |      8461 |
|                  jbird                   |        96 |       103 |       107 |       111 |       115 |       125 |       146 |      9168 |
|                    Δ                     |        -4 |        -7 |        -5 |        -6 |       -25 |       -25 |       -62 |       707 |
|              Improvement %               |         4 |         6 |         4 |         5 |        18 |        17 |        30 |       707 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10131 |      9295 |      9063 |      8679 |      7251 |      6751 |      4850 |      8461 |
|                  jbird                   |     10648 |      9919 |      9535 |      9159 |      8879 |      7887 |      6719 |      9168 |
|                    Δ                     |       517 |       624 |       472 |       480 |      1628 |      1136 |      1869 |       707 |
|              Improvement %               |         5 |         7 |         5 |         6 |        22 |        17 |        39 |       707 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      8461 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      9168 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       707 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       707 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8461 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9168 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       707 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       707 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8461 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9168 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       707 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       707 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8461 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9168 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       707 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |       707 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       173 |       173 |       173 |       173 |       173 |       173 |       173 |      8461 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      9168 |
|                    Δ                     |       214 |       214 |       214 |       214 |       214 |       214 |       214 |       707 |
|              Improvement %               |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |       707 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3395 |      3396 |      3396 |      3396 |      3402 |      3418 |      3445 |      8461 |
|                  jbird                   |      2630 |      2632 |      2632 |      2632 |      2632 |      2646 |      2751 |      9168 |
|                    Δ                     |      -765 |      -764 |      -764 |      -764 |      -770 |      -772 |      -694 |       707 |
|              Improvement %               |        23 |        22 |        22 |        22 |        23 |        23 |        20 |       707 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8461 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9168 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       707 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |       707 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12600 |     13025 |     13312 |     13582 |     13836 |     14563 |     14563 |        75 |
|                  jbird                   |      7539 |      7717 |      7750 |      7795 |      7864 |      8061 |      8195 |       129 |
|                    Δ                     |     -5061 |     -5308 |     -5562 |     -5787 |     -5972 |     -6502 |     -6368 |        54 |
|              Improvement %               |        40 |        41 |        42 |        43 |        43 |        45 |        44 |        54 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12610 |     13017 |     13312 |     13566 |     13804 |     14198 |     14198 |        75 |
|                  jbird                   |      7533 |      7713 |      7754 |      7795 |      7860 |      8065 |      8190 |       129 |
|                    Δ                     |     -5077 |     -5304 |     -5558 |     -5771 |     -5944 |     -6133 |     -6008 |        54 |
|              Improvement %               |        40 |        41 |        42 |        43 |        43 |        43 |        42 |        54 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        77 |        75 |        74 |        72 |        69 |        69 |        75 |
|                  jbird                   |       133 |       130 |       129 |       128 |       127 |       124 |       122 |       129 |
|                    Δ                     |        54 |        53 |        54 |        54 |        55 |        55 |        53 |        54 |
|              Improvement %               |        68 |        69 |        72 |        73 |        76 |        80 |        77 |        54 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        33 |        33 |        33 |        33 |        33 |        75 |
|                  jbird                   |        36 |        39 |        39 |        39 |        39 |        39 |        39 |       129 |
|                    Δ                     |         4 |         7 |         6 |         6 |         6 |         6 |         6 |        54 |
|              Improvement %               |       -12 |       -22 |       -18 |       -18 |       -18 |       -18 |       -18 |        54 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        75 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        75 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       158 |       158 |       158 |       158 |       158 |       158 |        75 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       129 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |        54 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |        54 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        22 |        22 |        22 |        22 |        22 |        22 |        22 |        75 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       129 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        54 |
|              Improvement %               |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        54 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       404 |       404 |       404 |       404 |       404 |       405 |       405 |        75 |
|                  jbird                   |       225 |       225 |       225 |       226 |       226 |       226 |       227 |       129 |
|                    Δ                     |      -179 |      -179 |      -179 |      -178 |      -178 |      -179 |      -178 |        54 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |        54 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       158 |       158 |       158 |       158 |       158 |       158 |        75 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       129 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |        54 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |        54 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       140 |       151 |       158 |       168 |       173 |       184 |       241 |      6128 |
|                  jbird                   |        80 |        84 |        87 |        90 |        93 |       108 |       169 |     10970 |
|                    Δ                     |       -60 |       -67 |       -71 |       -78 |       -80 |       -76 |       -72 |      4842 |
|              Improvement %               |        43 |        44 |        45 |        46 |        46 |        41 |        30 |      4842 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       141 |       153 |       159 |       170 |       174 |       185 |       226 |      6128 |
|                  jbird                   |        82 |        86 |        89 |        92 |        95 |       107 |       171 |     10970 |
|                    Δ                     |       -59 |       -67 |       -70 |       -78 |       -79 |       -78 |       -55 |      4842 |
|              Improvement %               |        42 |        44 |        44 |        46 |        45 |        42 |        24 |      4842 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7153 |      6615 |      6351 |      5943 |      5799 |      5443 |      4149 |      6128 |
|                  jbird                   |     12474 |     11847 |     11479 |     11103 |     10775 |      9239 |      5917 |     10970 |
|                    Δ                     |      5321 |      5232 |      5128 |      5160 |      4976 |      3796 |      1768 |      4842 |
|              Improvement %               |        74 |        79 |        81 |        87 |        86 |        70 |        43 |      4842 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      6128 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     10970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4842 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4842 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6128 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4842 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4842 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6128 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4842 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4842 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6128 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10970 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4842 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4842 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       342 |       342 |       342 |       342 |       342 |       342 |       342 |      6128 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |     10970 |
|                    Δ                     |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      4842 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      4842 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3767 |      3768 |      3768 |      3768 |      3768 |      3787 |      3989 |      6128 |
|                  jbird                   |      1990 |      1991 |      1991 |      1991 |      1991 |      2006 |      2105 |     10970 |
|                    Δ                     |     -1777 |     -1777 |     -1777 |     -1777 |     -1777 |     -1781 |     -1884 |      4842 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |      4842 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6128 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10970 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4842 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4842 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       187 |       194 |       199 |       204 |       209 |       231 |       301 |      4921 |
|                  jbird                   |        95 |        99 |       101 |       104 |       106 |       126 |       198 |      9490 |
|                    Δ                     |       -92 |       -95 |       -98 |      -100 |      -103 |      -105 |      -103 |      4569 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        45 |        34 |      4569 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       188 |       196 |       200 |       205 |       211 |       227 |       303 |      4921 |
|                  jbird                   |        97 |       100 |       102 |       106 |       108 |       121 |       200 |      9490 |
|                    Δ                     |       -91 |       -96 |       -98 |       -99 |      -103 |      -106 |      -103 |      4569 |
|              Improvement %               |        48 |        49 |        49 |        48 |        49 |        47 |        34 |      4569 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5358 |      5151 |      5039 |      4915 |      4791 |      4327 |      3319 |      4921 |
|                  jbird                   |     10531 |     10135 |      9935 |      9615 |      9415 |      7951 |      5053 |      9490 |
|                    Δ                     |      5173 |      4984 |      4896 |      4700 |      4624 |      3624 |      1734 |      4569 |
|              Improvement %               |        97 |        97 |        97 |        96 |        97 |        84 |        52 |      4569 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      4921 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      9490 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      4569 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      4569 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4921 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4569 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4569 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4921 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4569 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4569 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4921 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9490 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4569 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4569 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       327 |       327 |       327 |       327 |       327 |       327 |       327 |      4921 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       213 |       213 |      9490 |
|                    Δ                     |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      4569 |
|              Improvement %               |        35 |        35 |        35 |        35 |        35 |        35 |        35 |      4569 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5091 |      5091 |      5091 |      5091 |      5091 |      5112 |      5427 |      4921 |
|                  jbird                   |      2397 |      2398 |      2398 |      2398 |      2398 |      2413 |      2469 |      9490 |
|                    Δ                     |     -2694 |     -2693 |     -2693 |     -2693 |     -2693 |     -2699 |     -2958 |      4569 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        55 |      4569 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4921 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9490 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4569 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4569 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7541 |      7835 |      8167 |      8335 |      8423 |      8879 |     37917 |     86913 |
|                  jbird                   |      7083 |      7375 |      7459 |      7795 |      7919 |      8295 |     44084 |     89117 |
|                    Δ                     |      -458 |      -460 |      -708 |      -540 |      -504 |      -584 |      6167 |      2204 |
|              Improvement %               |         6 |         6 |         9 |         6 |         6 |         7 |       -16 |      2204 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9208 |      9503 |      9959 |     10127 |     10255 |     10879 |     27416 |     86913 |
|                  jbird                   |      8874 |      9175 |      9335 |      9711 |      9879 |     10423 |     46000 |     89117 |
|                    Δ                     |      -334 |      -328 |      -624 |      -416 |      -376 |      -456 |     18584 |      2204 |
|              Improvement %               |         4 |         3 |         6 |         4 |         4 |         4 |       -68 |      2204 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       133 |       128 |       122 |       120 |       119 |       113 |        26 |     86913 |
|                  jbird                   |       141 |       136 |       134 |       128 |       126 |       121 |        23 |     89117 |
|                    Δ                     |         8 |         8 |        12 |         8 |         7 |         8 |        -3 |      2204 |
|              Improvement %               |         6 |         6 |        10 |         7 |         6 |         7 |       -12 |      2204 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     86913 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     89117 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2204 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      2204 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     86913 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89117 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2204 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     86913 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89117 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2204 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     86913 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     89117 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      2204 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      2204 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     86913 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     89117 |
|                    Δ                     |       176 |       176 |       176 |       176 |       176 |       176 |       176 |      2204 |
|              Improvement %               |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      2204 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       192 |       193 |       193 |       193 |       193 |       193 |       220 |     86913 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       221 |     89117 |
|                    Δ                     |       -28 |       -29 |       -29 |       -29 |       -29 |       -29 |         1 |      2204 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |         0 |      2204 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     86913 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     89117 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      2204 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      2204 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2376 |      2474 |      2513 |      2556 |      2591 |      2673 |      2679 |       397 |
|                  jbird                   |      1565 |      1614 |      1645 |      1671 |      1692 |      1791 |      1846 |       607 |
|                    Δ                     |      -811 |      -860 |      -868 |      -885 |      -899 |      -882 |      -833 |       210 |
|              Improvement %               |        34 |        35 |        35 |        35 |        35 |        33 |        31 |       210 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2378 |      2476 |      2515 |      2556 |      2585 |      2666 |      2679 |       397 |
|                  jbird                   |      1567 |      1615 |      1647 |      1671 |      1693 |      1785 |      1839 |       607 |
|                    Δ                     |      -811 |      -861 |      -868 |      -885 |      -892 |      -881 |      -840 |       210 |
|              Improvement %               |        34 |        35 |        35 |        35 |        35 |        33 |        31 |       210 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       421 |       404 |       398 |       392 |       386 |       374 |       373 |       397 |
|                  jbird                   |       639 |       620 |       608 |       599 |       591 |       558 |       542 |       607 |
|                    Δ                     |       218 |       216 |       210 |       207 |       205 |       184 |       169 |       210 |
|              Improvement %               |        52 |        53 |        53 |        53 |        53 |        49 |        45 |       210 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       397 |
|                  jbird                   |        17 |        19 |        19 |        19 |        19 |        19 |        19 |       607 |
|                    Δ                     |         0 |         2 |         2 |         2 |         2 |         2 |         2 |       210 |
|              Improvement %               |         0 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       210 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       397 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       607 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       210 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       210 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       397 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       607 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       210 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       210 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       397 |
|                  jbird                   |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       607 |
|                    Δ                     |     -2450 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |       210 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       210 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |       397 |
|                  jbird                   |      3568 |      3585 |      3585 |      3585 |      3585 |      3585 |      3585 |       607 |
|                    Δ                     |      -630 |      -613 |      -613 |      -613 |      -613 |      -613 |      -613 |       210 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       210 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        60 |        60 |       397 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        39 |        39 |       607 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       210 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        35 |        35 |       210 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       397 |
|                  jbird                   |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       607 |
|                    Δ                     |     -2450 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |       210 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       210 |

<p>
</details>

