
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
|                foundation                |      3539 |      3701 |      3746 |      3779 |      3807 |      4268 |      4485 |       267 |
|                  jbird                   |      2138 |      2206 |      2218 |      2234 |      2247 |      2392 |      5961 |       447 |
|                    Δ                     |     -1401 |     -1495 |     -1528 |     -1545 |     -1560 |     -1876 |      1476 |       180 |
|              Improvement %               |        40 |        40 |        41 |        41 |        41 |        44 |       -33 |       180 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3541 |      3703 |      3744 |      3779 |      3809 |      4272 |      4489 |       267 |
|                  jbird                   |      2140 |      2206 |      2220 |      2234 |      2249 |      2394 |      2587 |       447 |
|                    Δ                     |     -1401 |     -1497 |     -1524 |     -1545 |     -1560 |     -1878 |     -1902 |       180 |
|              Improvement %               |        40 |        40 |        41 |        41 |        41 |        44 |        42 |       180 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       283 |       270 |       267 |       265 |       263 |       234 |       223 |       267 |
|                  jbird                   |       468 |       454 |       451 |       448 |       445 |       418 |       168 |       447 |
|                    Δ                     |       185 |       184 |       184 |       183 |       182 |       184 |       -55 |       180 |
|              Improvement %               |        65 |        68 |        69 |        69 |        69 |        79 |       -25 |       180 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       267 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        21 |        21 |       447 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       180 |
|              Improvement %               |         0 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |       180 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       267 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       447 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       180 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       180 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       267 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       447 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       180 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       180 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       267 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       447 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       180 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       180 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6332 |      6332 |      6332 |      6332 |      6332 |      6332 |      6332 |       267 |
|                  jbird                   |      5165 |      5165 |      5165 |      5165 |      5165 |      5165 |      5165 |       447 |
|                    Δ                     |     -1167 |     -1167 |     -1167 |     -1167 |     -1167 |     -1167 |     -1167 |       180 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       180 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        95 |        95 |        95 |        95 |        95 |        98 |        98 |       267 |
|                  jbird                   |        55 |        55 |        55 |        55 |        55 |        56 |        58 |       447 |
|                    Δ                     |       -40 |       -40 |       -40 |       -40 |       -40 |       -42 |       -40 |       180 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        43 |        41 |       180 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       267 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       447 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       180 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       180 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       884 |       917 |       935 |       995 |      1025 |      1138 |      1170 |      1038 |
|                  jbird                   |       537 |       550 |       561 |       572 |       580 |       598 |       623 |      1766 |
|                    Δ                     |      -347 |      -367 |      -374 |      -423 |      -445 |      -540 |      -547 |       728 |
|              Improvement %               |        39 |        40 |        40 |        43 |        43 |        47 |        47 |       728 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       886 |       919 |       935 |       997 |      1027 |      1139 |      1172 |      1038 |
|                  jbird                   |       539 |       553 |       563 |       573 |       581 |       598 |       618 |      1766 |
|                    Δ                     |      -347 |      -366 |      -372 |      -424 |      -446 |      -541 |      -554 |       728 |
|              Improvement %               |        39 |        40 |        40 |        43 |        43 |        47 |        47 |       728 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1132 |      1091 |      1070 |      1005 |       976 |       880 |       855 |      1038 |
|                  jbird                   |      1861 |      1818 |      1783 |      1749 |      1725 |      1674 |      1605 |      1766 |
|                    Δ                     |       729 |       727 |       713 |       744 |       749 |       794 |       750 |       728 |
|              Improvement %               |        64 |        67 |        67 |        74 |        77 |        90 |        88 |       728 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1038 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1766 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       728 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1766 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       728 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1766 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       728 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1038 |
|                  jbird                   |      3201 |      3201 |      3201 |      3201 |      3201 |      3201 |      3201 |      1766 |
|                    Δ                     |     -3149 |     -3149 |     -3149 |     -3149 |     -3149 |     -3149 |     -3149 |       728 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       728 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1038 |
|                  jbird                   |      1287 |      1287 |      1287 |      1287 |      1287 |      1287 |      1287 |      1766 |
|                    Δ                     |      -296 |      -296 |      -296 |      -296 |      -296 |      -296 |      -296 |       728 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       728 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        24 |        25 |      1038 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1766 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       728 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        40 |       728 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1038 |
|                  jbird                   |      3201 |      3201 |      3201 |      3201 |      3201 |      3201 |      3201 |      1766 |
|                    Δ                     |     -3149 |     -3149 |     -3149 |     -3149 |     -3149 |     -3149 |     -3149 |       728 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       728 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1713 |      1786 |      1815 |      1841 |      1874 |      1937 |      1988 |       549 |
|                  jbird                   |      1092 |      1110 |      1123 |      1154 |      1164 |      1183 |      4224 |       878 |
|                    Δ                     |      -621 |      -676 |      -692 |      -687 |      -710 |      -754 |      2236 |       329 |
|              Improvement %               |        36 |        38 |        38 |        37 |        38 |        39 |      -112 |       329 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1715 |      1789 |      1816 |      1841 |      1876 |      1940 |      1991 |       549 |
|                  jbird                   |      1094 |      1112 |      1124 |      1155 |      1165 |      1184 |      1328 |       878 |
|                    Δ                     |      -621 |      -677 |      -692 |      -686 |      -711 |      -756 |      -663 |       329 |
|              Improvement %               |        36 |        38 |        38 |        37 |        38 |        39 |        33 |       329 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       584 |       560 |       551 |       543 |       534 |       516 |       503 |       549 |
|                  jbird                   |       916 |       901 |       891 |       867 |       859 |       846 |       237 |       878 |
|                    Δ                     |       332 |       341 |       340 |       324 |       325 |       330 |      -266 |       329 |
|              Improvement %               |        57 |        61 |        62 |        60 |        61 |        64 |       -53 |       329 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       549 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       878 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       329 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       329 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       549 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       878 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       329 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       329 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       549 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       878 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       329 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       329 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       549 |
|                  jbird                   |      6371 |      6371 |      6374 |      6374 |      6374 |      6374 |      6374 |       878 |
|                    Δ                     |     -6316 |     -6316 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |       329 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       329 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |       549 |
|                  jbird                   |      2574 |      2574 |      3082 |      3098 |      3098 |      3098 |      3098 |       878 |
|                    Δ                     |      -592 |      -592 |       -84 |       -68 |       -68 |       -68 |       -68 |       329 |
|              Improvement %               |        19 |        19 |         3 |         2 |         2 |         2 |         2 |       329 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |        48 |        48 |        48 |        48 |        49 |        49 |       549 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        29 |        29 |       878 |
|                    Δ                     |       -19 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       329 |
|              Improvement %               |        40 |        42 |        42 |        42 |        42 |        41 |        41 |       329 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       549 |
|                  jbird                   |      6371 |      6371 |      6374 |      6374 |      6374 |      6374 |      6374 |       878 |
|                    Δ                     |     -6316 |     -6316 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |       329 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       329 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        19 |        19 |        19 |        19 |        20 |        20 |        54 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        12 |        12 |        89 |
|                    Δ                     |        -7 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        35 |
|              Improvement %               |        39 |        42 |        42 |        42 |        42 |        40 |        40 |        35 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        19 |        19 |        19 |        19 |        20 |        20 |        54 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        12 |        12 |        89 |
|                    Δ                     |        -7 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        35 |
|              Improvement %               |        39 |        42 |        42 |        42 |        42 |        40 |        40 |        35 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        55 |        54 |        53 |        53 |        53 |        50 |        50 |        54 |
|                  jbird                   |        92 |        90 |        89 |        88 |        87 |        83 |        83 |        89 |
|                    Δ                     |        37 |        36 |        36 |        35 |        34 |        33 |        33 |        35 |
|              Improvement %               |        67 |        67 |        68 |        66 |        64 |        66 |        66 |        35 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        45 |        54 |
|                  jbird                   |        45 |        49 |        49 |        49 |        49 |        49 |        49 |        89 |
|                    Δ                     |         0 |         4 |         4 |         4 |         4 |         4 |         4 |        35 |
|              Improvement %               |         0 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        35 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        89 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        89 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        54 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        89 |
|                    Δ                     |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |        35 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |        35 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        31 |        31 |        31 |        31 |        31 |        31 |        54 |
|                  jbird                   |        30 |        30 |        30 |        30 |        32 |        32 |        32 |        89 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |         1 |         1 |         1 |        35 |
|              Improvement %               |         3 |         3 |         3 |         3 |        -3 |        -3 |        -3 |        35 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       476 |       477 |       477 |       477 |       477 |       478 |       478 |        54 |
|                  jbird                   |       277 |       277 |       277 |       277 |       277 |       279 |       279 |        89 |
|                    Δ                     |      -199 |      -200 |      -200 |      -200 |      -200 |      -199 |      -199 |        35 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |        35 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        54 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        89 |
|                    Δ                     |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |        35 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |        35 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       226 |       230 |       233 |       239 |       253 |       276 |      4259 |
|                  jbird                   |       133 |       137 |       139 |       141 |       142 |       155 |       175 |      6987 |
|                    Δ                     |       -85 |       -89 |       -91 |       -92 |       -97 |       -98 |      -101 |      2728 |
|              Improvement %               |        39 |        39 |        40 |        39 |        41 |        39 |        37 |      2728 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       220 |       228 |       232 |       236 |       240 |       254 |       278 |      4259 |
|                  jbird                   |       134 |       139 |       141 |       143 |       144 |       152 |       173 |      6987 |
|                    Δ                     |       -86 |       -89 |       -91 |       -93 |       -96 |      -102 |      -105 |      2728 |
|              Improvement %               |        39 |        39 |        39 |        39 |        40 |        40 |        38 |      2728 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4593 |      4427 |      4355 |      4287 |      4183 |      3949 |      3627 |      4259 |
|                  jbird                   |      7542 |      7287 |      7215 |      7111 |      7031 |      6439 |      5705 |      6987 |
|                    Δ                     |      2949 |      2860 |      2860 |      2824 |      2848 |      2490 |      2078 |      2728 |
|              Improvement %               |        64 |        65 |        66 |        66 |        68 |        63 |        57 |      2728 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      4259 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      6987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4259 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4259 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4259 |
|                  jbird                   |       819 |       819 |       819 |       820 |       820 |       820 |       820 |      6987 |
|                    Δ                     |      -769 |      -769 |      -769 |      -768 |      -768 |      -768 |      -768 |      2728 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2728 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       394 |       394 |       394 |       394 |       394 |       394 |       394 |      4259 |
|                  jbird                   |       370 |       370 |       370 |       386 |       386 |       386 |       386 |      6987 |
|                    Δ                     |       -24 |       -24 |       -24 |        -8 |        -8 |        -8 |        -8 |      2728 |
|              Improvement %               |         6 |         6 |         6 |         2 |         2 |         2 |         2 |      2728 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5966 |      5968 |      5968 |      5968 |      5968 |      6140 |      6199 |      4259 |
|                  jbird                   |      3488 |      3490 |      3492 |      3492 |      3492 |      3609 |      3689 |      6987 |
|                    Δ                     |     -2478 |     -2478 |     -2476 |     -2476 |     -2476 |     -2531 |     -2510 |      2728 |
|              Improvement %               |        42 |        42 |        41 |        41 |        41 |        41 |        40 |      2728 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4259 |
|                  jbird                   |       819 |       819 |       819 |       820 |       820 |       820 |       820 |      6987 |
|                    Δ                     |      -769 |      -769 |      -769 |      -768 |      -768 |      -768 |      -768 |      2728 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2728 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       103 |       104 |       108 |       110 |       146 |       149 |       162 |      8679 |
|                  jbird                   |       105 |       108 |       110 |       112 |       115 |       122 |       143 |      8750 |
|                    Δ                     |         2 |         4 |         2 |         2 |       -31 |       -27 |       -19 |        71 |
|              Improvement %               |        -2 |        -4 |        -2 |        -2 |        21 |        18 |        12 |        71 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       105 |       106 |       110 |       112 |       147 |       151 |       161 |      8679 |
|                  jbird                   |       106 |       110 |       112 |       114 |       117 |       122 |       138 |      8750 |
|                    Δ                     |         1 |         4 |         2 |         2 |       -30 |       -29 |       -23 |        71 |
|              Improvement %               |        -1 |        -4 |        -2 |        -2 |        20 |        19 |        14 |        71 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9736 |      9623 |      9287 |      9071 |      6879 |      6715 |      6192 |      8679 |
|                  jbird                   |      9558 |      9295 |      9127 |      8951 |      8679 |      8231 |      6981 |      8750 |
|                    Δ                     |      -178 |      -328 |      -160 |      -120 |      1800 |      1516 |       789 |        71 |
|              Improvement %               |        -2 |        -3 |        -2 |        -1 |        26 |        23 |        13 |        71 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      8679 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      8750 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |        71 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        71 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8679 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8750 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        71 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        71 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8679 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8750 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        71 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        71 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8679 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8750 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |        71 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |        71 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       173 |       173 |       173 |       173 |       173 |       173 |       173 |      8679 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      8750 |
|                    Δ                     |       214 |       214 |       214 |       214 |       214 |       214 |       214 |        71 |
|              Improvement %               |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |        71 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3395 |      3396 |      3396 |      3396 |      3396 |      3412 |      3419 |      8679 |
|                  jbird                   |      2630 |      2632 |      2632 |      2632 |      2632 |      2646 |      2770 |      8750 |
|                    Δ                     |      -765 |      -764 |      -764 |      -764 |      -764 |      -766 |      -649 |        71 |
|              Improvement %               |        23 |        22 |        22 |        22 |        22 |        22 |        19 |        71 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8679 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8750 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |        71 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |        71 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13411 |     13754 |     14000 |     14279 |     14664 |     16129 |     16129 |        71 |
|                  jbird                   |      7740 |      7938 |      8012 |      8081 |      8208 |      8348 |      8373 |       125 |
|                    Δ                     |     -5671 |     -5816 |     -5988 |     -6198 |     -6456 |     -7781 |     -7756 |        54 |
|              Improvement %               |        42 |        42 |        43 |        43 |        44 |        48 |        48 |        54 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13412 |     13754 |     14000 |     14270 |     14655 |     16122 |     16122 |        71 |
|                  jbird                   |      7734 |      7934 |      8012 |      8077 |      8204 |      8352 |      8374 |       125 |
|                    Δ                     |     -5678 |     -5820 |     -5988 |     -6193 |     -6451 |     -7770 |     -7748 |        54 |
|              Improvement %               |        42 |        42 |        43 |        43 |        44 |        48 |        48 |        54 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        73 |        71 |        70 |        68 |        62 |        62 |        71 |
|                  jbird                   |       129 |       126 |       125 |       124 |       122 |       120 |       119 |       125 |
|                    Δ                     |        54 |        53 |        54 |        54 |        54 |        58 |        57 |        54 |
|              Improvement %               |        72 |        73 |        76 |        77 |        79 |        94 |        92 |        54 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        32 |        32 |        32 |        32 |        32 |        32 |        71 |
|                  jbird                   |        36 |        38 |        39 |        39 |        39 |        39 |        39 |       125 |
|                    Δ                     |         5 |         6 |         7 |         7 |         7 |         7 |         7 |        54 |
|              Improvement %               |       -16 |       -19 |       -22 |       -22 |       -22 |       -22 |       -22 |        54 |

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
|                foundation                |       404 |       404 |       404 |       404 |       404 |       404 |       404 |        71 |
|                  jbird                   |       225 |       225 |       225 |       226 |       226 |       226 |       227 |       125 |
|                    Δ                     |      -179 |      -179 |      -179 |      -178 |      -178 |      -178 |      -177 |        54 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |        54 |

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
|                foundation                |       149 |       153 |       154 |       156 |       174 |       176 |       186 |      6200 |
|                  jbird                   |        88 |        90 |        91 |        94 |        95 |       101 |       120 |     10430 |
|                    Δ                     |       -61 |       -63 |       -63 |       -62 |       -79 |       -75 |       -66 |      4230 |
|              Improvement %               |        41 |        41 |        41 |        40 |        45 |        43 |        35 |      4230 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       151 |       155 |       156 |       158 |       176 |       178 |       187 |      6200 |
|                  jbird                   |        90 |        92 |        93 |        96 |        97 |       102 |       115 |     10430 |
|                    Δ                     |       -61 |       -63 |       -63 |       -62 |       -79 |       -76 |       -72 |      4230 |
|              Improvement %               |        40 |        41 |        40 |        39 |        45 |        43 |        39 |      4230 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6698 |      6523 |      6487 |      6415 |      5739 |      5695 |      5367 |      6200 |
|                  jbird                   |     11369 |     11087 |     10975 |     10607 |     10487 |      9871 |      8333 |     10430 |
|                    Δ                     |      4671 |      4564 |      4488 |      4192 |      4748 |      4176 |      2966 |      4230 |
|              Improvement %               |        70 |        70 |        69 |        65 |        83 |        73 |        55 |      4230 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      6200 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     10430 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      4230 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      4230 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6200 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10430 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4230 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4230 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6200 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10430 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4230 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4230 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6200 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10430 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4230 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4230 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       342 |       342 |       342 |       342 |       342 |       342 |       342 |      6200 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |     10430 |
|                    Δ                     |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      4230 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      4230 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3767 |      3768 |      3768 |      3768 |      3768 |      3787 |      3989 |      6200 |
|                  jbird                   |      1990 |      1991 |      1991 |      1991 |      1991 |      2006 |      2106 |     10430 |
|                    Δ                     |     -1777 |     -1777 |     -1777 |     -1777 |     -1777 |     -1781 |     -1883 |      4230 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |      4230 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6200 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10430 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4230 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4230 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       198 |       203 |       205 |       207 |       209 |       221 |       245 |      4774 |
|                  jbird                   |       101 |       105 |       106 |       108 |       109 |       119 |       148 |      9067 |
|                    Δ                     |       -97 |       -98 |       -99 |       -99 |      -100 |      -102 |       -97 |      4293 |
|              Improvement %               |        49 |        48 |        48 |        48 |        48 |        46 |        40 |      4293 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       200 |       205 |       207 |       209 |       211 |       218 |       241 |      4774 |
|                  jbird                   |       103 |       107 |       108 |       110 |       111 |       117 |       144 |      9067 |
|                    Δ                     |       -97 |       -98 |       -99 |       -99 |      -100 |      -101 |       -97 |      4293 |
|              Improvement %               |        48 |        48 |        48 |        47 |        47 |        46 |        40 |      4293 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5044 |      4923 |      4871 |      4827 |      4779 |      4523 |      4089 |      4774 |
|                  jbird                   |      9909 |      9567 |      9399 |      9263 |      9199 |      8399 |      6740 |      9067 |
|                    Δ                     |      4865 |      4644 |      4528 |      4436 |      4420 |      3876 |      2651 |      4293 |
|              Improvement %               |        96 |        94 |        93 |        92 |        92 |        86 |        65 |      4293 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      4774 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      9067 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      4293 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      4293 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4774 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9067 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4293 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4293 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4774 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9067 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4293 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4293 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4774 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9067 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4293 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4293 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       327 |       327 |       327 |       327 |       327 |       327 |       327 |      4774 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       213 |       213 |      9067 |
|                    Δ                     |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      4293 |
|              Improvement %               |        35 |        35 |        35 |        35 |        35 |        35 |        35 |      4293 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5090 |      5091 |      5091 |      5091 |      5091 |      5112 |      5427 |      4774 |
|                  jbird                   |      2397 |      2398 |      2398 |      2398 |      2398 |      2413 |      2471 |      9067 |
|                    Δ                     |     -2693 |     -2693 |     -2693 |     -2693 |     -2693 |     -2699 |     -2956 |      4293 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        54 |      4293 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4774 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9067 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4293 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4293 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7917 |      8423 |      8591 |      8879 |      9047 |      9255 |     24750 |     79802 |
|                  jbird                   |      7542 |      7919 |      8003 |      8127 |      8215 |      8463 |     25625 |     85835 |
|                    Δ                     |      -375 |      -504 |      -588 |      -752 |      -832 |      -792 |       875 |      6033 |
|              Improvement %               |         5 |         6 |         7 |         8 |         9 |         9 |        -4 |      6033 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9791 |     10423 |     10631 |     10879 |     11087 |     11463 |     23000 |     79802 |
|                  jbird                   |      9292 |      9751 |      9839 |     10007 |     10167 |     10503 |     23416 |     85835 |
|                    Δ                     |      -499 |      -672 |      -792 |      -872 |      -920 |      -960 |       416 |      6033 |
|              Improvement %               |         5 |         6 |         7 |         8 |         8 |         8 |        -2 |      6033 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       126 |       119 |       117 |       113 |       111 |       108 |        40 |     79802 |
|                  jbird                   |       133 |       126 |       125 |       123 |       122 |       118 |        39 |     85835 |
|                    Δ                     |         7 |         7 |         8 |        10 |        11 |        10 |        -1 |      6033 |
|              Improvement %               |         6 |         6 |         7 |         9 |        10 |         9 |        -2 |      6033 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     79802 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     85835 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      6033 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      6033 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79802 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85835 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6033 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6033 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     79802 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85835 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6033 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6033 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     79802 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     85835 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      6033 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      6033 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     79802 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     85835 |
|                    Δ                     |       176 |       176 |       176 |       176 |       176 |       176 |       176 |      6033 |
|              Improvement %               |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      6033 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       192 |       193 |       193 |       193 |       193 |       193 |       214 |     79802 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       248 |     85835 |
|                    Δ                     |       -28 |       -29 |       -29 |       -29 |       -29 |       -29 |        34 |      6033 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |       -16 |      6033 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     79802 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     85835 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      6033 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      6033 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2491 |      2595 |      2621 |      2656 |      2716 |      2804 |      2938 |       379 |
|                  jbird                   |      1672 |      1714 |      1730 |      1750 |      1769 |      1892 |      1924 |       575 |
|                    Δ                     |      -819 |      -881 |      -891 |      -906 |      -947 |      -912 |     -1014 |       196 |
|              Improvement %               |        33 |        34 |        34 |        34 |        35 |        33 |        35 |       196 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2493 |      2597 |      2621 |      2656 |      2714 |      2806 |      2930 |       379 |
|                  jbird                   |      1675 |      1715 |      1731 |      1750 |      1770 |      1887 |      1926 |       575 |
|                    Δ                     |      -818 |      -882 |      -890 |      -906 |      -944 |      -919 |     -1004 |       196 |
|              Improvement %               |        33 |        34 |        34 |        34 |        35 |        33 |        34 |       196 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       401 |       385 |       382 |       376 |       368 |       357 |       340 |       379 |
|                  jbird                   |       598 |       584 |       578 |       572 |       565 |       528 |       520 |       575 |
|                    Δ                     |       197 |       199 |       196 |       196 |       197 |       171 |       180 |       196 |
|              Improvement %               |        49 |        52 |        51 |        52 |        54 |        48 |        53 |       196 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       379 |
|                  jbird                   |        17 |        18 |        18 |        18 |        18 |        18 |        18 |       575 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       196 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       196 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       575 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       575 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       379 |
|                  jbird                   |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       575 |
|                    Δ                     |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |       196 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       196 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |       379 |
|                  jbird                   |      3585 |      3585 |      3585 |      3585 |      3585 |      3585 |      3585 |       575 |
|                    Δ                     |      -613 |      -613 |      -613 |      -613 |      -613 |      -613 |      -613 |       196 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       196 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        58 |        58 |        58 |        59 |        60 |        60 |       379 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        39 |        39 |       575 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -21 |       -21 |       -21 |       196 |
|              Improvement %               |        34 |        34 |        34 |        34 |        36 |        35 |        35 |       196 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       379 |
|                  jbird                   |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       575 |
|                    Δ                     |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |       196 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       196 |

<p>
</details>

