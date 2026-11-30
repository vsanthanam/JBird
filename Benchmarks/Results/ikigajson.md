
## Comparing results between 'ikigajson' and 'jbird'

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
|                ikigajson                 |      1809 |      1908 |      1949 |      1979 |      2009 |      2253 |      2639 |       511 |
|                  jbird                   |       901 |       952 |       975 |       992 |      1013 |      1117 |      1296 |      1019 |
|                    Δ                     |      -908 |      -956 |      -974 |      -987 |      -996 |     -1136 |     -1343 |       508 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        51 |       508 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1811 |      1911 |      1949 |      1979 |      2010 |      2253 |      2640 |       511 |
|                  jbird                   |       902 |       954 |       976 |       993 |      1012 |      1104 |      1292 |      1019 |
|                    Δ                     |      -909 |      -957 |      -973 |      -986 |      -998 |     -1149 |     -1348 |       508 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        51 |        51 |       508 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       553 |       524 |       513 |       505 |       498 |       444 |       379 |       511 |
|                  jbird                   |      1110 |      1050 |      1026 |      1008 |       988 |       895 |       772 |      1019 |
|                    Δ                     |       557 |       526 |       513 |       503 |       490 |       451 |       393 |       508 |
|              Improvement %               |       101 |       100 |       100 |       100 |        98 |       102 |       104 |       508 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       511 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1019 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       511 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       511 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       511 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1019 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       508 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       508 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       511 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1019 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       508 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       508 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       511 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1019 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       508 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       508 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       511 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1019 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       508 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       508 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1876 |      1969 |      2015 |      2057 |      2081 |      2120 |      2166 |       496 |
|                  jbird                   |       993 |      1054 |      1074 |      1091 |      1106 |      1141 |      1191 |       929 |
|                    Δ                     |      -883 |      -915 |      -941 |      -966 |      -975 |      -979 |      -975 |       433 |
|              Improvement %               |        47 |        46 |        47 |        47 |        47 |        46 |        45 |       433 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1878 |      1967 |      2012 |      2060 |      2082 |      2124 |      2154 |       496 |
|                  jbird                   |       995 |      1055 |      1076 |      1092 |      1106 |      1137 |      1171 |       929 |
|                    Δ                     |      -883 |      -912 |      -936 |      -968 |      -976 |      -987 |      -983 |       433 |
|              Improvement %               |        47 |        46 |        47 |        47 |        47 |        46 |        46 |       433 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       533 |       508 |       496 |       486 |       481 |       472 |       462 |       496 |
|                  jbird                   |      1007 |       949 |       931 |       917 |       904 |       877 |       839 |       929 |
|                    Δ                     |       474 |       441 |       435 |       431 |       423 |       405 |       377 |       433 |
|              Improvement %               |        89 |        87 |        88 |        89 |        88 |        86 |        82 |       433 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       496 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       929 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       496 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       496 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       496 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       929 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       433 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       433 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       496 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       929 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       433 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       433 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       496 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       929 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -23 |       433 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        45 |       433 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       496 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       929 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       433 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       433 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       450 |       474 |       487 |       496 |       506 |       532 |       585 |      2041 |
|                  jbird                   |       229 |       243 |       251 |       256 |       264 |       283 |       343 |      3929 |
|                    Δ                     |      -221 |      -231 |      -236 |      -240 |      -242 |      -249 |      -242 |      1888 |
|              Improvement %               |        49 |        49 |        48 |        48 |        48 |        47 |        41 |      1888 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       452 |       476 |       488 |       498 |       507 |       531 |       561 |      2041 |
|                  jbird                   |       231 |       245 |       253 |       258 |       265 |       282 |       322 |      3929 |
|                    Δ                     |      -221 |      -231 |      -235 |      -240 |      -242 |      -249 |      -239 |      1888 |
|              Improvement %               |        49 |        49 |        48 |        48 |        48 |        47 |        43 |      1888 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2222 |      2111 |      2055 |      2016 |      1975 |      1880 |      1710 |      2041 |
|                  jbird                   |      4364 |      4111 |      3989 |      3903 |      3789 |      3531 |      2912 |      3929 |
|                    Δ                     |      2142 |      2000 |      1934 |      1887 |      1814 |      1651 |      1202 |      1888 |
|              Improvement %               |        96 |        95 |        94 |        94 |        92 |        88 |        70 |      1888 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2041 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3929 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1888 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1888 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2041 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1888 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1888 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2041 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1888 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1888 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2041 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3929 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1888 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1888 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2041 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3929 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1888 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1888 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12449 |     12452 |     12452 |     12460 |     12468 |     12493 |     12672 |      2041 |
|                  jbird                   |      6463 |      6463 |      6468 |      6468 |      6480 |      6525 |      6642 |      3929 |
|                    Δ                     |     -5986 |     -5989 |     -5984 |     -5992 |     -5988 |     -5968 |     -6030 |      1888 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1888 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2041 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3929 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1888 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1888 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       464 |       485 |       499 |       509 |       518 |       541 |       604 |      1992 |
|                  jbird                   |       250 |       266 |       275 |       281 |       289 |       306 |       450 |      3588 |
|                    Δ                     |      -214 |      -219 |      -224 |      -228 |      -229 |      -235 |      -154 |      1596 |
|              Improvement %               |        46 |        45 |        45 |        45 |        44 |        43 |        25 |      1596 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       465 |       487 |       501 |       510 |       519 |       541 |       606 |      1992 |
|                  jbird                   |       252 |       268 |       277 |       283 |       290 |       306 |       452 |      3588 |
|                    Δ                     |      -213 |      -219 |      -224 |      -227 |      -229 |      -235 |      -154 |      1596 |
|              Improvement %               |        46 |        45 |        45 |        45 |        44 |        43 |        25 |      1596 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2157 |      2061 |      2003 |      1966 |      1932 |      1849 |      1655 |      1992 |
|                  jbird                   |      4003 |      3759 |      3639 |      3561 |      3463 |      3267 |      2221 |      3588 |
|                    Δ                     |      1846 |      1698 |      1636 |      1595 |      1531 |      1418 |       566 |      1596 |
|              Improvement %               |        86 |        82 |        82 |        81 |        79 |        77 |        34 |      1596 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      1992 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3588 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1596 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1596 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1992 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3588 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1596 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1596 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1992 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3588 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1596 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1596 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1992 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3588 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1596 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1596 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      1992 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3588 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1596 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1596 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12680 |     12681 |     12681 |     12689 |     12698 |     12722 |     12908 |      1992 |
|                  jbird                   |      6775 |      6779 |      6779 |      6783 |      6795 |      6840 |      6947 |      3588 |
|                    Δ                     |     -5905 |     -5902 |     -5902 |     -5906 |     -5903 |     -5882 |     -5961 |      1596 |
|              Improvement %               |        47 |        47 |        47 |        47 |        46 |        46 |        46 |      1596 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1992 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3588 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1596 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1596 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       898 |       955 |       976 |       997 |      1022 |      1066 |      1141 |      1018 |
|                  jbird                   |       447 |       481 |       491 |       503 |       517 |       540 |       707 |      2012 |
|                    Δ                     |      -451 |      -474 |      -485 |      -494 |      -505 |      -526 |      -434 |       994 |
|              Improvement %               |        50 |        50 |        50 |        50 |        49 |        49 |        38 |       994 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       900 |       956 |       977 |       997 |      1023 |      1069 |      1168 |      1018 |
|                  jbird                   |       449 |       483 |       493 |       504 |       517 |       541 |       689 |      2012 |
|                    Δ                     |      -451 |      -473 |      -484 |      -493 |      -506 |      -528 |      -479 |       994 |
|              Improvement %               |        50 |        49 |        50 |        49 |        49 |        49 |        41 |       994 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1113 |      1047 |      1025 |      1003 |       979 |       939 |       876 |      1018 |
|                  jbird                   |      2235 |      2079 |      2036 |      1988 |      1937 |      1852 |      1414 |      2012 |
|                    Δ                     |      1122 |      1032 |      1011 |       985 |       958 |       913 |       538 |       994 |
|              Improvement %               |       101 |        99 |        99 |        98 |        98 |        97 |        61 |       994 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1018 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2012 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1018 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2012 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1018 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2012 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1018 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2012 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       994 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       994 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1018 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2012 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       994 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       994 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1018 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2012 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       994 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       994 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1018 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2012 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       994 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       994 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       921 |       966 |       990 |      1006 |      1022 |      1058 |      1115 |      1009 |
|                  jbird                   |       491 |       521 |       533 |       545 |       557 |       584 |       666 |      1860 |
|                    Δ                     |      -430 |      -445 |      -457 |      -461 |      -465 |      -474 |      -449 |       851 |
|              Improvement %               |        47 |        46 |        46 |        46 |        45 |        45 |        40 |       851 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       922 |       967 |       991 |      1007 |      1022 |      1054 |      1119 |      1009 |
|                  jbird                   |       493 |       523 |       535 |       546 |       557 |       584 |       668 |      1860 |
|                    Δ                     |      -429 |      -444 |      -456 |      -461 |      -465 |      -470 |      -451 |       851 |
|              Improvement %               |        47 |        46 |        46 |        46 |        45 |        45 |        40 |       851 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1086 |      1035 |      1010 |       994 |       979 |       946 |       897 |      1009 |
|                  jbird                   |      2035 |      1920 |      1877 |      1836 |      1795 |      1713 |      1502 |      1860 |
|                    Δ                     |       949 |       885 |       867 |       842 |       816 |       767 |       605 |       851 |
|              Improvement %               |        87 |        86 |        86 |        85 |        83 |        81 |        67 |       851 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1009 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1860 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1009 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1860 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1009 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1860 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1009 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1860 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       851 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       851 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1009 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1860 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       851 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       851 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1009 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1860 |
|                    Δ                     |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -12 |       851 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        46 |       851 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1009 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1860 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       851 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       851 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9272 |      9503 |      9568 |      9658 |      9806 |      9921 |      9968 |       105 |
|                  jbird                   |      4664 |      4796 |      4858 |      4919 |      4956 |      5054 |      5125 |       206 |
|                    Δ                     |     -4608 |     -4707 |     -4710 |     -4739 |     -4850 |     -4867 |     -4843 |       101 |
|              Improvement %               |        50 |        50 |        49 |        49 |        49 |        49 |        49 |       101 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9266 |      9495 |      9568 |      9650 |      9789 |      9921 |      9963 |       105 |
|                  jbird                   |      4661 |      4796 |      4854 |      4911 |      4956 |      5050 |      5086 |       206 |
|                    Δ                     |     -4605 |     -4699 |     -4714 |     -4739 |     -4833 |     -4871 |     -4877 |       101 |
|              Improvement %               |        50 |        49 |        49 |        49 |        49 |        49 |        49 |       101 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       108 |       105 |       105 |       104 |       102 |       101 |       100 |       105 |
|                  jbird                   |       214 |       209 |       206 |       203 |       202 |       198 |       195 |       206 |
|                    Δ                     |       106 |       104 |       101 |        99 |       100 |        97 |        95 |       101 |
|              Improvement %               |        98 |        99 |        96 |        95 |        98 |        96 |        95 |       101 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       105 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       206 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |       101 |
|              Improvement %               |       -13 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       101 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       101 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       101 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       101 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       101 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       206 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       101 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       101 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       105 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       206 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       101 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       101 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       248 |       249 |       249 |       249 |       249 |       249 |       249 |       105 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       130 |       206 |
|                    Δ                     |      -119 |      -120 |      -120 |      -120 |      -120 |      -119 |      -119 |       101 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       101 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       206 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       101 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       101 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9616 |      9830 |      9937 |     10019 |     10117 |     10191 |     10206 |       101 |
|                  jbird                   |      5135 |      5415 |      5599 |      5865 |      6210 |      6717 |      6776 |       176 |
|                    Δ                     |     -4481 |     -4415 |     -4338 |     -4154 |     -3907 |     -3474 |     -3430 |        75 |
|              Improvement %               |        47 |        45 |        44 |        41 |        39 |        34 |        34 |        75 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9624 |      9822 |      9929 |     10011 |     10109 |     10183 |     10214 |       101 |
|                  jbird                   |      5137 |      5407 |      5591 |      5857 |      6201 |      6726 |      6759 |       176 |
|                    Δ                     |     -4487 |     -4415 |     -4338 |     -4154 |     -3908 |     -3457 |     -3455 |        75 |
|              Improvement %               |        47 |        45 |        44 |        41 |        39 |        34 |        34 |        75 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       104 |       102 |       101 |       100 |        99 |        98 |        98 |       101 |
|                  jbird                   |       195 |       185 |       178 |       170 |       161 |       149 |       148 |       176 |
|                    Δ                     |        91 |        83 |        77 |        70 |        62 |        51 |        50 |        75 |
|              Improvement %               |        88 |        81 |        76 |        70 |        63 |        52 |        51 |        75 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       101 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       176 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |        75 |
|              Improvement %               |       -13 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        75 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       101 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        75 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        75 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       101 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        75 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        75 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       101 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       176 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        75 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        75 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       101 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       176 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        75 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        75 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       254 |       101 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       176 |
|                    Δ                     |      -118 |      -118 |      -118 |      -118 |      -118 |      -117 |      -118 |        75 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |        75 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       101 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       176 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        75 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        75 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       117 |       122 |       124 |       129 |       146 |       196 |      7963 |
|                  jbird                   |        58 |        61 |        63 |        64 |        67 |        81 |       157 |     14950 |
|                    Δ                     |       -55 |       -56 |       -59 |       -60 |       -62 |       -65 |       -39 |      6987 |
|              Improvement %               |        49 |        48 |        48 |        48 |        48 |        45 |        20 |      6987 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       114 |       119 |       123 |       126 |       131 |       143 |       197 |      7963 |
|                  jbird                   |        60 |        62 |        65 |        66 |        69 |        79 |       134 |     14950 |
|                    Δ                     |       -54 |       -57 |       -58 |       -60 |       -62 |       -64 |       -63 |      6987 |
|              Improvement %               |        47 |        48 |        47 |        48 |        47 |        45 |        32 |      6987 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8872 |      8551 |      8231 |      8051 |      7739 |      6843 |      5114 |      7963 |
|                  jbird                   |     17217 |     16495 |     15895 |     15607 |     14911 |     12431 |      6376 |     14950 |
|                    Δ                     |      8345 |      7944 |      7664 |      7556 |      7172 |      5588 |      1262 |      6987 |
|              Improvement %               |        94 |        93 |        93 |        94 |        93 |        82 |        25 |      6987 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      7963 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14950 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6987 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6987 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7963 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14950 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6987 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6987 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7963 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14950 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6987 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6987 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7963 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14950 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6987 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6987 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7963 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14950 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6987 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6987 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3107 |      3107 |      3107 |      3107 |      3111 |      3125 |      3160 |      7963 |
|                  jbird                   |      1637 |      1638 |      1639 |      1639 |      1642 |      1658 |      1690 |     14950 |
|                    Δ                     |     -1470 |     -1469 |     -1468 |     -1468 |     -1469 |     -1467 |     -1470 |      6987 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |      6987 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7963 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14950 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6987 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6987 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       116 |       120 |       125 |       127 |       133 |       148 |       203 |      7768 |
|                  jbird                   |        64 |        67 |        69 |        71 |        74 |        87 |       160 |     13613 |
|                    Δ                     |       -52 |       -53 |       -56 |       -56 |       -59 |       -61 |       -43 |      5845 |
|              Improvement %               |        45 |        44 |        45 |        44 |        44 |        41 |        21 |      5845 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       117 |       121 |       127 |       129 |       135 |       147 |       186 |      7768 |
|                  jbird                   |        65 |        69 |        71 |        72 |        76 |        87 |       162 |     13613 |
|                    Δ                     |       -52 |       -52 |       -56 |       -57 |       -59 |       -60 |       -24 |      5845 |
|              Improvement %               |        44 |        43 |        44 |        44 |        44 |        41 |        13 |      5845 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8646 |      8359 |      8015 |      7851 |      7527 |      6743 |      4935 |      7768 |
|                  jbird                   |     15727 |     14967 |     14423 |     14191 |     13503 |     11455 |      6250 |     13613 |
|                    Δ                     |      7081 |      6608 |      6408 |      6340 |      5976 |      4712 |      1315 |      5845 |
|              Improvement %               |        82 |        79 |        80 |        81 |        79 |        70 |        27 |      5845 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      7768 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13613 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5845 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5845 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7768 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13613 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5845 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5845 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7768 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13613 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5845 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5845 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7768 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13613 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5845 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5845 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7768 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13613 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      5845 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      5845 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3163 |      3164 |      3164 |      3164 |      3168 |      3185 |      3211 |      7768 |
|                  jbird                   |      1716 |      1716 |      1716 |      1717 |      1721 |      1738 |      1775 |     13613 |
|                    Δ                     |     -1447 |     -1448 |     -1448 |     -1447 |     -1447 |     -1447 |     -1436 |      5845 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        45 |        45 |      5845 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7768 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13613 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5845 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5845 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       401 |       444 |       456 |       466 |       478 |       506 |       592 |      2175 |
|                  jbird                   |        60 |        65 |        69 |        72 |        76 |        88 |       173 |     13674 |
|                    Δ                     |      -341 |      -379 |      -387 |      -394 |      -402 |      -418 |      -419 |     11499 |
|              Improvement %               |        85 |        85 |        85 |        85 |        84 |        83 |        71 |     11499 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       403 |       445 |       457 |       468 |       479 |       507 |       553 |      2175 |
|                  jbird                   |        61 |        67 |        71 |        74 |        78 |        88 |       175 |     13674 |
|                    Δ                     |      -342 |      -378 |      -386 |      -394 |      -401 |      -419 |      -378 |     11499 |
|              Improvement %               |        85 |        85 |        84 |        84 |        84 |        83 |        68 |     11499 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2491 |      2255 |      2195 |      2145 |      2091 |      1976 |      1690 |      2175 |
|                  jbird                   |     16795 |     15359 |     14511 |     13895 |     13207 |     11431 |      5787 |     13674 |
|                    Δ                     |     14304 |     13104 |     12316 |     11750 |     11116 |      9455 |      4097 |     11499 |
|              Improvement %               |       574 |       581 |       561 |       548 |       532 |       478 |       242 |     11499 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2175 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11499 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11499 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2175 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11499 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11499 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2175 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11499 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11499 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2175 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13674 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11499 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11499 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2175 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13674 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     11499 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     11499 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13312 |     13320 |     13320 |     13320 |     13337 |     13353 |     13448 |      2175 |
|                  jbird                   |      1984 |      1985 |      1985 |      1985 |      1985 |      2000 |      2246 |     13674 |
|                    Δ                     |    -11328 |    -11335 |    -11335 |    -11335 |    -11352 |    -11353 |    -11202 |     11499 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        83 |     11499 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2175 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13674 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11499 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11499 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9182 |      9454 |      9585 |      9740 |      9880 |     10024 |     10024 |       105 |
|                  jbird                   |      3673 |      3871 |      3940 |      4008 |      4069 |      4143 |      4168 |       254 |
|                    Δ                     |     -5509 |     -5583 |     -5645 |     -5732 |     -5811 |     -5881 |     -5856 |       149 |
|              Improvement %               |        60 |        59 |        59 |        59 |        59 |        59 |        58 |       149 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9183 |      9445 |      9568 |      9724 |      9880 |     10011 |     10031 |       105 |
|                  jbird                   |      3669 |      3869 |      3942 |      4008 |      4063 |      4145 |      4174 |       254 |
|                    Δ                     |     -5514 |     -5576 |     -5626 |     -5716 |     -5817 |     -5866 |     -5857 |       149 |
|              Improvement %               |        60 |        59 |        59 |        59 |        59 |        59 |        58 |       149 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       109 |       106 |       104 |       103 |       101 |       100 |       100 |       105 |
|                  jbird                   |       272 |       258 |       254 |       250 |       246 |       241 |       240 |       254 |
|                    Δ                     |       163 |       152 |       150 |       147 |       145 |       141 |       140 |       149 |
|              Improvement %               |       150 |       143 |       144 |       143 |       144 |       141 |       140 |       149 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        37 |        37 |        37 |        37 |        37 |        37 |       105 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       254 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       149 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       149 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       254 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       149 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       149 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       105 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       254 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       149 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       149 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       278 |       278 |       278 |       278 |       278 |       278 |       278 |       105 |
|                  jbird                   |       132 |       132 |       132 |       132 |       132 |       132 |       133 |       254 |
|                    Δ                     |      -146 |      -146 |      -146 |      -146 |      -146 |      -146 |      -145 |       149 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        52 |       149 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       254 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       149 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       149 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        38 |        39 |        40 |        42 |        52 |        69 |     23237 |
|                  jbird                   |        20 |        21 |        22 |        22 |        22 |        31 |        71 |     39664 |
|                    Δ                     |       -15 |       -17 |       -17 |       -18 |       -20 |       -21 |         2 |     16427 |
|              Improvement %               |        43 |        45 |        44 |        45 |        48 |        40 |        -3 |     16427 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        40 |        40 |        42 |        44 |        53 |        68 |     23237 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        33 |        63 |     39664 |
|                    Δ                     |       -15 |       -18 |       -17 |       -18 |       -20 |       -20 |        -5 |     16427 |
|              Improvement %               |        41 |        45 |        42 |        43 |        45 |        38 |         7 |     16427 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        26 |        26 |        25 |        24 |        19 |        14 |     23237 |
|                  jbird                   |        50 |        49 |        46 |        45 |        45 |        32 |        14 |     39664 |
|                    Δ                     |        22 |        23 |        20 |        20 |        21 |        13 |         0 |     16427 |
|              Improvement %               |        79 |        88 |        77 |        80 |        88 |        68 |         0 |     16427 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     23237 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     39664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16427 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16427 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16427 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16427 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16427 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16427 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23237 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39664 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16427 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16427 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     23237 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     39664 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     16427 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     16427 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1171 |      1171 |      1172 |      1172 |      1172 |      1182 |      1213 |     23237 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       595 |     39664 |
|                    Δ                     |      -614 |      -613 |      -614 |      -613 |      -613 |      -614 |      -618 |     16427 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        51 |     16427 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23237 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39664 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16427 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16427 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       288 |       308 |       314 |       323 |       332 |       353 |       465 |      3131 |
|                  jbird                   |        52 |        55 |        57 |        58 |        61 |        73 |       153 |     16467 |
|                    Δ                     |      -236 |      -253 |      -257 |      -265 |      -271 |      -280 |      -312 |     13336 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        79 |        67 |     13336 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       290 |       310 |       316 |       325 |       334 |       350 |       466 |      3131 |
|                  jbird                   |        53 |        56 |        58 |        60 |        63 |        73 |       137 |     16467 |
|                    Δ                     |      -237 |      -254 |      -258 |      -265 |      -271 |      -277 |      -329 |     13336 |
|              Improvement %               |        82 |        82 |        82 |        82 |        81 |        79 |        71 |     13336 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3468 |      3251 |      3183 |      3095 |      3011 |      2835 |      2152 |      3131 |
|                  jbird                   |     19339 |     18335 |     17679 |     17343 |     16495 |     13671 |      6532 |     16467 |
|                    Δ                     |     15871 |     15084 |     14496 |     14248 |     13484 |     10836 |      4380 |     13336 |
|              Improvement %               |       458 |       464 |       455 |       460 |       448 |       382 |       204 |     13336 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      3131 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13336 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13336 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3131 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13336 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13336 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3131 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13336 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13336 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3131 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16467 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13336 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13336 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3131 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16467 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     13336 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     13336 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8331 |      8331 |      8331 |      8335 |      8344 |      8360 |      8415 |      3131 |
|                  jbird                   |      1626 |      1626 |      1626 |      1626 |      1626 |      1642 |      1815 |     16467 |
|                    Δ                     |     -6705 |     -6705 |     -6705 |     -6709 |     -6718 |     -6718 |     -6600 |     13336 |
|              Improvement %               |        80 |        80 |        80 |        80 |        81 |        80 |        78 |     13336 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3131 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16467 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13336 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13336 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       159 |       171 |       178 |       183 |       190 |       206 |       333 |      5491 |
|                  jbird                   |        34 |        35 |        37 |        38 |        40 |        50 |       112 |     24618 |
|                    Δ                     |      -125 |      -136 |      -141 |      -145 |      -150 |      -156 |      -221 |     19127 |
|              Improvement %               |        79 |        80 |        79 |        79 |        79 |        76 |        66 |     19127 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       161 |       173 |       180 |       185 |       192 |       205 |       335 |      5491 |
|                  jbird                   |        36 |        37 |        39 |        39 |        42 |        51 |        93 |     24618 |
|                    Δ                     |      -125 |      -136 |      -141 |      -146 |      -150 |      -154 |      -242 |     19127 |
|              Improvement %               |        78 |        79 |        78 |        79 |        78 |        75 |        72 |     19127 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6294 |      5843 |      5619 |      5459 |      5271 |      4855 |      3002 |      5491 |
|                  jbird                   |     29197 |     28207 |     27103 |     26639 |     25135 |     20047 |      8925 |     24618 |
|                    Δ                     |     22903 |     22364 |     21484 |     21180 |     19864 |     15192 |      5923 |     19127 |
|              Improvement %               |       364 |       383 |       382 |       388 |       377 |       313 |       197 |     19127 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      5491 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24618 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19127 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5491 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24618 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19127 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5491 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24618 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19127 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5491 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24618 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     19127 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     19127 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5491 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24618 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     19127 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     19127 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4321 |      4321 |      4321 |      4321 |      4329 |      4346 |      4379 |      5491 |
|                  jbird                   |      1135 |      1135 |      1136 |      1136 |      1136 |      1145 |      1205 |     24618 |
|                    Δ                     |     -3186 |     -3186 |     -3185 |     -3185 |     -3193 |     -3201 |     -3174 |     19127 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        72 |     19127 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5491 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24618 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     19127 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     19127 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9083 |      9423 |      9879 |     10047 |     10167 |     13503 |     81792 |     74957 |
|                  jbird                   |      7375 |      7711 |      8003 |      8215 |      8335 |     10671 |     59583 |     85560 |
|                    Δ                     |     -1708 |     -1712 |     -1876 |     -1832 |     -1832 |     -2832 |    -22209 |     10603 |
|              Improvement %               |        19 |        18 |        19 |        18 |        18 |        21 |        27 |     10603 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10666 |     11087 |     11671 |     11839 |     12007 |     16847 |     71042 |     74957 |
|                  jbird                   |      9041 |      9463 |      9839 |     10047 |     10255 |     14215 |     64001 |     85560 |
|                    Δ                     |     -1625 |     -1624 |     -1832 |     -1792 |     -1752 |     -2632 |     -7041 |     10603 |
|              Improvement %               |        15 |        15 |        16 |        15 |        15 |        16 |        10 |     10603 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       106 |       101 |       100 |        98 |        74 |        12 |     74957 |
|                  jbird                   |       136 |       130 |       125 |       122 |       120 |        94 |        17 |     85560 |
|                    Δ                     |        26 |        24 |        24 |        22 |        22 |        20 |         5 |     10603 |
|              Improvement %               |        24 |        23 |        24 |        22 |        22 |        27 |        42 |     10603 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     74957 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     85560 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10603 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10603 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74957 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85560 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10603 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10603 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74957 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85560 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10603 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10603 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     74957 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     85560 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10603 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     10603 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     74957 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     85560 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     10603 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10603 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       257 |       283 |     74957 |
|                  jbird                   |       204 |       205 |       205 |       205 |       205 |       209 |       236 |     85560 |
|                    Δ                     |       -49 |       -48 |       -48 |       -48 |       -48 |       -48 |       -47 |     10603 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        17 |     10603 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     74957 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     85560 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10603 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     10603 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1487 |      1553 |      1588 |      1618 |      1638 |      1670 |      1686 |       628 |
|                  jbird                   |       637 |       674 |       688 |       700 |       713 |       741 |       893 |      1445 |
|                    Δ                     |      -850 |      -879 |      -900 |      -918 |      -925 |      -929 |      -793 |       817 |
|              Improvement %               |        57 |        57 |        57 |        57 |        56 |        56 |        47 |       817 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1488 |      1554 |      1589 |      1620 |      1640 |      1668 |      1684 |       628 |
|                  jbird                   |       639 |       676 |       690 |       701 |       713 |       742 |       895 |      1445 |
|                    Δ                     |      -849 |      -878 |      -899 |      -919 |      -927 |      -926 |      -789 |       817 |
|              Improvement %               |        57 |        56 |        57 |        57 |        57 |        56 |        47 |       817 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       673 |       644 |       630 |       618 |       611 |       599 |       593 |       628 |
|                  jbird                   |      1570 |      1484 |      1453 |      1430 |      1404 |      1349 |      1120 |      1445 |
|                    Δ                     |       897 |       840 |       823 |       812 |       793 |       750 |       527 |       817 |
|              Improvement %               |       133 |       130 |       131 |       131 |       130 |       125 |        89 |       817 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |       628 |
|                  jbird                   |        32 |        32 |        33 |        33 |        33 |        33 |        33 |      1445 |
|                    Δ                     |         2 |         0 |         1 |         1 |         1 |         1 |         1 |       817 |
|              Improvement %               |        -7 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |       817 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1445 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1445 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       628 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1445 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       817 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       817 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       628 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1445 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       817 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       817 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       628 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1445 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       817 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        55 |        55 |       817 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       628 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1445 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       817 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       817 |

<p>
</details>

