
## Comparing results between 'ikigajson' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1799 |      1888 |      1929 |      1958 |      1988 |      2037 |      2142 |       519 |
|                  jbird                   |       893 |       916 |       931 |       952 |       971 |      1257 |      1452 |      1054 |
|                    Δ                     |      -906 |      -972 |      -998 |     -1006 |     -1017 |      -780 |      -690 |       535 |
|              Improvement %               |        50 |        51 |        52 |        51 |        51 |        38 |        32 |       535 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1801 |      1890 |      1931 |      1961 |      1990 |      2043 |      2143 |       519 |
|                  jbird                   |       895 |       919 |       932 |       953 |       970 |      1261 |      1457 |      1054 |
|                    Δ                     |      -906 |      -971 |      -999 |     -1008 |     -1020 |      -782 |      -686 |       535 |
|              Improvement %               |        50 |        51 |        52 |        51 |        51 |        38 |        32 |       535 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       556 |       530 |       518 |       511 |       503 |       491 |       467 |       519 |
|                  jbird                   |      1120 |      1091 |      1075 |      1051 |      1031 |       795 |       689 |      1054 |
|                    Δ                     |       564 |       561 |       557 |       540 |       528 |       304 |       222 |       535 |
|              Improvement %               |       101 |       106 |       108 |       106 |       105 |        62 |        48 |       535 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        32 |        34 |        34 |        34 |        34 |        34 |        34 |       519 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1054 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       519 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       519 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       535 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       519 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1054 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       535 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       535 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       519 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1054 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       535 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       535 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        51 |       519 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1054 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -25 |       535 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        49 |       535 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       519 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1054 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       535 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       535 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1841 |      1910 |      1961 |      1989 |      2011 |      2049 |      2155 |       508 |
|                  jbird                   |       972 |      1000 |      1015 |      1033 |      1049 |      1079 |      7255 |       973 |
|                    Δ                     |      -869 |      -910 |      -946 |      -956 |      -962 |      -970 |      5100 |       465 |
|              Improvement %               |        47 |        48 |        48 |        48 |        48 |        47 |      -237 |       465 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1843 |      1912 |      1961 |      1990 |      2010 |      2051 |      2163 |       508 |
|                  jbird                   |       973 |      1002 |      1017 |      1034 |      1049 |      1074 |      1259 |       973 |
|                    Δ                     |      -870 |      -910 |      -944 |      -956 |      -961 |      -977 |      -904 |       465 |
|              Improvement %               |        47 |        48 |        48 |        48 |        48 |        48 |        42 |       465 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       543 |       523 |       510 |       503 |       497 |       488 |       464 |       508 |
|                  jbird                   |      1029 |      1000 |       985 |       968 |       954 |       927 |       138 |       973 |
|                    Δ                     |       486 |       477 |       475 |       465 |       457 |       439 |      -326 |       465 |
|              Improvement %               |        90 |        91 |        93 |        92 |        92 |        90 |       -70 |       465 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        34 |        34 |        34 |        34 |        34 |        34 |       508 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       973 |
|                    Δ                     |         3 |         0 |         0 |         0 |         0 |         0 |         0 |       465 |
|              Improvement %               |       -10 |         0 |         0 |         0 |         0 |         0 |         0 |       465 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       973 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       465 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       465 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       973 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       465 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       465 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       508 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       973 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       465 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       465 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       508 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       973 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       465 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       465 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        52 |       508 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       973 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       465 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        46 |       465 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       508 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       973 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       465 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       465 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       441 |       463 |       477 |       487 |       496 |       516 |      6719 |      2070 |
|                  jbird                   |       226 |       233 |       239 |       289 |       306 |       327 |      6184 |      3831 |
|                    Δ                     |      -215 |      -230 |      -238 |      -198 |      -190 |      -189 |      -535 |      1761 |
|              Improvement %               |        49 |        50 |        50 |        41 |        38 |        37 |         8 |      1761 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       443 |       465 |       480 |       489 |       497 |       516 |       571 |      2070 |
|                  jbird                   |       228 |       235 |       241 |       291 |       308 |       328 |       369 |      3831 |
|                    Δ                     |      -215 |      -230 |      -239 |      -198 |      -189 |      -188 |      -202 |      1761 |
|              Improvement %               |        49 |        49 |        50 |        40 |        38 |        36 |        35 |      1761 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2268 |      2159 |      2095 |      2053 |      2018 |      1939 |       149 |      2070 |
|                  jbird                   |      4426 |      4287 |      4191 |      3465 |      3269 |      3055 |       162 |      3831 |
|                    Δ                     |      2158 |      2128 |      2096 |      1412 |      1251 |      1116 |        13 |      1761 |
|              Improvement %               |        95 |        99 |       100 |        69 |        62 |        58 |         9 |      1761 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2070 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3831 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1761 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1761 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2070 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3831 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1761 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1761 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2070 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3831 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1761 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1761 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2070 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3831 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1761 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1761 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2070 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3831 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1761 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1761 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12480 |     12485 |     12485 |     12485 |     12493 |     12509 |     12701 |      2070 |
|                  jbird                   |      6438 |      6439 |      6443 |      6443 |      6451 |      6496 |      6621 |      3831 |
|                    Δ                     |     -6042 |     -6046 |     -6042 |     -6042 |     -6042 |     -6013 |     -6080 |      1761 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1761 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2070 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3831 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1761 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1761 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       461 |       478 |       492 |       502 |       512 |       539 |       569 |      2019 |
|                  jbird                   |       247 |       256 |       260 |       266 |       273 |       300 |       333 |      3753 |
|                    Δ                     |      -214 |      -222 |      -232 |      -236 |      -239 |      -239 |      -236 |      1734 |
|              Improvement %               |        46 |        46 |        47 |        47 |        47 |        44 |        41 |      1734 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       462 |       480 |       494 |       504 |       513 |       536 |       571 |      2019 |
|                  jbird                   |       248 |       258 |       262 |       268 |       275 |       300 |       327 |      3753 |
|                    Δ                     |      -214 |      -222 |      -232 |      -236 |      -238 |      -236 |      -244 |      1734 |
|              Improvement %               |        46 |        46 |        47 |        47 |        46 |        44 |        43 |      1734 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2171 |      2093 |      2033 |      1992 |      1953 |      1857 |      1756 |      2019 |
|                  jbird                   |      4055 |      3909 |      3841 |      3763 |      3669 |      3339 |      3002 |      3753 |
|                    Δ                     |      1884 |      1816 |      1808 |      1771 |      1716 |      1482 |      1246 |      1734 |
|              Improvement %               |        87 |        87 |        89 |        89 |        88 |        80 |        71 |      1734 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2019 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3753 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2019 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3753 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2019 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3753 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2019 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3753 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1734 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1734 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2019 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3753 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1734 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1734 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12711 |     12714 |     12714 |     12714 |     12730 |     12739 |     12943 |      2019 |
|                  jbird                   |      6747 |      6750 |      6754 |      6754 |      6767 |      6812 |      6934 |      3753 |
|                    Δ                     |     -5964 |     -5964 |     -5960 |     -5960 |     -5963 |     -5927 |     -6009 |      1734 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        46 |      1734 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2019 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3753 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1734 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1734 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       890 |       931 |       956 |       972 |       985 |      1026 |      1093 |      1045 |
|                  jbird                   |       458 |       468 |       476 |       485 |       494 |       520 |       563 |      2074 |
|                    Δ                     |      -432 |      -463 |      -480 |      -487 |      -491 |      -506 |      -530 |      1029 |
|              Improvement %               |        49 |        50 |        50 |        50 |        50 |        49 |        48 |      1029 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       892 |       933 |       958 |       974 |       985 |      1027 |      1096 |      1045 |
|                  jbird                   |       460 |       470 |       478 |       487 |       495 |       518 |       566 |      2074 |
|                    Δ                     |      -432 |      -463 |      -480 |      -487 |      -490 |      -509 |      -530 |      1029 |
|              Improvement %               |        48 |        50 |        50 |        50 |        50 |        50 |        48 |      1029 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1123 |      1075 |      1046 |      1029 |      1016 |       975 |       915 |      1045 |
|                  jbird                   |      2184 |      2139 |      2099 |      2063 |      2025 |      1922 |      1778 |      2074 |
|                    Δ                     |      1061 |      1064 |      1053 |      1034 |      1009 |       947 |       863 |      1029 |
|              Improvement %               |        94 |        99 |       101 |       100 |        99 |        97 |        94 |      1029 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1045 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2074 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1045 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2074 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1029 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1029 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1045 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2074 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      1029 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1029 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1045 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2074 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |      1029 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1029 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1045 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2074 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1029 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1029 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       913 |       951 |       977 |       992 |      1002 |      1029 |      1107 |      1024 |
|                  jbird                   |       490 |       505 |       514 |       523 |       534 |       558 |       607 |      1924 |
|                    Δ                     |      -423 |      -446 |      -463 |      -469 |      -468 |      -471 |      -500 |       900 |
|              Improvement %               |        46 |        47 |        47 |        47 |        47 |        46 |        45 |       900 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       915 |       953 |       979 |       994 |      1004 |      1029 |      1111 |      1024 |
|                  jbird                   |       492 |       507 |       516 |       525 |       535 |       557 |       610 |      1924 |
|                    Δ                     |      -423 |      -446 |      -463 |      -469 |      -469 |      -472 |      -501 |       900 |
|              Improvement %               |        46 |        47 |        47 |        47 |        47 |        46 |        45 |       900 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1095 |      1052 |      1024 |      1008 |       998 |       972 |       903 |      1024 |
|                  jbird                   |      2040 |      1981 |      1946 |      1912 |      1875 |      1794 |      1649 |      1924 |
|                    Δ                     |       945 |       929 |       922 |       904 |       877 |       822 |       746 |       900 |
|              Improvement %               |        86 |        88 |        90 |        90 |        88 |        85 |        83 |       900 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1024 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      1924 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1024 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1024 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1024 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1924 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       900 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       900 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1024 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1924 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       900 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       900 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1024 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1924 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -11 |       -12 |       900 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        44 |        46 |       900 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1024 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1924 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       900 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       900 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9410 |      9617 |      9675 |      9748 |      9863 |     10060 |     10191 |       104 |
|                  jbird                   |      4502 |      4637 |      4682 |      4747 |      4809 |      4952 |      5119 |       213 |
|                    Δ                     |     -4908 |     -4980 |     -4993 |     -5001 |     -5054 |     -5108 |     -5072 |       109 |
|              Improvement %               |        52 |        52 |        52 |        51 |        51 |        51 |        50 |       109 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9405 |      9617 |      9675 |      9748 |      9863 |     10060 |     10187 |       104 |
|                  jbird                   |      4504 |      4637 |      4682 |      4747 |      4809 |      4948 |      5122 |       213 |
|                    Δ                     |     -4901 |     -4980 |     -4993 |     -5001 |     -5054 |     -5112 |     -5065 |       109 |
|              Improvement %               |        52 |        52 |        52 |        51 |        51 |        51 |        50 |       109 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       106 |       104 |       103 |       103 |       101 |        99 |        98 |       104 |
|                  jbird                   |       222 |       216 |       214 |       211 |       208 |       202 |       195 |       213 |
|                    Δ                     |       116 |       112 |       111 |       108 |       107 |       103 |        97 |       109 |
|              Improvement %               |       109 |       108 |       108 |       105 |       106 |       104 |        99 |       109 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       104 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       213 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |       109 |
|              Improvement %               |       -13 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       109 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       109 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       109 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       109 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       109 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       104 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       213 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       109 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       109 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       104 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       213 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       109 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       109 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       249 |       249 |       249 |       249 |       249 |       249 |       250 |       104 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       213 |
|                    Δ                     |      -121 |      -121 |      -121 |      -121 |      -121 |      -120 |      -120 |       109 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        48 |        48 |       109 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       104 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       213 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       109 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       109 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9589 |      9732 |      9773 |      9822 |      9863 |     10125 |     10255 |       103 |
|                  jbird                   |      4933 |      5059 |      5120 |      5181 |      5259 |      5382 |      5492 |       195 |
|                    Δ                     |     -4656 |     -4673 |     -4653 |     -4641 |     -4604 |     -4743 |     -4763 |        92 |
|              Improvement %               |        49 |        48 |        48 |        47 |        47 |        47 |        46 |        92 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9582 |      9724 |      9773 |      9822 |      9863 |     10117 |     10248 |       103 |
|                  jbird                   |      4927 |      5063 |      5120 |      5181 |      5259 |      5386 |      5484 |       195 |
|                    Δ                     |     -4655 |     -4661 |     -4653 |     -4641 |     -4604 |     -4731 |     -4764 |        92 |
|              Improvement %               |        49 |        48 |        48 |        47 |        47 |        47 |        46 |        92 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       104 |       103 |       102 |       102 |       101 |        99 |        98 |       103 |
|                  jbird                   |       203 |       198 |       195 |       193 |       190 |       186 |       182 |       195 |
|                    Δ                     |        99 |        95 |        93 |        91 |        89 |        87 |        84 |        92 |
|              Improvement %               |        95 |        92 |        91 |        89 |        88 |        88 |        86 |        92 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       103 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |        92 |
|              Improvement %               |       -13 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        92 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        92 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        92 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        92 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        92 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       195 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        92 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        92 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       103 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       195 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        92 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        92 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       254 |       254 |       254 |       254 |       254 |       254 |       255 |       103 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |      -120 |      -120 |      -120 |      -119 |      -119 |      -118 |      -119 |        92 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        47 |        92 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       195 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        92 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        92 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       117 |       121 |       123 |       126 |       145 |       164 |      8013 |
|                  jbird                   |        58 |        60 |        60 |        62 |        64 |        78 |       106 |     15393 |
|                    Δ                     |       -55 |       -57 |       -61 |       -61 |       -62 |       -67 |       -58 |      7380 |
|              Improvement %               |        49 |        49 |        50 |        50 |        49 |        46 |        35 |      7380 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       119 |       123 |       125 |       128 |       142 |       163 |      8013 |
|                  jbird                   |        59 |        61 |        62 |        64 |        66 |        79 |       100 |     15393 |
|                    Δ                     |       -56 |       -58 |       -61 |       -61 |       -62 |       -63 |       -63 |      7380 |
|              Improvement %               |        49 |        49 |        50 |        49 |        48 |        44 |        39 |      7380 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8820 |      8567 |      8247 |      8119 |      7939 |      6899 |      6099 |      8013 |
|                  jbird                   |     17366 |     16783 |     16559 |     16135 |     15687 |     12887 |      9397 |     15393 |
|                    Δ                     |      8546 |      8216 |      8312 |      8016 |      7748 |      5988 |      3298 |      7380 |
|              Improvement %               |        97 |        96 |       101 |        99 |        98 |        87 |        54 |      7380 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      8013 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15393 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7380 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7380 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8013 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15393 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7380 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7380 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8013 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15393 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7380 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7380 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8013 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15393 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7380 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7380 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8013 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15393 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      7380 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      7380 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3114 |      3115 |      3115 |      3115 |      3115 |      3133 |      3162 |      8013 |
|                  jbird                   |      1629 |      1630 |      1631 |      1631 |      1632 |      1650 |      1681 |     15393 |
|                    Δ                     |     -1485 |     -1485 |     -1484 |     -1484 |     -1483 |     -1483 |     -1481 |      7380 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        47 |        47 |      7380 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8013 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15393 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7380 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7380 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       116 |       119 |       124 |       126 |       128 |       149 |       182 |      7867 |
|                  jbird                   |        63 |        65 |        65 |        67 |        69 |        83 |       112 |     14278 |
|                    Δ                     |       -53 |       -54 |       -59 |       -59 |       -59 |       -66 |       -70 |      6411 |
|              Improvement %               |        46 |        45 |        48 |        47 |        46 |        44 |        38 |      6411 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       117 |       121 |       125 |       127 |       131 |       146 |       184 |      7867 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        85 |       105 |     14278 |
|                    Δ                     |       -53 |       -55 |       -58 |       -58 |       -60 |       -61 |       -79 |      6411 |
|              Improvement %               |        45 |        45 |        46 |        46 |        46 |        42 |        43 |      6411 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8639 |      8431 |      8099 |      7971 |      7787 |      6731 |      5493 |      7867 |
|                  jbird                   |     15936 |     15511 |     15319 |     14847 |     14471 |     11999 |      8909 |     14278 |
|                    Δ                     |      7297 |      7080 |      7220 |      6876 |      6684 |      5268 |      3416 |      6411 |
|              Improvement %               |        84 |        84 |        89 |        86 |        86 |        78 |        62 |      6411 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7867 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14278 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6411 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6411 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7867 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14278 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6411 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6411 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7867 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14278 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6411 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6411 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7867 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14278 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6411 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6411 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7867 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14278 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6411 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6411 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3171 |      3172 |      3172 |      3172 |      3172 |      3189 |      3218 |      7867 |
|                  jbird                   |      1707 |      1708 |      1709 |      1709 |      1710 |      1726 |      1760 |     14278 |
|                    Δ                     |     -1464 |     -1464 |     -1463 |     -1463 |     -1462 |     -1463 |     -1458 |      6411 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        45 |      6411 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7867 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14278 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6411 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6411 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       402 |       435 |       446 |       457 |       468 |       492 |       541 |      2222 |
|                  jbird                   |        61 |        66 |        70 |        73 |        75 |        85 |       126 |     13693 |
|                    Δ                     |      -341 |      -369 |      -376 |      -384 |      -393 |      -407 |      -415 |     11471 |
|              Improvement %               |        85 |        85 |        84 |        84 |        84 |        83 |        77 |     11471 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       403 |       437 |       448 |       459 |       470 |       489 |       542 |      2222 |
|                  jbird                   |        63 |        68 |        71 |        74 |        77 |        86 |       129 |     13693 |
|                    Δ                     |      -340 |      -369 |      -377 |      -385 |      -393 |      -403 |      -413 |     11471 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        82 |        76 |     11471 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2489 |      2301 |      2243 |      2191 |      2135 |      2033 |      1850 |      2222 |
|                  jbird                   |     16327 |     15111 |     14367 |     13775 |     13335 |     11815 |      7937 |     13693 |
|                    Δ                     |     13838 |     12810 |     12124 |     11584 |     11200 |      9782 |      6087 |     11471 |
|              Improvement %               |       556 |       557 |       541 |       529 |       525 |       481 |       329 |     11471 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2222 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     13693 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11471 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2222 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13693 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11471 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2222 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13693 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11471 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2222 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13693 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11471 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11471 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2222 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13693 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     11471 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     11471 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13322 |     13328 |     13328 |     13328 |     13337 |     13345 |     13447 |      2222 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2211 |     13693 |
|                    Δ                     |    -11368 |    -11373 |    -11373 |    -11373 |    -11382 |    -11375 |    -11236 |     11471 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        84 |     11471 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2222 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13693 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11471 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11471 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9087 |      9208 |      9355 |      9535 |      9634 |      9806 |     10098 |       107 |
|                  jbird                   |      3193 |      3326 |      3373 |      3416 |      3457 |      3549 |      3686 |       296 |
|                    Δ                     |     -5894 |     -5882 |     -5982 |     -6119 |     -6177 |     -6257 |     -6412 |       189 |
|              Improvement %               |        65 |        64 |        64 |        64 |        64 |        64 |        63 |       189 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9094 |      9208 |      9355 |      9527 |      9626 |      9806 |     10099 |       107 |
|                  jbird                   |      3195 |      3328 |      3375 |      3416 |      3455 |      3553 |      3679 |       296 |
|                    Δ                     |     -5899 |     -5880 |     -5980 |     -6111 |     -6171 |     -6253 |     -6420 |       189 |
|              Improvement %               |        65 |        64 |        64 |        64 |        64 |        64 |        64 |       189 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       109 |       107 |       105 |       104 |       102 |        99 |       107 |
|                  jbird                   |       313 |       301 |       296 |       293 |       289 |       282 |       271 |       296 |
|                    Δ                     |       203 |       192 |       189 |       188 |       185 |       180 |       172 |       189 |
|              Improvement %               |       185 |       176 |       177 |       179 |       178 |       176 |       174 |       189 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       107 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       296 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       189 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       189 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       296 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       296 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       107 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       296 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       189 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       189 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       107 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       296 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       189 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       189 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       280 |       280 |       280 |       280 |       280 |       281 |       107 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       296 |
|                    Δ                     |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |       189 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |       189 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       107 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       296 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       189 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       189 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        36 |        38 |        38 |        39 |        50 |        77 |     24186 |
|                  jbird                   |        20 |        21 |        21 |        22 |        22 |        30 |        69 |     40240 |
|                    Δ                     |       -15 |       -15 |       -17 |       -16 |       -17 |       -20 |        -8 |     16054 |
|              Improvement %               |        43 |        42 |        45 |        42 |        44 |        40 |        10 |     16054 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        40 |        40 |        41 |        53 |        70 |     24186 |
|                  jbird                   |        22 |        22 |        22 |        24 |        24 |        32 |        62 |     40240 |
|                    Δ                     |       -15 |       -16 |       -18 |       -16 |       -17 |       -21 |        -8 |     16054 |
|              Improvement %               |        41 |        42 |        45 |        40 |        41 |        40 |        11 |     16054 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        28 |        26 |        26 |        26 |        20 |        13 |     24186 |
|                  jbird                   |        50 |        49 |        48 |        46 |        45 |        34 |        14 |     40240 |
|                    Δ                     |        22 |        21 |        22 |        20 |        19 |        14 |         1 |     16054 |
|              Improvement %               |        79 |        75 |        85 |        77 |        73 |        70 |         8 |     16054 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        32 |        32 |        32 |        32 |     24186 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40240 |
|                    Δ                     |         0 |         1 |         1 |         0 |         0 |         0 |         0 |     16054 |
|              Improvement %               |         0 |        -3 |        -3 |         0 |         0 |         0 |         0 |     16054 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24186 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40240 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16054 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16054 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24186 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40240 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16054 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16054 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24186 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40240 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16054 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16054 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     24186 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40240 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     16054 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     16054 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1177 |      1178 |      1178 |      1178 |      1178 |      1183 |      1219 |     24186 |
|                  jbird                   |       558 |       559 |       559 |       560 |       560 |       570 |       600 |     40240 |
|                    Δ                     |      -619 |      -619 |      -619 |      -618 |      -618 |      -613 |      -619 |     16054 |
|              Improvement %               |        53 |        53 |        53 |        52 |        52 |        52 |        51 |     16054 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24186 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40240 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16054 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16054 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       284 |       296 |       305 |       311 |       317 |       340 |       369 |      3237 |
|                  jbird                   |        53 |        55 |        55 |        57 |        59 |        70 |       105 |     16820 |
|                    Δ                     |      -231 |      -241 |      -250 |      -254 |      -258 |      -270 |      -264 |     13583 |
|              Improvement %               |        81 |        81 |        82 |        82 |        81 |        79 |        72 |     13583 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       286 |       298 |       307 |       313 |       319 |       337 |       372 |      3237 |
|                  jbird                   |        54 |        56 |        57 |        58 |        61 |        72 |       108 |     16820 |
|                    Δ                     |      -232 |      -242 |      -250 |      -255 |      -258 |      -265 |      -264 |     13583 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        79 |        71 |     13583 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3516 |      3377 |      3277 |      3223 |      3153 |      2943 |      2713 |      3237 |
|                  jbird                   |     18928 |     18351 |     18095 |     17695 |     17023 |     14311 |      9547 |     16820 |
|                    Δ                     |     15412 |     14974 |     14818 |     14472 |     13870 |     11368 |      6834 |     13583 |
|              Improvement %               |       438 |       443 |       452 |       449 |       440 |       386 |       252 |     13583 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3237 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16820 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13583 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16820 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13583 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16820 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13583 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3237 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16820 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13583 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13583 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3237 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16820 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     13583 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     13583 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8337 |      8339 |      8339 |      8339 |      8344 |      8360 |      8420 |      3237 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1573 |      1753 |     16820 |
|                    Δ                     |     -6775 |     -6776 |     -6776 |     -6776 |     -6781 |     -6787 |     -6667 |     13583 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        79 |     13583 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3237 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16820 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13583 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13583 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       165 |       169 |       174 |       178 |       181 |       203 |       225 |      5599 |
|                  jbird                   |        31 |        33 |        35 |        36 |        38 |        45 |        88 |     25970 |
|                    Δ                     |      -134 |      -136 |      -139 |      -142 |      -143 |      -158 |      -137 |     20371 |
|              Improvement %               |        81 |        80 |        80 |        80 |        79 |        78 |        61 |     20371 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       167 |       171 |       176 |       180 |       184 |       199 |       229 |      5599 |
|                  jbird                   |        33 |        35 |        36 |        38 |        40 |        48 |        80 |     25970 |
|                    Δ                     |      -134 |      -136 |      -140 |      -142 |      -144 |      -151 |      -149 |     20371 |
|              Improvement %               |        80 |        80 |        80 |        79 |        78 |        76 |        65 |     20371 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6059 |      5903 |      5763 |      5627 |      5523 |      4939 |      4439 |      5599 |
|                  jbird                   |     32086 |     30047 |     28927 |     27983 |     26527 |     22079 |     11429 |     25970 |
|                    Δ                     |     26027 |     24144 |     23164 |     22356 |     21004 |     17140 |      6990 |     20371 |
|              Improvement %               |       430 |       409 |       402 |       397 |       380 |       347 |       157 |     20371 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      5599 |
|                  jbird                   |        31 |        31 |        31 |        32 |        32 |        32 |        32 |     25970 |
|                    Δ                     |         0 |        -1 |        -1 |         0 |         0 |         0 |         0 |     20371 |
|              Improvement %               |         0 |         3 |         3 |         0 |         0 |         0 |         0 |     20371 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5599 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20371 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20371 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5599 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20371 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20371 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5599 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25970 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20371 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     20371 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5599 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     25970 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     20371 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     20371 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4323 |      4325 |      4325 |      4325 |      4325 |      4342 |      4372 |      5599 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       953 |      1018 |     25970 |
|                    Δ                     |     -3376 |     -3378 |     -3378 |     -3378 |     -3378 |     -3389 |     -3354 |     20371 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        77 |     20371 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5599 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25970 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20371 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     20371 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9166 |      9463 |      9919 |     10047 |     10167 |     11215 |     54125 |     74517 |
|                  jbird                   |      7333 |      7543 |      7583 |      7835 |      8083 |      9047 |     37542 |     90115 |
|                    Δ                     |     -1833 |     -1920 |     -2336 |     -2212 |     -2084 |     -2168 |    -16583 |     15598 |
|              Improvement %               |        20 |        20 |        24 |        22 |        20 |        19 |        31 |     15598 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10833 |     11215 |     11751 |     11919 |     12047 |     13919 |     55875 |     74517 |
|                  jbird                   |      8958 |      9215 |      9295 |      9583 |      9879 |     11631 |     32208 |     90115 |
|                    Δ                     |     -1875 |     -2000 |     -2456 |     -2336 |     -2168 |     -2288 |    -23667 |     15598 |
|              Improvement %               |        17 |        18 |        21 |        20 |        18 |        16 |        42 |     15598 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       109 |       106 |       101 |       100 |        98 |        89 |        18 |     74517 |
|                  jbird                   |       136 |       133 |       132 |       128 |       124 |       111 |        27 |     90115 |
|                    Δ                     |        27 |        27 |        31 |        28 |        26 |        22 |         9 |     15598 |
|              Improvement %               |        25 |        25 |        31 |        28 |        27 |        25 |        50 |     15598 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     74517 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     90115 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     15598 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     15598 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74517 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90115 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15598 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15598 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74517 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90115 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15598 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15598 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     74517 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90115 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     15598 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     15598 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     74517 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     90115 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     15598 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     15598 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       280 |     74517 |
|                  jbird                   |       204 |       204 |       204 |       204 |       204 |       209 |       227 |     90115 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -44 |       -53 |     15598 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        17 |        19 |     15598 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     74517 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90115 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     15598 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     15598 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1498 |      1539 |      1575 |      1599 |      1619 |      1660 |      1742 |       635 |
|                  jbird                   |       625 |       649 |       659 |       672 |       686 |       717 |       800 |      1502 |
|                    Δ                     |      -873 |      -890 |      -916 |      -927 |      -933 |      -943 |      -942 |       867 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        57 |        54 |       867 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1500 |      1542 |      1576 |      1599 |      1618 |      1664 |      1745 |       635 |
|                  jbird                   |       627 |       651 |       661 |       674 |       687 |       718 |       803 |      1502 |
|                    Δ                     |      -873 |      -891 |      -915 |      -925 |      -931 |      -946 |      -942 |       867 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        57 |        54 |       867 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       667 |       650 |       635 |       625 |       618 |       603 |       574 |       635 |
|                  jbird                   |      1599 |      1541 |      1518 |      1488 |      1459 |      1394 |      1250 |      1502 |
|                    Δ                     |       932 |       891 |       883 |       863 |       841 |       791 |       676 |       867 |
|              Improvement %               |       140 |       137 |       139 |       138 |       136 |       131 |       118 |       867 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       635 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1502 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       867 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       867 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       635 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       867 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       867 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       635 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       867 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       867 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       635 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1502 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       867 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       867 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       635 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1502 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       867 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       867 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       635 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1502 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       867 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        55 |        55 |       867 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       635 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1502 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       867 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       867 |

<p>
</details>

