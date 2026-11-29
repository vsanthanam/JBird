
## Comparing results between 'swiftyjson' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.2.0: Wed Oct 28 21:51:24 PDT 2026; root:xnu-13432.41.4~62/RELEASE_ARM64_T6050
```
## JBirdBenchmark

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8254 |      8421 |      8487 |      8577 |      8765 |      9839 |     10839 |       117 |
|                  jbird                   |       872 |       902 |       913 |       933 |       953 |      1176 |      7407 |      1070 |
|                    Δ                     |     -7382 |     -7519 |     -7574 |     -7644 |     -7812 |     -8663 |     -3432 |       953 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        32 |       953 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8260 |      8413 |      8479 |      8577 |      8757 |      9839 |     10850 |       117 |
|                  jbird                   |       874 |       904 |       915 |       933 |       954 |      1172 |      1387 |      1070 |
|                    Δ                     |     -7386 |     -7509 |     -7564 |     -7644 |     -7803 |     -8667 |     -9463 |       953 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        87 |       953 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       121 |       119 |       118 |       117 |       114 |       102 |        92 |       117 |
|                  jbird                   |      1147 |      1109 |      1095 |      1072 |      1049 |       851 |       135 |      1070 |
|                    Δ                     |      1026 |       990 |       977 |       955 |       935 |       749 |        43 |       953 |
|              Improvement %               |       848 |       832 |       828 |       816 |       820 |       734 |        47 |       953 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        84 |       135 |       187 |       218 |       234 |       237 |       117 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1070 |
|                    Δ                     |        -2 |       -51 |      -102 |      -154 |      -185 |      -201 |      -204 |       953 |
|              Improvement %               |         6 |        61 |        76 |        82 |        85 |        86 |        86 |       953 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       117 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1070 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       953 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       953 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       117 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1070 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       953 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       953 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       117 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1070 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       953 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       953 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       117 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1070 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       953 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       953 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       247 |       247 |       247 |       247 |       247 |       253 |       261 |       117 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1070 |
|                    Δ                     |      -221 |      -221 |      -221 |      -221 |      -221 |      -227 |      -235 |       953 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |       953 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       117 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1070 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       953 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       953 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8212 |      8323 |      8421 |      8536 |      8618 |      9208 |      9427 |       119 |
|                  jbird                   |       966 |       997 |      1011 |      1031 |      1052 |      1099 |      1224 |       980 |
|                    Δ                     |     -7246 |     -7326 |     -7410 |     -7505 |     -7566 |     -8109 |     -8203 |       861 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |       861 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8206 |      8323 |      8413 |      8536 |      8610 |      9216 |      9430 |       119 |
|                  jbird                   |       967 |       999 |      1013 |      1032 |      1052 |      1098 |      1227 |       980 |
|                    Δ                     |     -7239 |     -7324 |     -7400 |     -7504 |     -7558 |     -8118 |     -8203 |       861 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |       861 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       122 |       120 |       119 |       117 |       116 |       109 |       106 |       119 |
|                  jbird                   |      1036 |      1003 |       989 |       970 |       951 |       910 |       817 |       980 |
|                    Δ                     |       914 |       883 |       870 |       853 |       835 |       801 |       711 |       861 |
|              Improvement %               |       749 |       736 |       731 |       729 |       720 |       735 |       671 |       861 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        86 |       138 |       189 |       220 |       238 |       241 |       119 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       980 |
|                    Δ                     |         0 |       -53 |      -105 |      -156 |      -187 |      -205 |      -208 |       861 |
|              Improvement %               |         0 |        62 |        76 |        83 |        85 |        86 |        86 |       861 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       119 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       980 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       861 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       119 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       980 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       861 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       119 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       980 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       861 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       861 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       119 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       980 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       861 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       861 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       246 |       246 |       246 |       246 |       246 |       259 |       259 |       119 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       980 |
|                    Δ                     |      -219 |      -219 |      -219 |      -219 |      -219 |      -232 |      -231 |       861 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       861 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       119 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       980 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       861 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       861 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2019 |      2085 |      2122 |      2152 |      2181 |      2298 |      2346 |       470 |
|                  jbird                   |       226 |       232 |       234 |       239 |       247 |       270 |       325 |      4161 |
|                    Δ                     |     -1793 |     -1853 |     -1888 |     -1913 |     -1934 |     -2028 |     -2021 |      3691 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        86 |      3691 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2021 |      2087 |      2124 |      2152 |      2181 |      2300 |      2345 |       470 |
|                  jbird                   |       227 |       234 |       236 |       240 |       249 |       270 |       326 |      4161 |
|                    Δ                     |     -1794 |     -1853 |     -1888 |     -1912 |     -1932 |     -2030 |     -2019 |      3691 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        86 |      3691 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       495 |       480 |       471 |       465 |       458 |       435 |       426 |       470 |
|                  jbird                   |      4428 |      4311 |      4279 |      4195 |      4049 |      3711 |      3079 |      4161 |
|                    Δ                     |      3933 |      3831 |      3808 |      3730 |      3591 |      3276 |      2653 |      3691 |
|              Improvement %               |       795 |       798 |       808 |       802 |       784 |       753 |       623 |      3691 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        82 |       135 |       185 |       216 |       235 |       238 |       470 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4161 |
|                    Δ                     |         0 |       -51 |      -104 |      -154 |      -185 |      -204 |      -207 |      3691 |
|              Improvement %               |         0 |        62 |        77 |        83 |        86 |        87 |        87 |      3691 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       470 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4161 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3691 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3691 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       470 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4161 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3691 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3691 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       470 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4161 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3691 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3691 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       470 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4161 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3691 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3691 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61187 |     61243 |     61276 |     61276 |     61309 |     64651 |     64681 |       470 |
|                  jbird                   |      6469 |      6472 |      6472 |      6476 |      6488 |      6525 |      6667 |      4161 |
|                    Δ                     |    -54718 |    -54771 |    -54804 |    -54800 |    -54821 |    -58126 |    -58014 |      3691 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |      3691 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       470 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4161 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3691 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3691 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2042 |      2097 |      2134 |      2165 |      2195 |      2343 |      2482 |       467 |
|                  jbird                   |       247 |       252 |       258 |       267 |       278 |       298 |       318 |      3771 |
|                    Δ                     |     -1795 |     -1845 |     -1876 |     -1898 |     -1917 |     -2045 |     -2164 |      3304 |
|              Improvement %               |        88 |        88 |        88 |        88 |        87 |        87 |        87 |      3304 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2044 |      2099 |      2136 |      2165 |      2195 |      2335 |      2485 |       467 |
|                  jbird                   |       249 |       254 |       260 |       269 |       279 |       298 |       319 |      3771 |
|                    Δ                     |     -1795 |     -1845 |     -1876 |     -1896 |     -1916 |     -2037 |     -2166 |      3304 |
|              Improvement %               |        88 |        88 |        88 |        88 |        87 |        87 |        87 |      3304 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       490 |       477 |       469 |       462 |       456 |       427 |       403 |       467 |
|                  jbird                   |      4047 |      3965 |      3881 |      3751 |      3601 |      3357 |      3147 |      3771 |
|                    Δ                     |      3557 |      3488 |      3412 |      3289 |      3145 |      2930 |      2744 |      3304 |
|              Improvement %               |       726 |       731 |       728 |       712 |       690 |       686 |       681 |      3304 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        80 |       132 |       185 |       216 |       235 |       235 |       467 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3771 |
|                    Δ                     |         0 |       -49 |      -101 |      -154 |      -185 |      -204 |      -204 |      3304 |
|              Improvement %               |         0 |        61 |        77 |        83 |        86 |        87 |        87 |      3304 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       467 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3771 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3304 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3304 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       467 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3771 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3304 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3304 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       467 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3771 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3304 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3304 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       467 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3771 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3304 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3304 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     61429 |     61506 |     61538 |     61538 |     61571 |     64913 |     64989 |       467 |
|                  jbird                   |      6782 |      6783 |      6787 |      6791 |      6803 |      6844 |      6971 |      3771 |
|                    Δ                     |    -54647 |    -54723 |    -54751 |    -54747 |    -54768 |    -58069 |    -58018 |      3304 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      3304 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       467 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3771 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3304 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3304 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4322 |      4448 |      4506 |      4563 |      4608 |      4915 |      5039 |       222 |
|                  jbird                   |       449 |       463 |       477 |       495 |       513 |       553 |       617 |      2058 |
|                    Δ                     |     -3873 |     -3985 |     -4029 |     -4068 |     -4095 |     -4362 |     -4422 |      1836 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        88 |      1836 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4324 |      4444 |      4510 |      4563 |      4608 |      4907 |      5034 |       222 |
|                  jbird                   |       451 |       464 |       479 |       496 |       514 |       552 |       614 |      2058 |
|                    Δ                     |     -3873 |     -3980 |     -4031 |     -4067 |     -4094 |     -4355 |     -4420 |      1836 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        88 |      1836 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       231 |       225 |       222 |       219 |       217 |       204 |       198 |       222 |
|                  jbird                   |      2226 |      2163 |      2097 |      2023 |      1950 |      1808 |      1620 |      2058 |
|                    Δ                     |      1995 |      1938 |      1875 |      1804 |      1733 |      1604 |      1422 |      1836 |
|              Improvement %               |       864 |       861 |       845 |       824 |       799 |       786 |       718 |      1836 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        80 |       127 |       177 |       205 |       223 |       225 |       222 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2058 |
|                    Δ                     |        -1 |       -48 |       -95 |      -145 |      -173 |      -191 |      -193 |      1836 |
|              Improvement %               |         3 |        60 |        75 |        82 |        84 |        86 |        86 |      1836 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       222 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2058 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1836 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1836 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       222 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2058 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1836 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1836 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       222 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2058 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1836 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1836 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       222 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2058 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1836 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1836 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       126 |       126 |       126 |       126 |       126 |       133 |       133 |       222 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2058 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -120 |      -120 |      1836 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      1836 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       222 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2058 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1836 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1836 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4303 |      4456 |      4497 |      4588 |      4657 |      4891 |      5986 |       221 |
|                  jbird                   |       495 |       505 |       516 |       536 |       549 |       583 |       625 |      1902 |
|                    Δ                     |     -3808 |     -3951 |     -3981 |     -4052 |     -4108 |     -4308 |     -5361 |      1681 |
|              Improvement %               |        88 |        89 |        89 |        88 |        88 |        88 |        90 |      1681 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4305 |      4456 |      4497 |      4592 |      4657 |      4882 |      5989 |       221 |
|                  jbird                   |       497 |       507 |       518 |       536 |       550 |       582 |       618 |      1902 |
|                    Δ                     |     -3808 |     -3949 |     -3979 |     -4056 |     -4107 |     -4300 |     -5371 |      1681 |
|              Improvement %               |        88 |        89 |        88 |        88 |        88 |        88 |        90 |      1681 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       232 |       225 |       222 |       218 |       215 |       205 |       167 |       221 |
|                  jbird                   |      2020 |      1980 |      1937 |      1869 |      1823 |      1717 |      1601 |      1902 |
|                    Δ                     |      1788 |      1755 |      1715 |      1651 |      1608 |      1512 |      1434 |      1681 |
|              Improvement %               |       771 |       780 |       773 |       757 |       748 |       738 |       859 |      1681 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        78 |       128 |       176 |       204 |       223 |       225 |       221 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      1902 |
|                    Δ                     |        -1 |       -46 |       -96 |      -144 |      -172 |      -191 |      -193 |      1681 |
|              Improvement %               |         3 |        59 |        75 |        82 |        84 |        86 |        86 |      1681 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       221 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1902 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1681 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1681 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       221 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1902 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1681 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1681 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       221 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1902 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1681 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1681 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2290 |      2290 |      2290 |      2290 |      2290 |      2293 |       221 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1902 |
|                    Δ                     |     -1011 |     -1012 |     -1012 |     -1012 |     -1012 |     -1012 |     -1015 |      1681 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1681 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       126 |       126 |       126 |       126 |       126 |       133 |       133 |       221 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1902 |
|                    Δ                     |      -112 |      -112 |      -112 |      -112 |      -112 |      -119 |      -119 |      1681 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1681 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       221 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1902 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1681 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1681 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44587 |     45023 |     45318 |     45515 |     45810 |     45962 |     45962 |        23 |
|                  jbird                   |      4485 |      4628 |      4690 |      4784 |      4907 |      5173 |      5187 |       212 |
|                    Δ                     |    -40102 |    -40395 |    -40628 |    -40731 |    -40903 |    -40789 |    -40775 |       189 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        89 |        89 |       189 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44569 |     44990 |     45285 |     45515 |     45777 |     45945 |     45945 |        23 |
|                  jbird                   |      4487 |      4628 |      4686 |      4780 |      4903 |      5173 |      5189 |       212 |
|                    Δ                     |    -40082 |    -40362 |    -40599 |    -40735 |    -40874 |    -40772 |    -40756 |       189 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        89 |        89 |       189 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       223 |       216 |       213 |       209 |       204 |       193 |       193 |       212 |
|                    Δ                     |       201 |       194 |       191 |       187 |       182 |       171 |       171 |       189 |
|              Improvement %               |       914 |       882 |       868 |       850 |       827 |       777 |       777 |       189 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       212 |
|                    Δ                     |       -14 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       189 |
|              Improvement %               |        25 |        55 |        71 |        78 |        81 |        82 |        82 |       189 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       189 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       189 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       212 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       189 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       189 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1250 |      1251 |      1251 |      1251 |      1252 |      1252 |      1252 |        23 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       130 |       212 |
|                    Δ                     |     -1121 |     -1122 |     -1122 |     -1122 |     -1123 |     -1122 |     -1122 |       189 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       189 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       189 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       189 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45435 |     45679 |     46039 |     46498 |     46662 |     47574 |     47574 |        22 |
|                  jbird                   |      4914 |      5042 |      5132 |      5255 |      5407 |      5526 |      5548 |       194 |
|                    Δ                     |    -40521 |    -40637 |    -40907 |    -41243 |    -41255 |    -42048 |    -42026 |       172 |
|              Improvement %               |        89 |        89 |        89 |        89 |        88 |        88 |        88 |       172 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45420 |     45646 |     46006 |     46465 |     46662 |     47571 |     47571 |        22 |
|                  jbird                   |      4917 |      5042 |      5124 |      5259 |      5403 |      5526 |      5541 |       194 |
|                    Δ                     |    -40503 |    -40604 |    -40882 |    -41206 |    -41259 |    -42045 |    -42030 |       172 |
|              Improvement %               |        89 |        89 |        89 |        89 |        88 |        88 |        88 |       172 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        22 |        21 |        21 |        21 |        22 |
|                  jbird                   |       203 |       198 |       195 |       190 |       185 |       181 |       180 |       194 |
|                    Δ                     |       181 |       176 |       173 |       168 |       164 |       160 |       159 |       172 |
|              Improvement %               |       823 |       800 |       786 |       764 |       781 |       762 |       757 |       172 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       144 |       196 |       222 |       239 |       239 |        22 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       194 |
|                    Δ                     |       -14 |       -56 |       -99 |      -151 |      -177 |      -194 |      -194 |       172 |
|              Improvement %               |        25 |        55 |        69 |        77 |        80 |        81 |        81 |       172 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       194 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       172 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       172 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       194 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       172 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       172 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       194 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       172 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       172 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        22 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       194 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       172 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       172 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1280 |      1280 |      1280 |      1281 |      1281 |      1282 |      1282 |        22 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       194 |
|                    Δ                     |     -1145 |     -1145 |     -1145 |     -1146 |     -1146 |     -1146 |     -1146 |       172 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       172 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       194 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       172 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       172 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       537 |       577 |       589 |       605 |       626 |       706 |    235525 |      1258 |
|                  jbird                   |        59 |        60 |        61 |        62 |        64 |        78 |       105 |     15233 |
|                    Δ                     |      -478 |      -517 |      -528 |      -543 |      -562 |      -628 |   -235420 |     13975 |
|              Improvement %               |        89 |        90 |        90 |        90 |        90 |        89 |       100 |     13975 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       538 |       578 |       591 |       606 |       627 |       709 |      1517 |      1258 |
|                  jbird                   |        61 |        62 |        63 |        64 |        66 |        80 |        97 |     15233 |
|                    Δ                     |      -477 |      -516 |      -528 |      -542 |      -561 |      -629 |     -1420 |     13975 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        94 |     13975 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1863 |      1736 |      1697 |      1655 |      1598 |      1417 |         4 |      1258 |
|                  jbird                   |     16997 |     16543 |     16367 |     16087 |     15519 |     12839 |      9562 |     15233 |
|                    Δ                     |     15134 |     14807 |     14670 |     14432 |     13921 |     11422 |      9558 |     13975 |
|              Improvement %               |       812 |       853 |       864 |       872 |       871 |       806 |    238950 |     13975 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        67 |       102 |       140 |       162 |       174 |       177 |      1258 |
|                  jbird                   |        30 |        30 |        31 |        31 |        31 |        31 |        31 |     15233 |
|                    Δ                     |         0 |       -37 |       -71 |      -109 |      -131 |      -143 |      -146 |     13975 |
|              Improvement %               |         0 |        55 |        70 |        78 |        81 |        82 |        82 |     13975 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1258 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15233 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     13975 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13975 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1258 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15233 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     13975 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13975 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1258 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15233 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     13975 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13975 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1258 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15233 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     13975 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     13975 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     16233 |     16269 |     16278 |     16294 |     16310 |     17138 |     17172 |      1258 |
|                  jbird                   |      1639 |      1640 |      1640 |      1641 |      1641 |      1659 |      1702 |     15233 |
|                    Δ                     |    -14594 |    -14629 |    -14638 |    -14653 |    -14669 |    -15479 |    -15470 |     13975 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     13975 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1258 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15233 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     13975 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     13975 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       518 |       530 |       536 |       548 |       559 |       602 |       660 |      1838 |
|                  jbird                   |        63 |        66 |        66 |        69 |        70 |        85 |       106 |     14057 |
|                    Δ                     |      -455 |      -464 |      -470 |      -479 |      -489 |      -517 |      -554 |     12219 |
|              Improvement %               |        88 |        88 |        88 |        87 |        87 |        86 |        84 |     12219 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       520 |       532 |       537 |       548 |       559 |       604 |       662 |      1838 |
|                  jbird                   |        65 |        67 |        68 |        71 |        72 |        86 |       100 |     14057 |
|                    Δ                     |      -455 |      -465 |      -469 |      -477 |      -487 |      -518 |      -562 |     12219 |
|              Improvement %               |        88 |        87 |        87 |        87 |        87 |        86 |        85 |     12219 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1929 |      1887 |      1868 |      1826 |      1792 |      1661 |      1515 |      1838 |
|                  jbird                   |     15769 |     15263 |     15063 |     14495 |     14231 |     11839 |      9393 |     14057 |
|                    Δ                     |     13840 |     13376 |     13195 |     12669 |     12439 |     10178 |      7878 |     12219 |
|              Improvement %               |       717 |       709 |       706 |       694 |       694 |       613 |       520 |     12219 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        83 |       136 |       191 |       222 |       242 |       242 |      1838 |
|                  jbird                   |        30 |        30 |        30 |        31 |        31 |        31 |        31 |     14057 |
|                    Δ                     |         0 |       -53 |      -106 |      -160 |      -191 |      -211 |      -211 |     12219 |
|              Improvement %               |         0 |        64 |        78 |        84 |        86 |        87 |        87 |     12219 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1838 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14057 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12219 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12219 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1838 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14057 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12219 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12219 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1838 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14057 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12219 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12219 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1838 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14057 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12219 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12219 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15828 |     15868 |     15876 |     15884 |     15901 |     16196 |     16238 |      1838 |
|                  jbird                   |      1717 |      1718 |      1718 |      1719 |      1721 |      1736 |      1767 |     14057 |
|                    Δ                     |    -14111 |    -14150 |    -14158 |    -14165 |    -14180 |    -14460 |    -14471 |     12219 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     12219 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1838 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14057 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12219 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12219 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3046 |      3193 |      3373 |      3496 |      3553 |      3701 |      3729 |       298 |
|                  jbird                   |        59 |        62 |        64 |        68 |        70 |        82 |       144 |     14518 |
|                    Δ                     |     -2987 |     -3131 |     -3309 |     -3428 |     -3483 |     -3619 |     -3585 |     14220 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        96 |     14220 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3047 |      3193 |      3377 |      3494 |      3555 |      3703 |      3736 |       298 |
|                  jbird                   |        61 |        64 |        66 |        70 |        72 |        83 |       145 |     14518 |
|                    Δ                     |     -2986 |     -3129 |     -3311 |     -3424 |     -3483 |     -3620 |     -3591 |     14220 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        96 |     14220 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       328 |       313 |       296 |       286 |       282 |       270 |       268 |       298 |
|                  jbird                   |     16937 |     16143 |     15567 |     14783 |     14255 |     12199 |      6967 |     14518 |
|                    Δ                     |     16609 |     15830 |     15271 |     14497 |     13973 |     11929 |      6699 |     14220 |
|              Improvement %               |      5064 |      5058 |      5159 |      5069 |      4955 |      4418 |      2500 |     14220 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        37 |        43 |        49 |        53 |        55 |        55 |       298 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14518 |
|                    Δ                     |         0 |        -6 |       -12 |       -18 |       -22 |       -24 |       -24 |     14220 |
|              Improvement %               |         0 |        16 |        28 |        37 |        42 |        44 |        44 |     14220 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       298 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14518 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     14220 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14220 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       298 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14518 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     14220 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14220 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       298 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14518 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     14220 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     14220 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       298 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14518 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     14220 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     14220 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     96179 |     96272 |     96272 |     96272 |     96272 |    101122 |    101343 |       298 |
|                  jbird                   |      1983 |      1983 |      1983 |      1983 |      1983 |      1999 |      2268 |     14518 |
|                    Δ                     |    -94196 |    -94289 |    -94289 |    -94289 |    -94289 |    -99123 |    -99075 |     14220 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     14220 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       298 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14518 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     14220 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14220 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     52973 |     53314 |     53641 |     54100 |     55443 |     55583 |     55583 |        19 |
|                  jbird                   |      3619 |      3750 |      3844 |      3940 |      4000 |      4090 |      4296 |       260 |
|                    Δ                     |    -49354 |    -49564 |    -49797 |    -50160 |    -51443 |    -51493 |    -51287 |       241 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        92 |       241 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     52946 |     53281 |     53608 |     54067 |     55411 |     55555 |     55555 |        19 |
|                  jbird                   |      3621 |      3752 |      3842 |      3938 |      3994 |      4094 |      4289 |       260 |
|                    Δ                     |    -49325 |    -49529 |    -49766 |    -50129 |    -51417 |    -51461 |    -51266 |       241 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        92 |       241 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        19 |        19 |        19 |        18 |        18 |        18 |        18 |        19 |
|                  jbird                   |       276 |       267 |       260 |       254 |       250 |       245 |       233 |       260 |
|                    Δ                     |       257 |       248 |       241 |       236 |       232 |       227 |       215 |       241 |
|              Improvement %               |      1353 |      1305 |      1268 |      1311 |      1289 |      1261 |      1194 |       241 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        56 |        91 |       133 |       176 |       202 |       210 |       210 |        19 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       260 |
|                    Δ                     |       -20 |       -53 |       -95 |      -138 |      -164 |      -172 |      -172 |       241 |
|              Improvement %               |        36 |        58 |        71 |        78 |        81 |        82 |        82 |       241 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        19 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       260 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       241 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       241 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        19 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       260 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       241 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       241 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        19 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       260 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       241 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       241 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        19 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       260 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       241 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       241 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1686 |      1687 |      1687 |      1687 |      1687 |      1687 |      1687 |        19 |
|                  jbird                   |       132 |       132 |       132 |       132 |       132 |       133 |       133 |       260 |
|                    Δ                     |     -1554 |     -1555 |     -1555 |     -1555 |     -1555 |     -1554 |     -1554 |       241 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |       241 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        19 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       260 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       241 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       241 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       133 |       136 |       137 |       138 |       140 |       159 |       180 |      7067 |
|                  jbird                   |        20 |        21 |        21 |        22 |        23 |        32 |        65 |     40099 |
|                    Δ                     |      -113 |      -115 |      -116 |      -116 |      -117 |      -127 |      -115 |     33032 |
|              Improvement %               |        85 |        85 |        85 |        84 |        84 |        80 |        64 |     33032 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       135 |       138 |       139 |       140 |       142 |       157 |       176 |      7067 |
|                  jbird                   |        22 |        22 |        23 |        23 |        24 |        34 |        57 |     40099 |
|                    Δ                     |      -113 |      -116 |      -116 |      -117 |      -118 |      -123 |      -119 |     33032 |
|              Improvement %               |        84 |        84 |        83 |        84 |        83 |        78 |        68 |     33032 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7516 |      7347 |      7295 |      7239 |      7143 |      6303 |      5556 |      7067 |
|                  jbird                   |     49383 |     48095 |     47455 |     46335 |     44287 |     31423 |     15385 |     40099 |
|                    Δ                     |     41867 |     40748 |     40160 |     39096 |     37144 |     25120 |      9829 |     33032 |
|              Improvement %               |       557 |       555 |       551 |       540 |       520 |       399 |       177 |     33032 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        43 |        56 |        69 |        77 |        81 |        82 |      7067 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     40099 |
|                    Δ                     |         0 |       -13 |       -26 |       -39 |       -47 |       -51 |       -52 |     33032 |
|              Improvement %               |         0 |        30 |        46 |        57 |        61 |        63 |        63 |     33032 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      7067 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40099 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     33032 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33032 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      7067 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40099 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     33032 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33032 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      7067 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40099 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     33032 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     33032 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      7067 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40099 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     33032 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     33032 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3043 |      3043 |      3045 |      3052 |      3054 |      3172 |      3218 |      7067 |
|                  jbird                   |       557 |       557 |       557 |       558 |       558 |       568 |       596 |     40099 |
|                    Δ                     |     -2486 |     -2486 |     -2488 |     -2494 |     -2496 |     -2604 |     -2622 |     33032 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        81 |     33032 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      7067 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40099 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     33032 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     33032 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1388 |      1433 |      1462 |      1488 |      1512 |      1628 |      1794 |       681 |
|                  jbird                   |        50 |        52 |        53 |        53 |        55 |        66 |       103 |     17673 |
|                    Δ                     |     -1338 |     -1381 |     -1409 |     -1435 |     -1457 |     -1562 |     -1691 |     16992 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        94 |     16992 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1390 |      1435 |      1464 |      1489 |      1513 |      1626 |      1797 |       681 |
|                  jbird                   |        52 |        54 |        54 |        55 |        57 |        68 |       106 |     17673 |
|                    Δ                     |     -1338 |     -1381 |     -1410 |     -1434 |     -1456 |     -1558 |     -1691 |     16992 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        94 |     16992 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       720 |       698 |       684 |       672 |       661 |       614 |       557 |       681 |
|                  jbird                   |     19835 |     19231 |     19039 |     18735 |     18047 |     15111 |      9740 |     17673 |
|                    Δ                     |     19115 |     18533 |     18355 |     18063 |     17386 |     14497 |      9183 |     16992 |
|              Improvement %               |      2655 |      2655 |      2683 |      2688 |      2630 |      2361 |      1649 |     16992 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        46 |        60 |        76 |        85 |        90 |        90 |       681 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     17673 |
|                    Δ                     |         0 |       -15 |       -29 |       -45 |       -54 |       -59 |       -59 |     16992 |
|              Improvement %               |         0 |        33 |        48 |        59 |        64 |        66 |        66 |     16992 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       681 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17673 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     16992 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16992 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       681 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17673 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     16992 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16992 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       681 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17673 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     16992 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     16992 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       681 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17673 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     16992 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16992 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     46586 |     46629 |     46629 |     46629 |     46662 |     49545 |     49728 |       681 |
|                  jbird                   |      1626 |      1626 |      1626 |      1626 |      1626 |      1638 |      1815 |     17673 |
|                    Δ                     |    -44960 |    -45003 |    -45003 |    -45003 |    -45036 |    -47907 |    -47913 |     16992 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     16992 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       681 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17673 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     16992 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     16992 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1017 |      1035 |      1044 |      1060 |      1076 |      1149 |      1254 |       949 |
|                  jbird                   |        41 |        43 |        43 |        44 |        47 |        57 |        92 |     21066 |
|                    Δ                     |      -976 |      -992 |     -1001 |     -1016 |     -1029 |     -1092 |     -1162 |     20117 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        95 |        93 |     20117 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1018 |      1036 |      1046 |      1061 |      1076 |      1150 |      1258 |       949 |
|                  jbird                   |        43 |        45 |        45 |        46 |        49 |        59 |        95 |     21066 |
|                    Δ                     |      -975 |      -991 |     -1001 |     -1015 |     -1027 |     -1091 |     -1163 |     20117 |
|              Improvement %               |        96 |        96 |        96 |        96 |        95 |        95 |        92 |     20117 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       984 |       967 |       958 |       944 |       930 |       871 |       797 |       949 |
|                  jbird                   |     24291 |     23407 |     23135 |     22879 |     21279 |     17535 |     10860 |     21066 |
|                    Δ                     |     23307 |     22440 |     22177 |     21935 |     20349 |     16664 |     10063 |     20117 |
|              Improvement %               |      2369 |      2321 |      2315 |      2324 |      2188 |      1913 |      1263 |     20117 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        59 |        91 |       119 |       139 |       150 |       150 |       949 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     21066 |
|                    Δ                     |         0 |       -29 |       -61 |       -89 |      -109 |      -120 |      -120 |     20117 |
|              Improvement %               |         0 |        49 |        67 |        75 |        78 |        80 |        80 |     20117 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       949 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21066 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     20117 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20117 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       949 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21066 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     20117 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20117 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       949 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     21066 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     20117 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     20117 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       949 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     21066 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     20117 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     20117 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     30036 |     30048 |     30065 |     30081 |     30097 |     31785 |     32082 |       949 |
|                  jbird                   |      1134 |      1135 |      1135 |      1135 |      1135 |      1147 |      1206 |     21066 |
|                    Δ                     |    -28902 |    -28913 |    -28930 |    -28946 |    -28962 |    -30638 |    -30876 |     20117 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |     20117 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       949 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     21066 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     20117 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     20117 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     86667 |     91647 |     93887 |     97855 |    108735 |    152831 |  2.73e+08 |      7165 |
|                  jbird                   |      7458 |      7667 |      7711 |      7919 |      8127 |     12423 |     40625 |     90139 |
|                    Δ                     |    -79209 |    -83980 |    -86176 |    -89936 |   -100608 |   -140408 | -2.72e+08 |     82974 |
|              Improvement %               |        91 |        92 |        92 |        92 |        93 |        92 |       100 |     82974 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88250 |     93375 |     95551 |     99583 |    110399 |    155647 |    429166 |      7165 |
|                  jbird                   |      9000 |      9255 |      9335 |      9543 |      9791 |     14959 |     36875 |     90139 |
|                    Δ                     |    -79250 |    -84120 |    -86216 |    -90040 |   -100608 |   -140688 |   -392291 |     82974 |
|              Improvement %               |        90 |        90 |        90 |        90 |        91 |        90 |        91 |     82974 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        12 |        11 |        11 |        10 |         9 |         7 |         0 |      7165 |
|                  jbird                   |       134 |       130 |       130 |       126 |       123 |        81 |        25 |     90139 |
|                    Δ                     |       122 |       119 |       119 |       116 |       114 |        74 |        25 |     82974 |
|              Improvement %               |      1017 |      1082 |      1082 |      1160 |      1267 |      1057 |         0 |     82974 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |       138 |       258 |       370 |       441 |       490 |       490 |      7165 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     90139 |
|                    Δ                     |         0 |      -108 |      -228 |      -340 |      -411 |      -460 |      -460 |     82974 |
|              Improvement %               |         0 |        78 |        88 |        92 |        93 |        94 |        94 |     82974 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      7165 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90139 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     82974 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82974 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      7165 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90139 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     82974 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82974 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      7165 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90139 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     82974 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     82974 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      7165 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     90139 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     82974 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     82974 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2514 |      2531 |      2540 |      2552 |      2564 |      2601 |      2658 |      7165 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       239 |     90139 |
|                    Δ                     |     -2309 |     -2326 |     -2335 |     -2347 |     -2359 |     -2391 |     -2419 |     82974 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     82974 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      7165 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90139 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     82974 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     82974 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7345 |      7475 |      7557 |      7664 |      7754 |      8344 |      8425 |       132 |
|                  jbird                   |       624 |       634 |       641 |       653 |       669 |       704 |       794 |      1538 |
|                    Δ                     |     -6721 |     -6841 |     -6916 |     -7011 |     -7085 |     -7640 |     -7631 |      1406 |
|              Improvement %               |        92 |        92 |        92 |        91 |        91 |        92 |        91 |      1406 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7347 |      7475 |      7553 |      7660 |      7750 |      8339 |      8428 |       132 |
|                  jbird                   |       625 |       636 |       643 |       655 |       670 |       706 |       797 |      1538 |
|                    Δ                     |     -6722 |     -6839 |     -6910 |     -7005 |     -7080 |     -7633 |     -7631 |      1406 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        92 |        91 |      1406 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       136 |       134 |       132 |       131 |       129 |       120 |       119 |       132 |
|                  jbird                   |      1603 |      1577 |      1560 |      1532 |      1495 |      1421 |      1259 |      1538 |
|                    Δ                     |      1467 |      1443 |      1428 |      1401 |      1366 |      1301 |      1140 |      1406 |
|              Improvement %               |      1079 |      1077 |      1082 |      1069 |      1059 |      1084 |       958 |      1406 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        60 |        88 |       115 |       131 |       141 |       142 |       132 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      1538 |
|                    Δ                     |        -1 |       -28 |       -56 |       -83 |       -99 |      -109 |      -110 |      1406 |
|              Improvement %               |         3 |        47 |        64 |        72 |        76 |        77 |        77 |      1406 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       132 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1538 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1406 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1406 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       132 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1538 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1406 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1406 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       132 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1538 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1406 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1406 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       132 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1538 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1406 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1406 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       196 |       196 |       196 |       196 |       197 |       206 |       206 |       132 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1538 |
|                    Δ                     |      -180 |      -180 |      -180 |      -180 |      -181 |      -189 |      -189 |      1406 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1406 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       132 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1538 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1406 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1406 |

<p>
</details>

