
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
|                foundation                |      3447 |      3561 |      3621 |      3684 |      3754 |      4174 |      4473 |       275 |
|                  jbird                   |      2127 |      2173 |      2202 |      2236 |      2275 |      2839 |      8204 |       447 |
|                    Δ                     |     -1320 |     -1388 |     -1419 |     -1448 |     -1479 |     -1335 |      3731 |       172 |
|              Improvement %               |        38 |        39 |        39 |        39 |        39 |        32 |       -83 |       172 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3449 |      3561 |      3619 |      3684 |      3754 |      4178 |      4475 |       275 |
|                  jbird                   |      2129 |      2175 |      2200 |      2236 |      2275 |      2804 |      3586 |       447 |
|                    Δ                     |     -1320 |     -1386 |     -1419 |     -1448 |     -1479 |     -1374 |      -889 |       172 |
|              Improvement %               |        38 |        39 |        39 |        39 |        39 |        33 |        20 |       172 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       290 |       281 |       276 |       271 |       266 |       240 |       224 |       275 |
|                  jbird                   |       470 |       460 |       455 |       447 |       440 |       352 |       122 |       447 |
|                    Δ                     |       180 |       179 |       179 |       176 |       174 |       112 |      -102 |       172 |
|              Improvement %               |        62 |        64 |        65 |        65 |        65 |        47 |       -46 |       172 |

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
|                foundation                |        98 |        98 |        98 |        98 |        98 |        98 |        98 |       275 |
|                  jbird                   |        57 |        57 |        57 |        57 |        57 |        57 |        58 |       447 |
|                    Δ                     |       -41 |       -41 |       -41 |       -41 |       -41 |       -41 |       -40 |       172 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        41 |       172 |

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
|                foundation                |       869 |       891 |       902 |       922 |       977 |      1014 |      1044 |      1089 |
|                  jbird                   |       551 |       559 |       563 |       570 |       591 |       716 |       736 |      1718 |
|                    Δ                     |      -318 |      -332 |      -339 |      -352 |      -386 |      -298 |      -308 |       629 |
|              Improvement %               |        37 |        37 |        38 |        38 |        40 |        29 |        30 |       629 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       871 |       893 |       903 |       921 |       978 |      1015 |      1046 |      1089 |
|                  jbird                   |       552 |       561 |       565 |       572 |       587 |       718 |       738 |      1718 |
|                    Δ                     |      -319 |      -332 |      -338 |      -349 |      -391 |      -297 |      -308 |       629 |
|              Improvement %               |        37 |        37 |        37 |        38 |        40 |        29 |        29 |       629 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1150 |      1122 |      1110 |      1085 |      1024 |       987 |       958 |      1089 |
|                  jbird                   |      1816 |      1789 |      1776 |      1755 |      1692 |      1396 |      1358 |      1718 |
|                    Δ                     |       666 |       667 |       666 |       670 |       668 |       409 |       400 |       629 |
|              Improvement %               |        58 |        59 |        60 |        62 |        65 |        41 |        42 |       629 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1089 |
|                  jbird                   |        15 |        16 |        16 |        16 |        16 |        16 |        16 |      1718 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       629 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       629 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1089 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1718 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       629 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       629 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1089 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1718 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       629 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       629 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1089 |
|                  jbird                   |      3201 |      3201 |      3201 |      3203 |      3203 |      3203 |      3203 |      1718 |
|                    Δ                     |     -3149 |     -3149 |     -3149 |     -3147 |     -3147 |     -3147 |     -3147 |       629 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       629 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1583 |      1089 |
|                  jbird                   |      1287 |      1287 |      1287 |      1533 |      1533 |      1533 |      1533 |      1718 |
|                    Δ                     |      -296 |      -296 |      -296 |       -50 |       -50 |       -50 |       -50 |       629 |
|              Improvement %               |        19 |        19 |        19 |         3 |         3 |         3 |         3 |       629 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1089 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1718 |
|                    Δ                     |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -10 |       629 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        40 |       629 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      6350 |      1089 |
|                  jbird                   |      3201 |      3201 |      3201 |      3203 |      3203 |      3203 |      3203 |      1718 |
|                    Δ                     |     -3149 |     -3149 |     -3149 |     -3147 |     -3147 |     -3147 |     -3147 |       629 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       629 |

<p>
</details>

### Encode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1755 |      1804 |      1837 |      1898 |      1991 |      2114 |      2187 |       535 |
|                  jbird                   |      1094 |      1129 |      1139 |      1149 |      1160 |      1203 |      7150 |       870 |
|                    Δ                     |      -661 |      -675 |      -698 |      -749 |      -831 |      -911 |      4963 |       335 |
|              Improvement %               |        38 |        37 |        38 |        39 |        42 |        43 |      -227 |       335 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1757 |      1806 |      1839 |      1900 |      1991 |      2116 |      2184 |       535 |
|                  jbird                   |      1096 |      1132 |      1140 |      1150 |      1160 |      1201 |      1331 |       870 |
|                    Δ                     |      -661 |      -674 |      -699 |      -750 |      -831 |      -915 |      -853 |       335 |
|              Improvement %               |        38 |        37 |        38 |        39 |        42 |        43 |        39 |       335 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       570 |       554 |       544 |       527 |       503 |       474 |       457 |       535 |
|                  jbird                   |       914 |       886 |       879 |       871 |       861 |       832 |       140 |       870 |
|                    Δ                     |       344 |       332 |       335 |       344 |       358 |       358 |      -317 |       335 |
|              Improvement %               |        60 |        60 |        62 |        65 |        71 |        76 |       -69 |       335 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        16 |        17 |        17 |        17 |        17 |        17 |        17 |       535 |
|                  jbird                   |        16 |        18 |        18 |        18 |        18 |        18 |        18 |       870 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       335 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       335 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       870 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       335 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       335 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       870 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       335 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       335 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       535 |
|                  jbird                   |      6371 |      6371 |      6371 |      6374 |      6374 |      6374 |      6374 |       870 |
|                    Δ                     |     -6316 |     -6316 |     -6316 |     -6313 |     -6313 |     -6313 |     -6313 |       335 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       335 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |      3166 |       535 |
|                  jbird                   |      2574 |      2574 |      2574 |      3098 |      3098 |      3098 |      3098 |       870 |
|                    Δ                     |      -592 |      -592 |      -592 |       -68 |       -68 |       -68 |       -68 |       335 |
|              Improvement %               |        19 |        19 |        19 |         2 |         2 |         2 |         2 |       335 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        49 |        49 |        49 |        49 |        49 |        49 |        49 |       535 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        29 |        29 |       870 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -20 |       -20 |       335 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        41 |        41 |       335 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |     12687 |       535 |
|                  jbird                   |      6371 |      6371 |      6371 |      6374 |      6374 |      6374 |      6374 |       870 |
|                    Δ                     |     -6316 |     -6316 |     -6316 |     -6313 |     -6313 |     -6313 |     -6313 |       335 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       335 |

<p>
</details>

### Encode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        19 |        19 |        20 |        20 |        55 |
|                  jbird                   |        11 |        11 |        11 |        11 |        12 |        12 |        12 |        88 |
|                    Δ                     |        -6 |        -7 |        -7 |        -8 |        -7 |        -8 |        -8 |        33 |
|              Improvement %               |        35 |        39 |        39 |        42 |        37 |        40 |        40 |        33 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        19 |        19 |        20 |        20 |        55 |
|                  jbird                   |        11 |        11 |        11 |        11 |        12 |        12 |        12 |        88 |
|                    Δ                     |        -6 |        -7 |        -7 |        -8 |        -7 |        -8 |        -8 |        33 |
|              Improvement %               |        35 |        39 |        39 |        42 |        37 |        40 |        40 |        33 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        57 |        56 |        55 |        53 |        52 |        50 |        50 |        55 |
|                  jbird                   |        90 |        89 |        88 |        87 |        87 |        84 |        84 |        88 |
|                    Δ                     |        33 |        33 |        33 |        34 |        35 |        34 |        34 |        33 |
|              Improvement %               |        58 |        59 |        60 |        64 |        67 |        68 |        68 |        33 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        45 |        55 |
|                  jbird                   |        45 |        50 |        50 |        50 |        50 |        50 |        50 |        88 |
|                    Δ                     |         0 |         5 |         5 |         5 |         5 |         5 |         5 |        33 |
|              Improvement %               |         0 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |        33 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        88 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        33 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        33 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        55 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        88 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        33 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        33 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        55 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        88 |
|                    Δ                     |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |        33 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |        33 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        31 |        31 |        31 |        31 |        31 |        31 |        55 |
|                  jbird                   |        30 |        30 |        30 |        32 |        32 |        32 |        32 |        88 |
|                    Δ                     |        -1 |        -1 |        -1 |         1 |         1 |         1 |         1 |        33 |
|              Improvement %               |         3 |         3 |         3 |        -3 |        -3 |        -3 |        -3 |        33 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       486 |       487 |       487 |       487 |       487 |       488 |       488 |        55 |
|                  jbird                   |       283 |       283 |       284 |       284 |       284 |       286 |       286 |        88 |
|                    Δ                     |      -203 |      -204 |      -203 |      -203 |      -203 |      -202 |      -202 |        33 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        41 |        41 |        33 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       127 |       127 |       127 |       127 |       127 |       127 |       127 |        55 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |        88 |
|                    Δ                     |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |       -64 |        33 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |        33 |

<p>
</details>

### Encode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       217 |       222 |       225 |       229 |       232 |       251 |       265 |      4352 |
|                  jbird                   |       139 |       142 |       143 |       145 |       148 |       164 |       183 |      6781 |
|                    Δ                     |       -78 |       -80 |       -82 |       -84 |       -84 |       -87 |       -82 |      2429 |
|              Improvement %               |        36 |        36 |        36 |        37 |        36 |        35 |        31 |      2429 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       219 |       223 |       227 |       231 |       234 |       248 |       264 |      4352 |
|                  jbird                   |       140 |       143 |       144 |       147 |       150 |       160 |       175 |      6781 |
|                    Δ                     |       -79 |       -80 |       -83 |       -84 |       -84 |       -88 |       -89 |      2429 |
|              Improvement %               |        36 |        36 |        37 |        36 |        36 |        35 |        34 |      2429 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4607 |      4515 |      4451 |      4371 |      4307 |      3987 |      3775 |      4352 |
|                  jbird                   |      7214 |      7067 |      7011 |      6895 |      6747 |      6111 |      5473 |      6781 |
|                    Δ                     |      2607 |      2552 |      2560 |      2524 |      2440 |      2124 |      1698 |      2429 |
|              Improvement %               |        57 |        57 |        58 |        58 |        57 |        53 |        45 |      2429 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      4352 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      6781 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2429 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2429 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4352 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6781 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2429 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2429 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4352 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6781 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2429 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2429 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4352 |
|                  jbird                   |       820 |       820 |       820 |       820 |       820 |       820 |       820 |      6781 |
|                    Δ                     |      -768 |      -768 |      -768 |      -768 |      -768 |      -768 |      -768 |      2429 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2429 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       394 |       394 |       394 |       394 |       394 |       394 |       394 |      4352 |
|                  jbird                   |       386 |       386 |       386 |       386 |       386 |       386 |       386 |      6781 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      2429 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      2429 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6041 |      6042 |      6042 |      6042 |      6042 |      6070 |      6094 |      4352 |
|                  jbird                   |      3573 |      3574 |      3576 |      3576 |      3576 |      3604 |      3669 |      6781 |
|                    Δ                     |     -2468 |     -2468 |     -2466 |     -2466 |     -2466 |     -2466 |     -2425 |      2429 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        40 |      2429 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      1588 |      4352 |
|                  jbird                   |       820 |       820 |       820 |       820 |       820 |       820 |       820 |      6781 |
|                    Δ                     |      -768 |      -768 |      -768 |      -768 |      -768 |      -768 |      -768 |      2429 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2429 |

<p>
</details>

### Encode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       106 |       112 |       115 |       122 |       165 |       206 |      8551 |
|                  jbird                   |        95 |       103 |       107 |       109 |       112 |       124 |       146 |      9114 |
|                    Δ                     |        -5 |        -3 |        -5 |        -6 |       -10 |       -41 |       -60 |       563 |
|              Improvement %               |         5 |         3 |         4 |         5 |         8 |        25 |        29 |       563 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       102 |       107 |       113 |       117 |       124 |       164 |       208 |      8551 |
|                  jbird                   |        97 |       105 |       109 |       111 |       113 |       123 |       139 |      9114 |
|                    Δ                     |        -5 |        -2 |        -4 |        -6 |       -11 |       -41 |       -69 |       563 |
|              Improvement %               |         5 |         2 |         4 |         5 |         9 |        25 |        33 |       563 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9954 |      9479 |      8967 |      8679 |      8207 |      6055 |      4864 |      8551 |
|                  jbird                   |     10480 |      9727 |      9359 |      9167 |      8959 |      8083 |      6834 |      9114 |
|                    Δ                     |       526 |       248 |       392 |       488 |       752 |      2028 |      1970 |       563 |
|              Improvement %               |         5 |         3 |         4 |         6 |         9 |        33 |        41 |       563 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      8551 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      9114 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       563 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       563 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8551 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9114 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8551 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9114 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       563 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8551 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9114 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       563 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |       563 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       173 |       173 |       173 |       173 |       173 |       173 |       173 |      8551 |
|                  jbird                   |       387 |       387 |       387 |       387 |       387 |       387 |       387 |      9114 |
|                    Δ                     |       214 |       214 |       214 |       214 |       214 |       214 |       214 |       563 |
|              Improvement %               |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |      -124 |       563 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3395 |      3396 |      3396 |      3396 |      3396 |      3412 |      3428 |      8551 |
|                  jbird                   |      2630 |      2632 |      2632 |      2632 |      2632 |      2646 |      2750 |      9114 |
|                    Δ                     |      -765 |      -764 |      -764 |      -764 |      -764 |      -766 |      -678 |       563 |
|              Improvement %               |        23 |        22 |        22 |        22 |        22 |        22 |        20 |       563 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8551 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9114 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       563 |
|              Improvement %               |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |       563 |

<p>
</details>

### Encode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13636 |     13828 |     13935 |     14049 |     14221 |     14660 |     14660 |        72 |
|                  jbird                   |      7891 |      8049 |      8122 |      8241 |      8303 |      8368 |      8445 |       123 |
|                    Δ                     |     -5745 |     -5779 |     -5813 |     -5808 |     -5918 |     -6292 |     -6215 |        51 |
|              Improvement %               |        42 |        42 |        42 |        41 |        42 |        43 |        42 |        51 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13629 |     13828 |     13926 |     14041 |     14230 |     14650 |     14650 |        72 |
|                  jbird                   |      7896 |      8045 |      8122 |      8237 |      8294 |      8372 |      8445 |       123 |
|                    Δ                     |     -5733 |     -5783 |     -5804 |     -5804 |     -5936 |     -6278 |     -6205 |        51 |
|              Improvement %               |        42 |        42 |        42 |        41 |        42 |        43 |        42 |        51 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        72 |        72 |        71 |        70 |        68 |        68 |        72 |
|                  jbird                   |       127 |       124 |       123 |       121 |       121 |       120 |       118 |       123 |
|                    Δ                     |        54 |        52 |        51 |        50 |        51 |        52 |        50 |        51 |
|              Improvement %               |        74 |        72 |        71 |        70 |        73 |        76 |        74 |        51 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        72 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       123 |
|                    Δ                     |         4 |         6 |         6 |         6 |         6 |         6 |         6 |        51 |
|              Improvement %               |       -12 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |        51 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        72 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       123 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        51 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        51 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        72 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       123 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        51 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        51 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       158 |       158 |       158 |       158 |       158 |       158 |        72 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       123 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |        51 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |        51 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        22 |        22 |        22 |        22 |        22 |        22 |        22 |        72 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       123 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        51 |
|              Improvement %               |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        51 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       420 |       420 |       420 |       420 |       420 |       421 |       421 |        72 |
|                  jbird                   |       229 |       229 |       229 |       229 |       229 |       229 |       230 |       123 |
|                    Δ                     |      -191 |      -191 |      -191 |      -191 |      -191 |      -192 |      -191 |        51 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        46 |        45 |        51 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       158 |       158 |       158 |       158 |       158 |       158 |        72 |
|                  jbird                   |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       123 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |       -98 |        51 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |        51 |

<p>
</details>

### Encode (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4468 |      4579 |      4714 |      4956 |      5194 |      5460 |      5517 |       209 |
|                  jbird                   |      2315 |      2343 |      2357 |      2384 |      2417 |      2447 |      2539 |       422 |
|                    Δ                     |     -2153 |     -2236 |     -2357 |     -2572 |     -2777 |     -3013 |     -2978 |       213 |
|              Improvement %               |        48 |        49 |        50 |        52 |        53 |        55 |        54 |       213 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4471 |      4583 |      4710 |      4956 |      5186 |      5460 |      5519 |       209 |
|                  jbird                   |      2317 |      2345 |      2357 |      2382 |      2419 |      2449 |      2536 |       422 |
|                    Δ                     |     -2154 |     -2238 |     -2353 |     -2574 |     -2767 |     -3011 |     -2983 |       213 |
|              Improvement %               |        48 |        49 |        50 |        52 |        53 |        55 |        54 |       213 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       224 |       218 |       212 |       202 |       193 |       183 |       181 |       209 |
|                  jbird                   |       432 |       427 |       424 |       420 |       414 |       409 |       394 |       422 |
|                    Δ                     |       208 |       209 |       212 |       218 |       221 |       226 |       213 |       213 |
|              Improvement %               |        93 |        96 |       100 |       108 |       115 |       123 |       118 |       213 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       209 |
|                  jbird                   |        18 |        19 |        19 |        19 |        19 |        19 |        19 |       422 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       213 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       213 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       422 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       422 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       209 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       422 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       213 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |       213 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6456 |      6456 |      6456 |      6456 |      6456 |      6456 |      6456 |       209 |
|                  jbird                   |      3396 |      3396 |      3396 |      3396 |      3396 |      3396 |      3396 |       422 |
|                    Δ                     |     -3060 |     -3060 |     -3060 |     -3060 |     -3060 |     -3060 |     -3060 |       213 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |       213 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       126 |       126 |       126 |       126 |       126 |       127 |       127 |       209 |
|                  jbird                   |        59 |        59 |        59 |        59 |        59 |        60 |        60 |       422 |
|                    Δ                     |       -67 |       -67 |       -67 |       -67 |       -67 |       -67 |       -67 |       213 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       213 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       209 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       422 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       213 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |       213 |

<p>
</details>

### Encode (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4905 |      4956 |      4989 |      5026 |      5079 |      5124 |      5534 |       200 |
|                  jbird                   |      2968 |      3015 |      3049 |      3097 |      3117 |      3150 |      3200 |       327 |
|                    Δ                     |     -1937 |     -1941 |     -1940 |     -1929 |     -1962 |     -1974 |     -2334 |       127 |
|              Improvement %               |        39 |        39 |        39 |        38 |        39 |        39 |        42 |       127 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4907 |      4952 |      4989 |      5026 |      5075 |      5132 |      5537 |       200 |
|                  jbird                   |      2970 |      3017 |      3043 |      3097 |      3115 |      3146 |      3192 |       327 |
|                    Δ                     |     -1937 |     -1935 |     -1946 |     -1929 |     -1960 |     -1986 |     -2345 |       127 |
|              Improvement %               |        39 |        39 |        39 |        38 |        39 |        39 |        42 |       127 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       204 |       202 |       201 |       199 |       197 |       193 |       181 |       200 |
|                  jbird                   |       337 |       332 |       328 |       323 |       321 |       318 |       313 |       327 |
|                    Δ                     |       133 |       130 |       127 |       124 |       124 |       125 |       132 |       127 |
|              Improvement %               |        65 |        64 |        63 |        62 |        63 |        65 |        73 |       127 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       200 |
|                  jbird                   |        19 |        20 |        20 |        20 |        20 |        20 |        20 |       327 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       127 |
|              Improvement %               |         0 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |       127 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       200 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       327 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       200 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       327 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       200 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       327 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       127 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       127 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7094 |      7094 |      7094 |      7094 |      7094 |      7094 |      7094 |       200 |
|                  jbird                   |      4694 |      4694 |      4694 |      4694 |      4694 |      4694 |      4694 |       327 |
|                    Δ                     |     -2400 |     -2400 |     -2400 |     -2400 |     -2400 |     -2400 |     -2400 |       127 |
|              Improvement %               |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       127 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       109 |       109 |       109 |       109 |       109 |       109 |       109 |       200 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        68 |       327 |
|                    Δ                     |       -42 |       -42 |       -42 |       -42 |       -42 |       -42 |       -41 |       127 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        38 |       127 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       200 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       327 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       127 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       127 |

<p>
</details>

### Encode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       158 |       163 |       164 |       167 |       185 |       208 |      6049 |
|                  jbird                   |        89 |        91 |        94 |        95 |        97 |       106 |       129 |     10306 |
|                    Δ                     |       -63 |       -67 |       -69 |       -69 |       -70 |       -79 |       -79 |      4257 |
|              Improvement %               |        41 |        42 |        42 |        42 |        42 |        43 |        38 |      4257 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       159 |       164 |       166 |       168 |       185 |       203 |      6049 |
|                  jbird                   |        90 |        92 |        96 |        97 |        99 |       107 |       131 |     10306 |
|                    Δ                     |       -64 |       -67 |       -68 |       -69 |       -69 |       -78 |       -72 |      4257 |
|              Improvement %               |        42 |        42 |        41 |        42 |        41 |        42 |        35 |      4257 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6568 |      6339 |      6155 |      6091 |      6003 |      5411 |      4796 |      6049 |
|                  jbird                   |     11268 |     11031 |     10623 |     10495 |     10279 |      9407 |      7742 |     10306 |
|                    Δ                     |      4700 |      4692 |      4468 |      4404 |      4276 |      3996 |      2946 |      4257 |
|              Improvement %               |        72 |        74 |        73 |        72 |        71 |        74 |        61 |      4257 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      6049 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     10306 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      4257 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      4257 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6049 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10306 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4257 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6049 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10306 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4257 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6049 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10306 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4257 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4257 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       342 |       342 |       342 |       342 |       342 |       342 |       342 |      6049 |
|                  jbird                   |       403 |       403 |       403 |       403 |       403 |       403 |       403 |     10306 |
|                    Δ                     |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      4257 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      4257 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3947 |      3949 |      3949 |      3949 |      3949 |      3965 |      3983 |      6049 |
|                  jbird                   |      1990 |      1991 |      1991 |      1991 |      1991 |      2006 |      2088 |     10306 |
|                    Δ                     |     -1957 |     -1958 |     -1958 |     -1958 |     -1958 |     -1959 |     -1895 |      4257 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        49 |        48 |      4257 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      1409 |      6049 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        16 |        16 |     10306 |
|                    Δ                     |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |     -1393 |      4257 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4257 |

<p>
</details>

### Encode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       206 |       210 |       213 |       216 |       220 |       237 |       248 |      4597 |
|                  jbird                   |       102 |       106 |       109 |       116 |       123 |       133 |       176 |      8674 |
|                    Δ                     |      -104 |      -104 |      -104 |      -100 |       -97 |      -104 |       -72 |      4077 |
|              Improvement %               |        50 |        50 |        49 |        46 |        44 |        44 |        29 |      4077 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       208 |       212 |       214 |       218 |       222 |       232 |       245 |      4597 |
|                  jbird                   |       104 |       108 |       110 |       118 |       125 |       134 |       166 |      8674 |
|                    Δ                     |      -104 |      -104 |      -104 |      -100 |       -97 |       -98 |       -79 |      4077 |
|              Improvement %               |        50 |        49 |        49 |        46 |        44 |        42 |        32 |      4077 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4856 |      4759 |      4707 |      4623 |      4539 |      4223 |      4036 |      4597 |
|                  jbird                   |      9800 |      9399 |      9207 |      8599 |      8139 |      7531 |      5679 |      8674 |
|                    Δ                     |      4944 |      4640 |      4500 |      3976 |      3600 |      3308 |      1643 |      4077 |
|              Improvement %               |       102 |        97 |        96 |        86 |        79 |        78 |        41 |      4077 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      4597 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      8674 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      4077 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      4077 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4597 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4077 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4077 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4597 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4077 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4077 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4597 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8674 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4077 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4077 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       327 |       327 |       327 |       327 |       327 |       327 |       327 |      4597 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       213 |       213 |      8674 |
|                    Δ                     |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      -114 |      4077 |
|              Improvement %               |        35 |        35 |        35 |        35 |        35 |        35 |        35 |      4077 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5364 |      5366 |      5366 |      5366 |      5366 |      5382 |      5390 |      4597 |
|                  jbird                   |      2397 |      2398 |      2398 |      2398 |      2398 |      2413 |      2474 |      8674 |
|                    Δ                     |     -2967 |     -2968 |     -2968 |     -2968 |     -2968 |     -2969 |     -2916 |      4077 |
|              Improvement %               |        55 |        55 |        55 |        55 |        55 |        55 |        54 |      4077 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      2150 |      4597 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8674 |
|                    Δ                     |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |     -2135 |      4077 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      4077 |

<p>
</details>

### Encode (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8625 |      9007 |      9167 |      9671 |      9879 |     10423 |     39667 |     78463 |
|                  jbird                   |      7125 |      7375 |      7419 |      7543 |      7711 |      8215 |     34042 |     91703 |
|                    Δ                     |     -1500 |     -1632 |     -1748 |     -2128 |     -2168 |     -2208 |     -5625 |     13240 |
|              Improvement %               |        17 |        18 |        19 |        22 |        22 |        21 |        14 |     13240 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10291 |     10711 |     10879 |     11375 |     11591 |     12335 |     33834 |     78463 |
|                  jbird                   |      8708 |      9047 |      9127 |      9255 |      9423 |     10255 |     33917 |     91703 |
|                    Δ                     |     -1583 |     -1664 |     -1752 |     -2120 |     -2168 |     -2080 |        83 |     13240 |
|              Improvement %               |        15 |        16 |        16 |        19 |        19 |        17 |         0 |     13240 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       116 |       111 |       109 |       103 |       101 |        96 |        25 |     78463 |
|                  jbird                   |       140 |       136 |       135 |       133 |       130 |       122 |        29 |     91703 |
|                    Δ                     |        24 |        25 |        26 |        30 |        29 |        26 |         4 |     13240 |
|              Improvement %               |        21 |        23 |        24 |        29 |        29 |        27 |        16 |     13240 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     78463 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     91703 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     13240 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |     13240 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78463 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     91703 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13240 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13240 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78463 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     91703 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13240 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13240 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        55 |        55 |        55 |        55 |        55 |        55 |        55 |     78463 |
|                  jbird                   |        57 |        57 |        57 |        57 |        57 |        57 |        57 |     91703 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     13240 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     13240 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     78463 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     91703 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     13240 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |     13240 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       208 |       208 |       208 |       208 |       208 |       209 |       229 |     78463 |
|                  jbird                   |       172 |       172 |       172 |       172 |       172 |       173 |       193 |     91703 |
|                    Δ                     |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |       -36 |     13240 |
|              Improvement %               |        17 |        17 |        17 |        17 |        17 |        17 |        16 |     13240 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        55 |        55 |        55 |        55 |        55 |        55 |        55 |     78463 |
|                  jbird                   |        57 |        57 |        57 |        57 |        57 |        57 |        57 |     91703 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     13240 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     13240 |

<p>
</details>

### Encode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8041 |      8295 |      8375 |      8423 |      8671 |      9047 |     34625 |     86077 |
|                  jbird                   |      7500 |      7751 |      7835 |      7919 |      8127 |      8375 |     31542 |     88416 |
|                    Δ                     |      -541 |      -544 |      -540 |      -504 |      -544 |      -672 |     -3083 |      2339 |
|              Improvement %               |         7 |         7 |         6 |         6 |         6 |         7 |         9 |      2339 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9625 |      9919 |      9999 |     10087 |     10295 |     10839 |     27208 |     86077 |
|                  jbird                   |      9126 |      9463 |      9543 |      9671 |      9879 |     10215 |     28666 |     88416 |
|                    Δ                     |      -499 |      -456 |      -456 |      -416 |      -416 |      -624 |      1458 |      2339 |
|              Improvement %               |         5 |         5 |         5 |         4 |         4 |         6 |        -5 |      2339 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       124 |       121 |       119 |       119 |       115 |       111 |        29 |     86077 |
|                  jbird                   |       133 |       129 |       128 |       126 |       123 |       119 |        32 |     88416 |
|                    Δ                     |         9 |         8 |         9 |         7 |         8 |         8 |         3 |      2339 |
|              Improvement %               |         7 |         7 |         8 |         6 |         7 |         7 |        10 |      2339 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     86077 |
|                  jbird                   |        14 |        15 |        15 |        15 |        15 |        15 |        15 |     88416 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2339 |
|              Improvement %               |         0 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |      2339 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     86077 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88416 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2339 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2339 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     86077 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88416 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2339 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2339 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     86077 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     88416 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      2339 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      2339 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     86077 |
|                  jbird                   |       235 |       235 |       235 |       235 |       235 |       235 |       235 |     88416 |
|                    Δ                     |       176 |       176 |       176 |       176 |       176 |       176 |       176 |      2339 |
|              Improvement %               |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      -298 |      2339 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       193 |       193 |       193 |       193 |       193 |       193 |       214 |     86077 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       230 |     88416 |
|                    Δ                     |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |        16 |      2339 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        -7 |      2339 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     86077 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     88416 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      2339 |
|              Improvement %               |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      -200 |      2339 |

<p>
</details>

### Encode (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11844 |     12026 |     12206 |     12493 |     12861 |     13041 |     13041 |        82 |
|                  jbird                   |      8704 |      8897 |      8954 |      9150 |      9363 |      9486 |      9507 |       111 |
|                    Δ                     |     -3140 |     -3129 |     -3252 |     -3343 |     -3498 |     -3555 |     -3534 |        29 |
|              Improvement %               |        27 |        26 |        27 |        27 |        27 |        27 |        27 |        29 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11829 |     12018 |     12206 |     12485 |     12861 |     13028 |     13028 |        82 |
|                  jbird                   |      8702 |      8897 |      8954 |      9150 |      9355 |      9478 |      9504 |       111 |
|                    Δ                     |     -3127 |     -3121 |     -3252 |     -3335 |     -3506 |     -3550 |     -3524 |        29 |
|              Improvement %               |        26 |        26 |        27 |        27 |        27 |        27 |        27 |        29 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        83 |        82 |        80 |        78 |        77 |        77 |        82 |
|                  jbird                   |       115 |       112 |       112 |       109 |       107 |       105 |       105 |       111 |
|                    Δ                     |        31 |        29 |        30 |        29 |        29 |        28 |        28 |        29 |
|              Improvement %               |        37 |        35 |        37 |        36 |        37 |        36 |        36 |        29 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |        82 |
|                  jbird                   |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       111 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |        29 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        29 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       111 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       111 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        92 |        92 |        92 |        92 |        92 |        92 |        92 |        82 |
|                  jbird                   |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       111 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |        29 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |        29 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |        82 |
|                  jbird                   |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       111 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |        29 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |        29 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       295 |       295 |       295 |       295 |       295 |       296 |       296 |        82 |
|                  jbird                   |       218 |       218 |       218 |       218 |       218 |       219 |       220 |       111 |
|                    Δ                     |       -77 |       -77 |       -77 |       -77 |       -77 |       -77 |       -76 |        29 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        26 |        29 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        92 |        92 |        92 |        92 |        92 |        92 |        92 |        82 |
|                  jbird                   |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       111 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |        29 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |        29 |

<p>
</details>

### Encode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2548 |      2617 |      2636 |      2664 |      2683 |      2740 |      2828 |       379 |
|                  jbird                   |      1678 |      1734 |      1749 |      1769 |      1797 |      1878 |      1957 |       568 |
|                    Δ                     |      -870 |      -883 |      -887 |      -895 |      -886 |      -862 |      -871 |       189 |
|              Improvement %               |        34 |        34 |        34 |        34 |        33 |        31 |        31 |       189 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2550 |      2617 |      2636 |      2662 |      2685 |      2736 |      2835 |       379 |
|                  jbird                   |      1680 |      1735 |      1751 |      1770 |      1796 |      1873 |      1964 |       568 |
|                    Δ                     |      -870 |      -882 |      -885 |      -892 |      -889 |      -863 |      -871 |       189 |
|              Improvement %               |        34 |        34 |        34 |        34 |        33 |        32 |        31 |       189 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       392 |       382 |       380 |       375 |       373 |       365 |       354 |       379 |
|                  jbird                   |       596 |       577 |       572 |       565 |       557 |       533 |       511 |       568 |
|                    Δ                     |       204 |       195 |       192 |       190 |       184 |       168 |       157 |       189 |
|              Improvement %               |        52 |        51 |        51 |        51 |        49 |        46 |        44 |       189 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       379 |
|                  jbird                   |        17 |        18 |        18 |        18 |        18 |        18 |        18 |       568 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       189 |
|              Improvement %               |         0 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       189 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       568 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       568 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       379 |
|                  jbird                   |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       568 |
|                    Δ                     |     -2450 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |       189 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       189 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |      4198 |       379 |
|                  jbird                   |      3568 |      3585 |      3585 |      3585 |      3585 |      3585 |      3585 |       568 |
|                    Δ                     |      -630 |      -613 |      -613 |      -613 |      -613 |      -613 |      -613 |       189 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       189 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       379 |
|                  jbird                   |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       568 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       189 |
|              Improvement %               |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       189 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |     10393 |       379 |
|                  jbird                   |      7943 |      7944 |      7944 |      7944 |      7944 |      7944 |      7944 |       568 |
|                    Δ                     |     -2450 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |     -2449 |       189 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       189 |

<p>
</details>

### Encode (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       186 |       190 |       194 |       195 |       200 |       218 |       253 |      5060 |
|                  jbird                   |       118 |       121 |       122 |       123 |       125 |       140 |       186 |      7981 |
|                    Δ                     |       -68 |       -69 |       -72 |       -72 |       -75 |       -78 |       -67 |      2921 |
|              Improvement %               |        37 |        36 |        37 |        37 |        38 |        36 |        26 |      2921 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       188 |       191 |       196 |       197 |       204 |       216 |       236 |      5060 |
|                  jbird                   |       120 |       122 |       123 |       124 |       126 |       136 |       190 |      7981 |
|                    Δ                     |       -68 |       -69 |       -73 |       -73 |       -78 |       -80 |       -46 |      2921 |
|              Improvement %               |        36 |        36 |        37 |        37 |        38 |        37 |        19 |      2921 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5373 |      5279 |      5151 |      5127 |      5007 |      4579 |      3950 |      5060 |
|                  jbird                   |      8478 |      8303 |      8231 |      8163 |      8031 |      7171 |      5370 |      7981 |
|                    Δ                     |      3105 |      3024 |      3080 |      3036 |      3024 |      2592 |      1420 |      2921 |
|              Improvement %               |        58 |        57 |        60 |        59 |        60 |        57 |        36 |      2921 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        15 |        15 |        15 |        15 |        15 |        15 |      5060 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7981 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2921 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |      2921 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5060 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7981 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2921 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2921 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5060 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7981 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2921 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2921 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |      5060 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7981 |
|                    Δ                     |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2921 |
|              Improvement %               |      -275 |      -275 |      -275 |      -275 |      -275 |      -275 |      -275 |      2921 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       174 |       174 |       174 |       174 |       174 |       174 |       174 |      5060 |
|                  jbird                   |       717 |       717 |       717 |       717 |       717 |       717 |       717 |      7981 |
|                    Δ                     |       543 |       543 |       543 |       543 |       543 |       543 |       543 |      2921 |
|              Improvement %               |      -312 |      -312 |      -312 |      -312 |      -312 |      -312 |      -312 |      2921 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4117 |      4119 |      4119 |      4119 |      4119 |      4135 |      4146 |      5060 |
|                  jbird                   |      2640 |      2640 |      2640 |      2640 |      2640 |      2656 |      2810 |      7981 |
|                    Δ                     |     -1477 |     -1479 |     -1479 |     -1479 |     -1479 |     -1479 |     -1336 |      2921 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        32 |      2921 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |      5060 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7981 |
|                    Δ                     |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2921 |
|              Improvement %               |      -275 |      -275 |      -275 |      -275 |      -275 |      -275 |      -275 |      2921 |

<p>
</details>

