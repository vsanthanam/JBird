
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
|                foundation                |      3572 |      3674 |      3721 |      3772 |      3801 |      4063 |      4408 |       268 |
|                  jbird                   |      2171 |      2236 |      2257 |      2275 |      2298 |      2894 |      8331 |       437 |
|                    Δ                     |     -1401 |     -1438 |     -1464 |     -1497 |     -1503 |     -1169 |      3923 |       169 |
|              Improvement %               |        39 |        39 |        39 |        40 |        40 |        29 |       -89 |       169 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3573 |      3674 |      3719 |      3770 |      3803 |      4069 |      4412 |       268 |
|                  jbird                   |      2173 |      2236 |      2257 |      2275 |      2298 |      2888 |      3273 |       437 |
|                    Δ                     |     -1400 |     -1438 |     -1462 |     -1495 |     -1505 |     -1181 |     -1139 |       169 |
|              Improvement %               |        39 |        39 |        39 |        40 |        40 |        29 |        26 |       169 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       280 |       272 |       269 |       265 |       263 |       246 |       227 |       268 |
|                  jbird                   |       461 |       448 |       443 |       440 |       436 |       346 |       120 |       437 |
|                    Δ                     |       181 |       176 |       174 |       175 |       173 |       100 |      -107 |       169 |
|              Improvement %               |        65 |        65 |        65 |        66 |        66 |        41 |       -47 |       169 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       268 |
|                  jbird                   |        21 |        22 |        22 |        22 |        22 |        22 |        22 |       437 |
|                    Δ                     |         1 |         2 |         2 |         2 |         2 |         2 |         2 |       169 |
|              Improvement %               |        -5 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       169 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       268 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       437 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       169 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       169 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       268 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       437 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       169 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       169 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       268 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       437 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       169 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       169 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6332 |      6332 |      6332 |      6332 |      6332 |      6332 |      6332 |       268 |
|                  jbird                   |      5165 |      5165 |      6213 |      6213 |      6213 |      6213 |      6213 |       437 |
|                    Δ                     |     -1167 |     -1167 |      -119 |      -119 |      -119 |      -119 |      -119 |       169 |
|              Improvement %               |        18 |        18 |         2 |         2 |         2 |         2 |         2 |       169 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        97 |        97 |        97 |        97 |        97 |        97 |        97 |       268 |
|                  jbird                   |        56 |        57 |        57 |        57 |        57 |        57 |        57 |       437 |
|                    Δ                     |       -41 |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       169 |
|              Improvement %               |        42 |        41 |        41 |        41 |        41 |        41 |        41 |       169 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       268 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       437 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       169 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       169 |

<p>
</details>

### Encode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       847 |       895 |       919 |       934 |       951 |       982 |       989 |      1086 |
|                  jbird                   |       525 |       564 |       573 |       585 |       604 |       619 |      6459 |      1716 |
|                    Δ                     |      -322 |      -331 |      -346 |      -349 |      -347 |      -363 |      5470 |       630 |
|              Improvement %               |        38 |        37 |        38 |        37 |        36 |        37 |      -553 |       630 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       848 |       897 |       919 |       934 |       953 |       983 |       995 |      1086 |
|                  jbird                   |       527 |       566 |       574 |       586 |       605 |       621 |       688 |      1716 |
|                    Δ                     |      -321 |      -331 |      -345 |      -348 |      -348 |      -362 |      -307 |       630 |
|              Improvement %               |        38 |        37 |        38 |        37 |        37 |        37 |        31 |       630 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1181 |      1117 |      1089 |      1070 |      1052 |      1018 |      1011 |      1086 |
|                  jbird                   |      1904 |      1773 |      1747 |      1711 |      1656 |      1616 |       155 |      1716 |
|                    Δ                     |       723 |       656 |       658 |       641 |       604 |       598 |      -856 |       630 |
|              Improvement %               |        61 |        59 |        60 |        60 |        57 |        59 |       -85 |       630 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1086 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1716 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       630 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       630 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1086 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1716 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       630 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       630 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1086 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1716 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       630 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       630 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1086 |
|                  jbird                   |      3203 |      3203 |      3203 |      3203 |      3203 |      3203 |      3203 |      1716 |
|                    Δ                     |     -3147 |     -3147 |     -3147 |     -3147 |     -3147 |     -3147 |     -3147 |       630 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       630 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1086 |
|                  jbird                   |      1533 |      1533 |      1533 |      1533 |      1533 |      1533 |      1533 |      1716 |
|                    Δ                     |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       630 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       630 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        25 |        25 |        25 |      1086 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1716 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -11 |       -11 |       -10 |       630 |
|              Improvement %               |        42 |        42 |        42 |        42 |        44 |        44 |        40 |       630 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1086 |
|                  jbird                   |      3203 |      3203 |      3203 |      3203 |      3203 |      3203 |      3203 |      1716 |
|                    Δ                     |     -3147 |     -3147 |     -3147 |     -3147 |     -3147 |     -3147 |     -3147 |       630 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       630 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1767 |      1828 |      1848 |      1877 |      1940 |      2052 |      2116 |       537 |
|                  jbird                   |      1053 |      1117 |      1142 |      1160 |      1178 |      1217 |      1284 |       875 |
|                    Δ                     |      -714 |      -711 |      -706 |      -717 |      -762 |      -835 |      -832 |       338 |
|              Improvement %               |        40 |        39 |        38 |        38 |        39 |        41 |        39 |       338 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1769 |      1830 |      1849 |      1878 |      1938 |      2053 |      2118 |       537 |
|                  jbird                   |      1055 |      1119 |      1143 |      1161 |      1179 |      1219 |      1286 |       875 |
|                    Δ                     |      -714 |      -711 |      -706 |      -717 |      -759 |      -834 |      -832 |       338 |
|              Improvement %               |        40 |        39 |        38 |        38 |        39 |        41 |        39 |       338 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       566 |       547 |       541 |       533 |       516 |       487 |       473 |       537 |
|                  jbird                   |       950 |       895 |       877 |       862 |       850 |       822 |       779 |       875 |
|                    Δ                     |       384 |       348 |       336 |       329 |       334 |       335 |       306 |       338 |
|              Improvement %               |        68 |        64 |        62 |        62 |        65 |        69 |        65 |       338 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       537 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       875 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       338 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       338 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       537 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       875 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       338 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       338 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       537 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       875 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       338 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       338 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       537 |
|                  jbird                   |      6371 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       875 |
|                    Δ                     |     -6316 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |       338 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       338 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |       537 |
|                  jbird                   |      2574 |      2574 |      3098 |      3098 |      3098 |      3098 |      3098 |       875 |
|                    Δ                     |      -592 |      -592 |       -68 |       -68 |       -68 |       -68 |       -68 |       338 |
|              Improvement %               |        19 |        19 |         2 |         2 |         2 |         2 |         2 |       338 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        49 |        49 |        49 |        49 |        49 |        49 |        49 |       537 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        29 |        29 |       875 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -20 |       -20 |       338 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        41 |        41 |       338 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       537 |
|                  jbird                   |      6371 |      6374 |      6374 |      6374 |      6374 |      6374 |      6374 |       875 |
|                    Δ                     |     -6316 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |     -6313 |       338 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       338 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        20 |        20 |        20 |        20 |        54 |
|                  jbird                   |        11 |        11 |        11 |        11 |        12 |        12 |        12 |        89 |
|                    Δ                     |        -7 |        -7 |        -7 |        -9 |        -8 |        -8 |        -8 |        35 |
|              Improvement %               |        39 |        39 |        39 |        45 |        40 |        40 |        40 |        35 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        20 |        20 |        20 |        20 |        54 |
|                  jbird                   |        11 |        11 |        11 |        11 |        12 |        12 |        12 |        89 |
|                    Δ                     |        -7 |        -7 |        -7 |        -9 |        -8 |        -8 |        -8 |        35 |
|              Improvement %               |        39 |        39 |        39 |        45 |        40 |        40 |        40 |        35 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        56 |        55 |        54 |        51 |        50 |        49 |        49 |        54 |
|                  jbird                   |        91 |        89 |        88 |        87 |        86 |        83 |        83 |        89 |
|                    Δ                     |        35 |        34 |        34 |        36 |        36 |        34 |        34 |        35 |
|              Improvement %               |        62 |        62 |        63 |        71 |        72 |        69 |        69 |        35 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        45 |        54 |
|                  jbird                   |        46 |        49 |        49 |        49 |        49 |        49 |        49 |        89 |
|                    Δ                     |         1 |         4 |         4 |         4 |         4 |         4 |         4 |        35 |
|              Improvement %               |        -2 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        35 |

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
|                  jbird                   |        30 |        30 |        30 |        32 |        32 |        32 |        32 |        89 |
|                    Δ                     |        -1 |        -1 |        -1 |         1 |         1 |         1 |         1 |        35 |
|              Improvement %               |         3 |         3 |         3 |        -3 |        -3 |        -3 |        -3 |        35 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       489 |       489 |       489 |       489 |       489 |       490 |       490 |        54 |
|                  jbird                   |       283 |       283 |       283 |       283 |       283 |       285 |       285 |        89 |
|                    Δ                     |      -206 |      -206 |      -206 |      -206 |      -206 |      -205 |      -205 |        35 |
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
|                foundation                |       211 |       227 |       231 |       240 |       246 |       265 |       289 |      4218 |
|                  jbird                   |       129 |       139 |       142 |       143 |       145 |       162 |       182 |      6892 |
|                    Δ                     |       -82 |       -88 |       -89 |       -97 |      -101 |      -103 |      -107 |      2674 |
|              Improvement %               |        39 |        39 |        39 |        40 |        41 |        39 |        37 |      2674 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       213 |       228 |       232 |       242 |       247 |       263 |       291 |      4218 |
|                  jbird                   |       131 |       141 |       143 |       145 |       147 |       157 |       176 |      6892 |
|                    Δ                     |       -82 |       -87 |       -89 |       -97 |      -100 |      -106 |      -115 |      2674 |
|              Improvement %               |        38 |        38 |        38 |        40 |        40 |        40 |        40 |      2674 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4737 |      4415 |      4339 |      4163 |      4067 |      3779 |      3456 |      4218 |
|                  jbird                   |      7744 |      7203 |      7067 |      6991 |      6895 |      6179 |      5503 |      6892 |
|                    Δ                     |      3007 |      2788 |      2728 |      2828 |      2828 |      2400 |      2047 |      2674 |
|              Improvement %               |        63 |        63 |        63 |        68 |        70 |        64 |        59 |      2674 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      4218 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      6892 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2674 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |      2674 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6892 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2674 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2674 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6892 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2674 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2674 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4218 |
|                  jbird                   |       820 |       820 |       820 |       820 |       820 |       820 |       820 |      6892 |
|                    Δ                     |      -768 |      -768 |      -768 |      -768 |      -768 |      -768 |      -768 |      2674 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2674 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       394 |       394 |       394 |       394 |       394 |       394 |       394 |      4218 |
|                  jbird                   |       386 |       386 |       386 |       386 |       386 |       386 |       386 |      6892 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      2674 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      2674 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6094 |      6095 |      6095 |      6095 |      6099 |      6124 |      6148 |      4218 |
|                  jbird                   |      3564 |      3566 |      3566 |      3566 |      3566 |      3594 |      3666 |      6892 |
|                    Δ                     |     -2530 |     -2529 |     -2529 |     -2529 |     -2533 |     -2530 |     -2482 |      2674 |
|              Improvement %               |        42 |        41 |        41 |        41 |        42 |        41 |        40 |      2674 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4218 |
|                  jbird                   |       820 |       820 |       820 |       820 |       820 |       820 |       820 |      6892 |
|                    Δ                     |      -768 |      -768 |      -768 |      -768 |      -768 |      -768 |      -768 |      2674 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2674 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        97 |       108 |       110 |       112 |       114 |       148 |       160 |      8767 |
|                  jbird                   |        90 |        98 |       101 |       105 |       107 |       121 |       145 |      9475 |
|                    Δ                     |        -7 |       -10 |        -9 |        -7 |        -7 |       -27 |       -15 |       708 |
|              Improvement %               |         7 |         9 |         8 |         6 |         6 |        18 |         9 |       708 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        98 |       110 |       112 |       114 |       116 |       149 |       159 |      8767 |
|                  jbird                   |        91 |       100 |       102 |       107 |       109 |       119 |       139 |      9475 |
|                    Δ                     |        -7 |       -10 |       -10 |        -7 |        -7 |       -30 |       -20 |       708 |
|              Improvement %               |         7 |         9 |         9 |         6 |         6 |        20 |        13 |       708 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10327 |      9247 |      9087 |      8927 |      8775 |      6783 |      6231 |      8767 |
|                  jbird                   |     11163 |     10223 |      9943 |      9511 |      9327 |      8271 |      6905 |      9475 |
|                    Δ                     |       836 |       976 |       856 |       584 |       552 |      1488 |       674 |       708 |
|              Improvement %               |         8 |        11 |         9 |         7 |         6 |        22 |        11 |       708 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      8767 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      9475 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       708 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       708 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8767 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9475 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       708 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       708 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8767 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9475 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       708 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       708 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8767 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9475 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       708 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |       708 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       173 |       173 |       173 |       173 |       173 |       173 |       173 |      8767 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      9475 |
|                    Δ                     |       214 |       214 |       214 |       214 |       214 |       214 |       214 |       708 |
|              Improvement %               |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |       708 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3395 |      3396 |      3396 |      3396 |      3396 |      3412 |      3420 |      8767 |
|                  jbird                   |      2630 |      2632 |      2632 |      2632 |      2632 |      2646 |      2743 |      9475 |
|                    Δ                     |      -765 |      -764 |      -764 |      -764 |      -764 |      -766 |      -677 |       708 |
|              Improvement %               |        23 |        22 |        22 |        22 |        22 |        22 |        20 |       708 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8767 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9475 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       708 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |       708 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13426 |     13853 |     14049 |     14311 |     14582 |     15066 |     15066 |        71 |
|                  jbird                   |      7779 |      7930 |      8004 |      8069 |      8122 |      8245 |      8313 |       125 |
|                    Δ                     |     -5647 |     -5923 |     -6045 |     -6242 |     -6460 |     -6821 |     -6753 |        54 |
|              Improvement %               |        42 |        43 |        43 |        44 |        44 |        45 |        45 |        54 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13423 |     13844 |     14041 |     14303 |     14582 |     15043 |     15043 |        71 |
|                  jbird                   |      7772 |      7926 |      7999 |      8065 |      8122 |      8249 |      8306 |       125 |
|                    Δ                     |     -5651 |     -5918 |     -6042 |     -6238 |     -6460 |     -6794 |     -6737 |        54 |
|              Improvement %               |        42 |        43 |        43 |        44 |        44 |        45 |        45 |        54 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        72 |        71 |        70 |        69 |        66 |        66 |        71 |
|                  jbird                   |       129 |       126 |       125 |       124 |       123 |       121 |       120 |       125 |
|                    Δ                     |        55 |        54 |        54 |        54 |        54 |        55 |        54 |        54 |
|              Improvement %               |        74 |        75 |        76 |        77 |        78 |        83 |        82 |        54 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        32 |        32 |        32 |        32 |        32 |        32 |        71 |
|                  jbird                   |        36 |        39 |        39 |        39 |        39 |        39 |        39 |       125 |
|                    Δ                     |         5 |         7 |         7 |         7 |         7 |         7 |         7 |        54 |
|              Improvement %               |       -16 |       -22 |       -22 |       -22 |       -22 |       -22 |       -22 |        54 |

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
|                  jbird                   |       229 |       229 |       229 |       229 |       229 |       229 |       230 |       125 |
|                    Δ                     |      -191 |      -191 |      -191 |      -191 |      -191 |      -192 |      -191 |        54 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        46 |        45 |        54 |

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

### Encode (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4427 |      4530 |      4571 |      4616 |      4657 |      4788 |      4855 |       219 |
|                  jbird                   |      2235 |      2316 |      2339 |      2365 |      2388 |      2437 |      2484 |       426 |
|                    Δ                     |     -2192 |     -2214 |     -2232 |     -2251 |     -2269 |     -2351 |     -2371 |       207 |
|              Improvement %               |        50 |        49 |        49 |        49 |        49 |        49 |        49 |       207 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4428 |      4530 |      4571 |      4616 |      4657 |      4784 |      4862 |       219 |
|                  jbird                   |      2237 |      2318 |      2341 |      2367 |      2390 |      2437 |      2478 |       426 |
|                    Δ                     |     -2191 |     -2212 |     -2230 |     -2249 |     -2267 |     -2347 |     -2384 |       207 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |       207 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       226 |       221 |       219 |       217 |       215 |       209 |       206 |       219 |
|                  jbird                   |       447 |       432 |       428 |       423 |       419 |       410 |       403 |       426 |
|                    Δ                     |       221 |       211 |       209 |       206 |       204 |       201 |       197 |       207 |
|              Improvement %               |        98 |        95 |        95 |        95 |        95 |        96 |        96 |       207 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        19 |        19 |        19 |        19 |        19 |        19 |       219 |
|                  jbird                   |        18 |        19 |        19 |        19 |        19 |        19 |        19 |       426 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       426 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       426 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       219 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       426 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       207 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |       207 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6456 |      6456 |      6456 |      6456 |      6456 |      6456 |      6456 |       219 |
|                  jbird                   |      3396 |      3396 |      3396 |      3396 |      3396 |      3396 |      3396 |       426 |
|                    Δ                     |     -3060 |     -3060 |     -3060 |     -3060 |     -3060 |     -3060 |     -3060 |       207 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |       207 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       125 |       126 |       126 |       126 |       126 |       127 |       127 |       219 |
|                  jbird                   |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       426 |
|                    Δ                     |       -66 |       -67 |       -67 |       -67 |       -67 |       -68 |       -68 |       207 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        54 |        54 |       207 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       219 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       426 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       207 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |       207 |

<p>
</details>

### Encode (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4717 |      4841 |      4887 |      4977 |      5091 |      5399 |      5410 |       203 |
|                  jbird                   |      2894 |      2986 |      3023 |      3086 |      3172 |      3322 |      3556 |       328 |
|                    Δ                     |     -1823 |     -1855 |     -1864 |     -1891 |     -1919 |     -2077 |     -1854 |       125 |
|              Improvement %               |        39 |        38 |        38 |        38 |        38 |        38 |        34 |       125 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4716 |      4841 |      4887 |      4977 |      5091 |      5390 |      5420 |       203 |
|                  jbird                   |      2895 |      2986 |      3025 |      3086 |      3174 |      3297 |      3410 |       328 |
|                    Δ                     |     -1821 |     -1855 |     -1862 |     -1891 |     -1917 |     -2093 |     -2010 |       125 |
|              Improvement %               |        39 |        38 |        38 |        38 |        38 |        39 |        37 |       125 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       212 |       207 |       205 |       201 |       197 |       185 |       185 |       203 |
|                  jbird                   |       346 |       335 |       331 |       324 |       315 |       301 |       281 |       328 |
|                    Δ                     |       134 |       128 |       126 |       123 |       118 |       116 |        96 |       125 |
|              Improvement %               |        63 |        62 |        61 |        61 |        60 |        63 |        52 |       125 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       203 |
|                  jbird                   |        19 |        20 |        20 |        20 |        20 |        20 |        20 |       328 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       125 |
|              Improvement %               |         0 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |       125 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       203 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       328 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       125 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       125 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       203 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       328 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       125 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       125 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       203 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       328 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       125 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       125 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7094 |      7094 |      7094 |      7094 |      7094 |      7094 |      7094 |       203 |
|                  jbird                   |      4678 |      4694 |      4694 |      4694 |      4694 |      4694 |      4694 |       328 |
|                    Δ                     |     -2416 |     -2400 |     -2400 |     -2400 |     -2400 |     -2400 |     -2400 |       125 |
|              Improvement %               |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       125 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       108 |       108 |       108 |       108 |       108 |       108 |       109 |       203 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |       328 |
|                    Δ                     |       -41 |       -41 |       -41 |       -41 |       -41 |       -41 |       -42 |       125 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        39 |       125 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       203 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       328 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       125 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       125 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       143 |       154 |       160 |       164 |       167 |       181 |       217 |      6137 |
|                  jbird                   |        80 |        87 |        88 |        92 |        95 |       105 |       226 |     10746 |
|                    Δ                     |       -63 |       -67 |       -72 |       -72 |       -72 |       -76 |         9 |      4609 |
|              Improvement %               |        44 |        44 |        45 |        44 |        43 |        42 |        -4 |      4609 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       144 |       156 |       162 |       166 |       169 |       179 |       210 |      6137 |
|                  jbird                   |        82 |        89 |        90 |        94 |        97 |       105 |       154 |     10746 |
|                    Δ                     |       -62 |       -67 |       -72 |       -72 |       -72 |       -74 |       -56 |      4609 |
|              Improvement %               |        43 |        43 |        44 |        43 |        43 |        41 |        27 |      4609 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7015 |      6495 |      6239 |      6091 |      5975 |      5531 |      4603 |      6137 |
|                  jbird                   |     12429 |     11495 |     11351 |     10895 |     10559 |      9503 |      4426 |     10746 |
|                    Δ                     |      5414 |      5000 |      5112 |      4804 |      4584 |      3972 |      -177 |      4609 |
|              Improvement %               |        77 |        77 |        82 |        79 |        77 |        72 |        -4 |      4609 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      6137 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     10746 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4609 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6137 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10746 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4609 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6137 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10746 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4609 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6137 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10746 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4609 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4609 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       342 |       342 |       342 |       342 |       342 |       342 |       342 |      6137 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |     10746 |
|                    Δ                     |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      4609 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      4609 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3947 |      3949 |      3949 |      3949 |      3949 |      3965 |      4025 |      6137 |
|                  jbird                   |      1990 |      1991 |      1991 |      1991 |      1994 |      2006 |      2088 |     10746 |
|                    Δ                     |     -1957 |     -1958 |     -1958 |     -1958 |     -1955 |     -1959 |     -1937 |      4609 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        49 |        48 |      4609 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6137 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10746 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4609 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4609 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       196 |       211 |       214 |       217 |       224 |       238 |       257 |      4584 |
|                  jbird                   |        97 |       104 |       106 |       106 |       108 |       124 |       155 |      9170 |
|                    Δ                     |       -99 |      -107 |      -108 |      -111 |      -116 |      -114 |      -102 |      4586 |
|              Improvement %               |        51 |        51 |        50 |        51 |        52 |        48 |        40 |      4586 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       198 |       213 |       215 |       219 |       226 |       236 |       252 |      4584 |
|                  jbird                   |        98 |       106 |       107 |       108 |       110 |       121 |       149 |      9170 |
|                    Δ                     |      -100 |      -107 |      -108 |      -111 |      -116 |      -115 |      -103 |      4586 |
|              Improvement %               |        51 |        50 |        50 |        51 |        51 |        49 |        41 |      4586 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5100 |      4735 |      4683 |      4603 |      4467 |      4203 |      3890 |      4584 |
|                  jbird                   |     10331 |      9623 |      9471 |      9407 |      9239 |      8039 |      6445 |      9170 |
|                    Δ                     |      5231 |      4888 |      4788 |      4804 |      4772 |      3836 |      2555 |      4586 |
|              Improvement %               |       103 |       103 |       102 |       104 |       107 |        91 |        66 |      4586 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      4584 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9170 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4586 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4584 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9170 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4586 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4584 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9170 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4586 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4584 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9170 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4586 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4586 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       327 |       327 |       327 |       327 |       327 |       327 |       327 |      4584 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       213 |       213 |      9170 |
|                    Δ                     |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      4586 |
|              Improvement %               |        35 |        35 |        35 |        35 |        35 |        35 |        35 |      4586 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5364 |      5366 |      5366 |      5366 |      5366 |      5382 |      5404 |      4584 |
|                  jbird                   |      2397 |      2398 |      2398 |      2398 |      2398 |      2413 |      2463 |      9170 |
|                    Δ                     |     -2967 |     -2968 |     -2968 |     -2968 |     -2968 |     -2969 |     -2941 |      4586 |
|              Improvement %               |        55 |        55 |        55 |        55 |        55 |        55 |        54 |      4586 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4584 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9170 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4586 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4586 |

<p>
</details>

### Encode (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8041 |      8919 |      9007 |      9167 |      9335 |     10215 |     60916 |     81064 |
|                  jbird                   |      6625 |      7335 |      7459 |      7583 |      7667 |      8127 |     38834 |     93102 |
|                    Δ                     |     -1416 |     -1584 |     -1548 |     -1584 |     -1668 |     -2088 |    -22082 |     12038 |
|              Improvement %               |        18 |        18 |        17 |        17 |        18 |        20 |        36 |     12038 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9541 |     10543 |     10671 |     10839 |     11047 |     11959 |     41374 |     81064 |
|                  jbird                   |      8083 |      8999 |      9087 |      9215 |      9335 |      9919 |     33958 |     93102 |
|                    Δ                     |     -1458 |     -1544 |     -1584 |     -1624 |     -1712 |     -2040 |     -7416 |     12038 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        17 |        18 |     12038 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       124 |       112 |       111 |       109 |       107 |        98 |        16 |     81064 |
|                  jbird                   |       151 |       136 |       134 |       132 |       130 |       123 |        26 |     93102 |
|                    Δ                     |        27 |        24 |        23 |        23 |        23 |        25 |        10 |     12038 |
|              Improvement %               |        22 |        21 |        21 |        21 |        21 |        26 |        62 |     12038 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     81064 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     93102 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     12038 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |     12038 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81064 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     93102 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12038 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81064 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     93102 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12038 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        55 |        55 |        55 |        55 |        55 |        55 |        55 |     81064 |
|                  jbird                   |        57 |        57 |        57 |        57 |        57 |        57 |        57 |     93102 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12038 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     12038 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     81064 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     93102 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     12038 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |     12038 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       207 |       207 |       207 |       207 |       207 |       208 |       229 |     81064 |
|                  jbird                   |       172 |       172 |       173 |       173 |       173 |       174 |       206 |     93102 |
|                    Δ                     |       -35 |       -35 |       -34 |       -34 |       -34 |       -34 |       -23 |     12038 |
|              Improvement %               |        17 |        17 |        16 |        16 |        16 |        16 |        10 |     12038 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        55 |        55 |        55 |        55 |        55 |        55 |        55 |     81064 |
|                  jbird                   |        57 |        57 |        57 |        57 |        57 |        57 |        57 |     93102 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12038 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     12038 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7458 |      8127 |      8255 |      8295 |      8375 |      8879 |     56125 |     87975 |
|                  jbird                   |      7042 |      7667 |      7751 |      7795 |      7875 |      8167 |     32750 |     90874 |
|                    Δ                     |      -416 |      -460 |      -504 |      -500 |      -500 |      -712 |    -23375 |      2899 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         8 |        42 |      2899 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8916 |      9711 |      9839 |      9879 |      9999 |     10711 |     51458 |     87975 |
|                  jbird                   |      8583 |      9335 |      9423 |      9503 |      9543 |     10007 |     34459 |     90874 |
|                    Δ                     |      -333 |      -376 |      -416 |      -376 |      -456 |      -704 |    -16999 |      2899 |
|              Improvement %               |         4 |         4 |         4 |         4 |         5 |         7 |        33 |      2899 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       134 |       123 |       121 |       121 |       119 |       113 |        18 |     87975 |
|                  jbird                   |       142 |       130 |       129 |       128 |       127 |       122 |        31 |     90874 |
|                    Δ                     |         8 |         7 |         8 |         7 |         8 |         9 |        13 |      2899 |
|              Improvement %               |         6 |         6 |         7 |         6 |         7 |         8 |        72 |      2899 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     87975 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     90874 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2899 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      2899 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87975 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90874 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2899 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2899 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87975 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90874 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2899 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2899 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     87975 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     90874 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      2899 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      2899 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     87975 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     90874 |
|                    Δ                     |       176 |       176 |       176 |       176 |       176 |       176 |       176 |      2899 |
|              Improvement %               |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      2899 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       193 |       193 |       193 |       193 |       193 |       193 |       282 |     87975 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       222 |     90874 |
|                    Δ                     |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |       -60 |      2899 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        21 |      2899 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     87975 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     90874 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      2899 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      2899 |

<p>
</details>

### Encode (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11967 |     12222 |     12354 |     12444 |     12550 |     12978 |     12978 |        81 |
|                  jbird                   |      8770 |      8847 |      8905 |      8954 |      9028 |      9257 |      9320 |       112 |
|                    Δ                     |     -3197 |     -3375 |     -3449 |     -3490 |     -3522 |     -3721 |     -3658 |        31 |
|              Improvement %               |        27 |        28 |        28 |        28 |        28 |        29 |        28 |        31 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11965 |     12222 |     12337 |     12444 |     12542 |     12976 |     12976 |        81 |
|                  jbird                   |      8767 |      8847 |      8897 |      8954 |      9028 |      9224 |      9328 |       112 |
|                    Δ                     |     -3198 |     -3375 |     -3440 |     -3490 |     -3514 |     -3752 |     -3648 |        31 |
|              Improvement %               |        27 |        28 |        28 |        28 |        28 |        29 |        28 |        31 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        82 |        81 |        80 |        80 |        77 |        77 |        81 |
|                  jbird                   |       114 |       113 |       112 |       112 |       111 |       108 |       107 |       112 |
|                    Δ                     |        30 |        31 |        31 |        32 |        31 |        31 |        30 |        31 |
|              Improvement %               |        36 |        38 |        38 |        40 |        39 |        40 |        39 |        31 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |        81 |
|                  jbird                   |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       112 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |        31 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        31 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        81 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       112 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        31 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        31 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        81 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       112 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        31 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        31 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        92 |        92 |        92 |        92 |        92 |        92 |        92 |        81 |
|                  jbird                   |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       112 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |        31 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |        31 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |        81 |
|                  jbird                   |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       112 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |        31 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |        31 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       296 |       296 |       296 |       296 |       296 |       296 |       296 |        81 |
|                  jbird                   |       218 |       218 |       218 |       218 |       218 |       219 |       220 |       112 |
|                    Δ                     |       -78 |       -78 |       -78 |       -78 |       -78 |       -77 |       -76 |        31 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        26 |        31 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        92 |        92 |        92 |        92 |        92 |        92 |        92 |        81 |
|                  jbird                   |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       112 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |        31 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |        31 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2803 |      2892 |      2927 |      2957 |      3090 |      3158 |      3179 |       340 |
|                  jbird                   |      1638 |      1731 |      1754 |      1770 |      1790 |      1841 |      1901 |       570 |
|                    Δ                     |     -1165 |     -1161 |     -1173 |     -1187 |     -1300 |     -1317 |     -1278 |       230 |
|              Improvement %               |        42 |        40 |        40 |        40 |        42 |        42 |        40 |       230 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2805 |      2890 |      2931 |      2959 |      3092 |      3158 |      3180 |       340 |
|                  jbird                   |      1639 |      1732 |      1756 |      1773 |      1790 |      1842 |      1894 |       570 |
|                    Δ                     |     -1166 |     -1158 |     -1175 |     -1186 |     -1302 |     -1316 |     -1286 |       230 |
|              Improvement %               |        42 |        40 |        40 |        40 |        42 |        42 |        40 |       230 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       357 |       346 |       342 |       338 |       323 |       317 |       315 |       340 |
|                  jbird                   |       611 |       578 |       570 |       565 |       559 |       543 |       526 |       570 |
|                    Δ                     |       254 |       232 |       228 |       227 |       236 |       226 |       211 |       230 |
|              Improvement %               |        71 |        67 |        67 |        67 |        73 |        71 |        67 |       230 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       340 |
|                  jbird                   |        17 |        18 |        18 |        18 |        18 |        18 |        18 |       570 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       230 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       230 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       340 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       570 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       230 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       230 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       340 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       570 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       230 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       230 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       340 |
|                  jbird                   |      7943 |      7943 |      7943 |      7944 |      7944 |      7944 |      7944 |       570 |
|                    Δ                     |     -2450 |     -2450 |     -2450 |     -2449 |     -2449 |     -2449 |     -2449 |       230 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       230 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |       340 |
|                  jbird                   |      3568 |      3570 |      3570 |      3585 |      3585 |      3585 |      3585 |       570 |
|                    Δ                     |      -630 |      -628 |      -628 |      -613 |      -613 |      -613 |      -613 |       230 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       230 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        60 |        60 |        60 |       340 |
|                  jbird                   |        38 |        38 |        38 |        38 |        39 |        39 |        39 |       570 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       230 |
|              Improvement %               |        36 |        36 |        36 |        36 |        35 |        35 |        35 |       230 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       340 |
|                  jbird                   |      7943 |      7943 |      7943 |      7944 |      7944 |      7944 |      7944 |       570 |
|                    Δ                     |     -2450 |     -2450 |     -2450 |     -2449 |     -2449 |     -2449 |     -2449 |       230 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       230 |

<p>
</details>

### Encode (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       180 |       193 |       196 |       201 |       230 |       248 |       280 |      4890 |
|                  jbird                   |       115 |       124 |       125 |       127 |       130 |       146 |       179 |      7758 |
|                    Δ                     |       -65 |       -69 |       -71 |       -74 |      -100 |      -102 |      -101 |      2868 |
|              Improvement %               |        36 |        36 |        36 |        37 |        43 |        41 |        36 |      2868 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       182 |       194 |       198 |       203 |       231 |       249 |       273 |      4890 |
|                  jbird                   |       117 |       125 |       127 |       129 |       132 |       142 |       173 |      7758 |
|                    Δ                     |       -65 |       -69 |       -71 |       -74 |       -99 |      -107 |      -100 |      2868 |
|              Improvement %               |        36 |        36 |        36 |        36 |        43 |        43 |        37 |      2868 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5544 |      5195 |      5107 |      4983 |      4351 |      4027 |      3570 |      4890 |
|                  jbird                   |      8677 |      8095 |      7987 |      7863 |      7675 |      6863 |      5583 |      7758 |
|                    Δ                     |      3133 |      2900 |      2880 |      2880 |      3324 |      2836 |      2013 |      2868 |
|              Improvement %               |        57 |        56 |        56 |        58 |        76 |        70 |        56 |      2868 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      4890 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7758 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2868 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |      2868 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4890 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7758 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2868 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2868 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4890 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7758 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2868 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2868 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |      4890 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7758 |
|                    Δ                     |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2868 |
|              Improvement %               |      -275 |      -275 |      -275 |      -275 |      -275 |      -275 |      -275 |      2868 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       174 |       174 |       174 |       174 |       174 |       174 |       174 |      4890 |
|                  jbird                   |       717 |       717 |       717 |       717 |       717 |       717 |       717 |      7758 |
|                    Δ                     |       543 |       543 |       543 |       543 |       543 |       543 |       543 |      2868 |
|              Improvement %               |      -312 |      -312 |      -312 |      -312 |      -312 |      -312 |      -312 |      2868 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4117 |      4119 |      4119 |      4119 |      4119 |      4135 |      4149 |      4890 |
|                  jbird                   |      2640 |      2640 |      2640 |      2640 |      2640 |      2656 |      2811 |      7758 |
|                    Δ                     |     -1477 |     -1479 |     -1479 |     -1479 |     -1479 |     -1479 |     -1338 |      2868 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        32 |      2868 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |      4890 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7758 |
|                    Δ                     |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2868 |
|              Improvement %               |      -275 |      -275 |      -275 |      -275 |      -275 |      -275 |      -275 |      2868 |

<p>
</details>

