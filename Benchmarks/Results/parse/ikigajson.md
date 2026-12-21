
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
|                ikigajson                 |      1792 |      1871 |      1912 |      1953 |      2000 |      2642 |      3224 |       515 |
|                  jbird                   |       884 |       908 |       923 |       942 |       962 |      1248 |      6754 |      1053 |
|                    Δ                     |      -908 |      -963 |      -989 |     -1011 |     -1038 |     -1394 |      3530 |       538 |
|              Improvement %               |        51 |        51 |        52 |        52 |        52 |        53 |      -109 |       538 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1794 |      1873 |      1914 |      1953 |      2001 |      2646 |      3229 |       515 |
|                  jbird                   |       886 |       910 |       925 |       943 |       961 |      1249 |      1433 |      1053 |
|                    Δ                     |      -908 |      -963 |      -989 |     -1010 |     -1040 |     -1397 |     -1796 |       538 |
|              Improvement %               |        51 |        51 |        52 |        52 |        52 |        53 |        56 |       538 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       558 |       535 |       523 |       512 |       500 |       379 |       310 |       515 |
|                  jbird                   |      1131 |      1101 |      1083 |      1062 |      1040 |       801 |       148 |      1053 |
|                    Δ                     |       573 |       566 |       560 |       550 |       540 |       422 |      -162 |       538 |
|              Improvement %               |       103 |       106 |       107 |       107 |       108 |       111 |       -52 |       538 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        32 |        34 |        34 |        34 |        34 |        34 |        34 |       515 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1053 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       538 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       538 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       515 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       538 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       538 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       515 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       538 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       538 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       515 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1053 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       538 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       538 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       515 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1053 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       538 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       538 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        51 |       515 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1053 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -25 |       538 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        49 |       538 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       515 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1053 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       538 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       538 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1851 |      1929 |      1968 |      2017 |      2064 |      2173 |      8181 |       502 |
|                  jbird                   |       971 |      1001 |      1020 |      1037 |      1054 |      1107 |      6822 |       969 |
|                    Δ                     |      -880 |      -928 |      -948 |      -980 |     -1010 |     -1066 |     -1359 |       467 |
|              Improvement %               |        48 |        48 |        48 |        49 |        49 |        49 |        17 |       467 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1853 |      1930 |      1969 |      2019 |      2066 |      2175 |      2349 |       502 |
|                  jbird                   |       973 |      1003 |      1022 |      1038 |      1053 |      1107 |      1211 |       969 |
|                    Δ                     |      -880 |      -927 |      -947 |      -981 |     -1013 |     -1068 |     -1138 |       467 |
|              Improvement %               |        47 |        48 |        48 |        49 |        49 |        49 |        48 |       467 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       540 |       519 |       508 |       496 |       484 |       460 |       122 |       502 |
|                  jbird                   |      1030 |       999 |       980 |       964 |       949 |       904 |       147 |       969 |
|                    Δ                     |       490 |       480 |       472 |       468 |       465 |       444 |        25 |       467 |
|              Improvement %               |        91 |        92 |        93 |        94 |        96 |        97 |        20 |       467 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        32 |        34 |        34 |        34 |        34 |        34 |        34 |       502 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       969 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       467 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       467 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       502 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       467 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       502 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       467 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       502 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       969 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       467 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       467 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       502 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       969 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       467 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       467 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        52 |       502 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       969 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       467 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        46 |       467 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       502 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       969 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       467 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       467 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       452 |       469 |       482 |       495 |       511 |       543 |      6439 |      2038 |
|                  jbird                   |       224 |       230 |       234 |       239 |       245 |       266 |       407 |      4159 |
|                    Δ                     |      -228 |      -239 |      -248 |      -256 |      -266 |      -277 |     -6032 |      2121 |
|              Improvement %               |        50 |        51 |        51 |        52 |        52 |        51 |        94 |      2121 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       454 |       471 |       484 |       496 |       513 |       544 |       580 |      2038 |
|                  jbird                   |       225 |       231 |       236 |       241 |       247 |       263 |       409 |      4159 |
|                    Δ                     |      -229 |      -240 |      -248 |      -255 |      -266 |      -281 |      -171 |      2121 |
|              Improvement %               |        50 |        51 |        51 |        51 |        52 |        52 |        29 |      2121 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2212 |      2135 |      2075 |      2022 |      1956 |      1844 |       155 |      2038 |
|                  jbird                   |      4472 |      4355 |      4271 |      4191 |      4083 |      3767 |      2457 |      4159 |
|                    Δ                     |      2260 |      2220 |      2196 |      2169 |      2127 |      1923 |      2302 |      2121 |
|              Improvement %               |       102 |       104 |       106 |       107 |       109 |       104 |      1485 |      2121 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2038 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      4159 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2121 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      2121 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2121 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2121 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2038 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2121 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      2121 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2038 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2121 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2121 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12480 |     12485 |     12485 |     12485 |     12501 |     12517 |     12744 |      2038 |
|                  jbird                   |      6430 |      6435 |      6439 |      6439 |      6447 |      6496 |      6612 |      4159 |
|                    Δ                     |     -6050 |     -6050 |     -6046 |     -6046 |     -6054 |     -6021 |     -6132 |      2121 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2121 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2038 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2121 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      2121 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       461 |       479 |       493 |       505 |       520 |       553 |       655 |      2007 |
|                  jbird                   |       249 |       254 |       260 |       265 |       272 |       298 |       347 |      3772 |
|                    Δ                     |      -212 |      -225 |      -233 |      -240 |      -248 |      -255 |      -308 |      1765 |
|              Improvement %               |        46 |        47 |        47 |        48 |        48 |        46 |        47 |      1765 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       462 |       481 |       495 |       507 |       521 |       554 |       657 |      2007 |
|                  jbird                   |       250 |       256 |       262 |       267 |       274 |       298 |       348 |      3772 |
|                    Δ                     |      -212 |      -225 |      -233 |      -240 |      -247 |      -256 |      -309 |      1765 |
|              Improvement %               |        46 |        47 |        47 |        47 |        47 |        46 |        47 |      1765 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2171 |      2087 |      2030 |      1981 |      1925 |      1809 |      1526 |      2007 |
|                  jbird                   |      4020 |      3931 |      3847 |      3775 |      3679 |      3351 |      2884 |      3772 |
|                    Δ                     |      1849 |      1844 |      1817 |      1794 |      1754 |      1542 |      1358 |      1765 |
|              Improvement %               |        85 |        88 |        90 |        91 |        91 |        85 |        89 |      1765 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2007 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3772 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1765 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1765 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2007 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1765 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1765 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2007 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1765 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1765 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2007 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1765 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1765 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2007 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3772 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1765 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1765 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12711 |     12714 |     12714 |     12714 |     12730 |     12747 |     12949 |      2007 |
|                  jbird                   |      6742 |      6750 |      6750 |      6754 |      6762 |      6812 |      6933 |      3772 |
|                    Δ                     |     -5969 |     -5964 |     -5964 |     -5960 |     -5968 |     -5935 |     -6016 |      1765 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        46 |      1765 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2007 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1765 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1765 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       903 |       943 |       970 |       997 |      1031 |      1081 |      1176 |      1023 |
|                  jbird                   |       449 |       463 |       470 |       480 |       490 |       519 |       642 |      2099 |
|                    Δ                     |      -454 |      -480 |      -500 |      -517 |      -541 |      -562 |      -534 |      1076 |
|              Improvement %               |        50 |        51 |        52 |        52 |        52 |        52 |        45 |      1076 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       904 |       945 |       972 |       998 |      1032 |      1079 |      1177 |      1023 |
|                  jbird                   |       451 |       465 |       472 |       482 |       491 |       520 |       643 |      2099 |
|                    Δ                     |      -453 |      -480 |      -500 |      -516 |      -541 |      -559 |      -534 |      1076 |
|              Improvement %               |        50 |        51 |        51 |        52 |        52 |        52 |        45 |      1076 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1108 |      1061 |      1032 |      1003 |       971 |       926 |       851 |      1023 |
|                  jbird                   |      2227 |      2161 |      2129 |      2085 |      2043 |      1927 |      1558 |      2099 |
|                    Δ                     |      1119 |      1100 |      1097 |      1082 |      1072 |      1001 |       707 |      1076 |
|              Improvement %               |       101 |       104 |       106 |       108 |       110 |       108 |        83 |      1076 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1023 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2099 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1076 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1076 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1023 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1076 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1076 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1023 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1076 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1076 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1023 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1076 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1076 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1023 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2099 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      1076 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1076 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1023 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2099 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |      1076 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1076 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1023 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1076 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1076 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       914 |       963 |       985 |      1010 |      1046 |      1112 |      1170 |      1006 |
|                  jbird                   |       490 |       504 |       516 |       525 |       536 |       569 |       667 |      1921 |
|                    Δ                     |      -424 |      -459 |      -469 |      -485 |      -510 |      -543 |      -503 |       915 |
|              Improvement %               |        46 |        48 |        48 |        48 |        49 |        49 |        43 |       915 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       916 |       965 |       986 |      1010 |      1045 |      1114 |      1172 |      1006 |
|                  jbird                   |       491 |       506 |       518 |       527 |       537 |       570 |       669 |      1921 |
|                    Δ                     |      -425 |      -459 |      -468 |      -483 |      -508 |      -544 |      -503 |       915 |
|              Improvement %               |        46 |        48 |        47 |        48 |        49 |        49 |        43 |       915 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1094 |      1039 |      1016 |       991 |       956 |       899 |       855 |      1006 |
|                  jbird                   |      2043 |      1983 |      1939 |      1907 |      1868 |      1757 |      1499 |      1921 |
|                    Δ                     |       949 |       944 |       923 |       916 |       912 |       858 |       644 |       915 |
|              Improvement %               |        87 |        91 |        91 |        92 |        95 |        95 |        75 |       915 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1006 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1921 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       915 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       915 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       915 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       915 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       915 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       915 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1006 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       915 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       915 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1006 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1921 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       915 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       915 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1006 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1921 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -11 |       -12 |       915 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        44 |        46 |       915 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1006 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       915 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       915 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9416 |      9576 |      9708 |      9896 |     10101 |     10199 |     10201 |       103 |
|                  jbird                   |      4492 |      4616 |      4678 |      4735 |      4805 |      4948 |      5039 |       214 |
|                    Δ                     |     -4924 |     -4960 |     -5030 |     -5161 |     -5296 |     -5251 |     -5162 |       111 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        51 |        51 |       111 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9414 |      9568 |      9699 |      9888 |     10101 |     10199 |     10199 |       103 |
|                  jbird                   |      4494 |      4616 |      4678 |      4735 |      4801 |      4948 |      5034 |       214 |
|                    Δ                     |     -4920 |     -4952 |     -5021 |     -5153 |     -5300 |     -5251 |     -5165 |       111 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        51 |        51 |       111 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       106 |       104 |       103 |       101 |        99 |        98 |        98 |       103 |
|                  jbird                   |       223 |       217 |       214 |       211 |       208 |       202 |       198 |       214 |
|                    Δ                     |       117 |       113 |       111 |       110 |       109 |       104 |       100 |       111 |
|              Improvement %               |       110 |       109 |       108 |       109 |       110 |       106 |       102 |       111 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       103 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       214 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |       111 |
|              Improvement %               |       -13 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       111 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       111 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       111 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       111 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       111 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       214 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       111 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       111 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       103 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       214 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       111 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       111 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       249 |       249 |       249 |       249 |       249 |       249 |       250 |       103 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       129 |       214 |
|                    Δ                     |      -121 |      -121 |      -121 |      -121 |      -121 |      -120 |      -121 |       111 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        48 |        48 |       111 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       214 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       111 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       111 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9532 |      9773 |      9888 |     10134 |     10289 |     10519 |     10559 |       101 |
|                  jbird                   |      4920 |      5071 |      5124 |      5181 |      5243 |      5394 |      5533 |       195 |
|                    Δ                     |     -4612 |     -4702 |     -4764 |     -4953 |     -5046 |     -5125 |     -5026 |        94 |
|              Improvement %               |        48 |        48 |        48 |        49 |        49 |        49 |        48 |        94 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9530 |      9765 |      9888 |     10134 |     10289 |     10527 |     10556 |       101 |
|                  jbird                   |      4921 |      5071 |      5124 |      5181 |      5247 |      5399 |      5535 |       195 |
|                    Δ                     |     -4609 |     -4694 |     -4764 |     -4953 |     -5042 |     -5128 |     -5021 |        94 |
|              Improvement %               |        48 |        48 |        48 |        49 |        49 |        49 |        48 |        94 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       105 |       102 |       101 |        99 |        97 |        95 |        95 |       101 |
|                  jbird                   |       203 |       197 |       195 |       193 |       191 |       185 |       181 |       195 |
|                    Δ                     |        98 |        95 |        94 |        94 |        94 |        90 |        86 |        94 |
|              Improvement %               |        93 |        93 |        93 |        95 |        97 |        95 |        91 |        94 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       101 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |        94 |
|              Improvement %               |       -13 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        94 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       101 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       101 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       101 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       195 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        94 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        94 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       101 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       195 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        94 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        94 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       254 |       254 |       254 |       254 |       254 |       254 |       255 |       101 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |      -120 |      -120 |      -120 |      -119 |      -119 |      -118 |      -119 |        94 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        47 |        94 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       101 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       195 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        94 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        94 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       112 |       117 |       121 |       124 |       129 |       148 |       263 |      7964 |
|                  jbird                   |        58 |        59 |        60 |        62 |        64 |        78 |       147 |     15523 |
|                    Δ                     |       -54 |       -58 |       -61 |       -62 |       -65 |       -70 |      -116 |      7559 |
|              Improvement %               |        48 |        50 |        50 |        50 |        50 |        47 |        44 |      7559 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       114 |       119 |       123 |       126 |       131 |       146 |       265 |      7964 |
|                  jbird                   |        59 |        60 |        61 |        64 |        66 |        79 |       154 |     15523 |
|                    Δ                     |       -55 |       -59 |       -62 |       -62 |       -65 |       -67 |      -111 |      7559 |
|              Improvement %               |        48 |        50 |        50 |        49 |        50 |        46 |        42 |      7559 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8892 |      8527 |      8255 |      8035 |      7747 |      6755 |      3799 |      7964 |
|                  jbird                   |     17391 |     17007 |     16783 |     16079 |     15679 |     12751 |      6784 |     15523 |
|                    Δ                     |      8499 |      8480 |      8528 |      8044 |      7932 |      5996 |      2985 |      7559 |
|              Improvement %               |        96 |        99 |       103 |       100 |       102 |        89 |        79 |      7559 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7964 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15523 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7559 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7559 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7964 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7559 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7559 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7964 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7559 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7559 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7964 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7559 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7559 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7964 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15523 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      7559 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      7559 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3114 |      3115 |      3115 |      3115 |      3115 |      3133 |      3170 |      7964 |
|                  jbird                   |      1628 |      1629 |      1630 |      1631 |      1631 |      1649 |      1686 |     15523 |
|                    Δ                     |     -1486 |     -1486 |     -1485 |     -1484 |     -1484 |     -1484 |     -1484 |      7559 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        47 |        47 |      7559 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7964 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7559 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7559 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       119 |       124 |       127 |       134 |       152 |       272 |      7801 |
|                  jbird                   |        62 |        64 |        65 |        68 |        69 |        85 |       106 |     14287 |
|                    Δ                     |       -53 |       -55 |       -59 |       -59 |       -65 |       -67 |      -166 |      6486 |
|              Improvement %               |        46 |        46 |        48 |        46 |        49 |        44 |        61 |      6486 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       116 |       120 |       125 |       129 |       136 |       151 |       274 |      7801 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        86 |       102 |     14287 |
|                    Δ                     |       -52 |       -54 |       -58 |       -60 |       -65 |       -65 |      -172 |      6486 |
|              Improvement %               |        45 |        45 |        46 |        47 |        48 |        43 |        63 |      6486 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8715 |      8439 |      8091 |      7863 |      7495 |      6603 |      3674 |      7801 |
|                  jbird                   |     16064 |     15559 |     15375 |     14783 |     14415 |     11751 |      9449 |     14287 |
|                    Δ                     |      7349 |      7120 |      7284 |      6920 |      6920 |      5148 |      5775 |      6486 |
|              Improvement %               |        84 |        84 |        90 |        88 |        92 |        78 |       157 |      6486 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7801 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14287 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6486 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6486 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7801 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6486 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6486 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7801 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6486 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6486 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7801 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6486 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6486 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7801 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14287 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6486 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6486 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3171 |      3172 |      3172 |      3172 |      3172 |      3189 |      3226 |      7801 |
|                  jbird                   |      1706 |      1707 |      1708 |      1709 |      1709 |      1727 |      1762 |     14287 |
|                    Δ                     |     -1465 |     -1465 |     -1464 |     -1463 |     -1463 |     -1462 |     -1464 |      6486 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        45 |      6486 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7801 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6486 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6486 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       405 |       430 |       440 |       453 |       472 |       504 |       603 |      2237 |
|                  jbird                   |        57 |        64 |        66 |        69 |        71 |        84 |       128 |     14197 |
|                    Δ                     |      -348 |      -366 |      -374 |      -384 |      -401 |      -420 |      -475 |     11960 |
|              Improvement %               |        86 |        85 |        85 |        85 |        85 |        83 |        79 |     11960 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       406 |       432 |       442 |       455 |       473 |       504 |       604 |      2237 |
|                  jbird                   |        59 |        66 |        68 |        71 |        73 |        85 |       132 |     14197 |
|                    Δ                     |      -347 |      -366 |      -374 |      -384 |      -400 |      -419 |      -472 |     11960 |
|              Improvement %               |        85 |        85 |        85 |        84 |        85 |        83 |        78 |     11960 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2471 |      2329 |      2271 |      2207 |      2121 |      1987 |      1659 |      2237 |
|                  jbird                   |     17582 |     15663 |     15047 |     14471 |     14015 |     11847 |      7782 |     14197 |
|                    Δ                     |     15111 |     13334 |     12776 |     12264 |     11894 |      9860 |      6123 |     11960 |
|              Improvement %               |       612 |       573 |       563 |       556 |       561 |       496 |       369 |     11960 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2237 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11960 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11960 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11960 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11960 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11960 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11960 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2237 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11960 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11960 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2237 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14197 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     11960 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     11960 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13322 |     13328 |     13328 |     13328 |     13337 |     13353 |     13455 |      2237 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2237 |     14197 |
|                    Δ                     |    -11368 |    -11373 |    -11373 |    -11373 |    -11382 |    -11383 |    -11218 |     11960 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        83 |     11960 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2237 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11960 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11960 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9211 |      9396 |      9699 |     10084 |     10371 |     10797 |     10975 |       103 |
|                  jbird                   |      3199 |      3351 |      3404 |      3459 |      3508 |      3672 |      3716 |       293 |
|                    Δ                     |     -6012 |     -6045 |     -6295 |     -6625 |     -6863 |     -7125 |     -7259 |       190 |
|              Improvement %               |        65 |        64 |        65 |        66 |        66 |        66 |        66 |       190 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9210 |      9396 |      9691 |     10084 |     10371 |     10781 |     10975 |       103 |
|                  jbird                   |      3201 |      3353 |      3402 |      3455 |      3506 |      3678 |      3719 |       293 |
|                    Δ                     |     -6009 |     -6043 |     -6289 |     -6629 |     -6865 |     -7103 |     -7256 |       190 |
|              Improvement %               |        65 |        64 |        65 |        66 |        66 |        66 |        66 |       190 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       109 |       106 |       103 |        99 |        96 |        93 |        91 |       103 |
|                  jbird                   |       313 |       299 |       294 |       289 |       285 |       272 |       269 |       293 |
|                    Δ                     |       204 |       193 |       191 |       190 |       189 |       179 |       178 |       190 |
|              Improvement %               |       187 |       182 |       185 |       192 |       197 |       192 |       196 |       190 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       103 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       293 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       190 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       190 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       190 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       190 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       190 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       190 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       293 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       190 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       190 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       103 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       293 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       190 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       190 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       280 |       280 |       280 |       280 |       280 |       281 |       103 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       293 |
|                    Δ                     |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |       190 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |       190 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       293 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       190 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       190 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        36 |        38 |        39 |        40 |        55 |       117 |     23909 |
|                  jbird                   |        20 |        21 |        21 |        21 |        22 |        30 |        63 |     40619 |
|                    Δ                     |       -15 |       -15 |       -17 |       -18 |       -18 |       -25 |       -54 |     16710 |
|              Improvement %               |        43 |        42 |        45 |        46 |        45 |        45 |        46 |     16710 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        39 |        41 |        42 |        56 |       119 |     23909 |
|                  jbird                   |        22 |        22 |        22 |        23 |        24 |        33 |        71 |     40619 |
|                    Δ                     |       -15 |       -16 |       -17 |       -18 |       -18 |       -23 |       -48 |     16710 |
|              Improvement %               |        41 |        42 |        44 |        44 |        43 |        41 |        40 |     16710 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        28 |        27 |        26 |        25 |        18 |         9 |     23909 |
|                  jbird                   |        50 |        49 |        49 |        47 |        45 |        33 |        16 |     40619 |
|                    Δ                     |        22 |        21 |        22 |        21 |        20 |        15 |         7 |     16710 |
|              Improvement %               |        79 |        75 |        81 |        81 |        80 |        83 |        78 |     16710 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     23909 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40619 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16710 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16710 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23909 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16710 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16710 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23909 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16710 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16710 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23909 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16710 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16710 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     23909 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40619 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     16710 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     16710 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1177 |      1178 |      1178 |      1178 |      1178 |      1184 |      1226 |     23909 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       602 |     40619 |
|                    Δ                     |      -620 |      -620 |      -620 |      -619 |      -619 |      -616 |      -624 |     16710 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        52 |        51 |     16710 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23909 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16710 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16710 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       287 |       300 |       308 |       319 |       328 |       352 |       514 |      3185 |
|                  jbird                   |        49 |        52 |        54 |        55 |        57 |        69 |       134 |     17459 |
|                    Δ                     |      -238 |      -248 |      -254 |      -264 |      -271 |      -283 |      -380 |     14274 |
|              Improvement %               |        83 |        83 |        82 |        83 |        83 |        80 |        74 |     14274 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       288 |       302 |       310 |       321 |       329 |       352 |       516 |      3185 |
|                  jbird                   |        51 |        54 |        55 |        57 |        58 |        70 |       136 |     17459 |
|                    Δ                     |      -237 |      -248 |      -255 |      -264 |      -271 |      -282 |      -380 |     14274 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        80 |        74 |     14274 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3487 |      3335 |      3243 |      3139 |      3047 |      2843 |      1946 |      3185 |
|                  jbird                   |     20391 |     19231 |     18687 |     18223 |     17711 |     14471 |      7477 |     17459 |
|                    Δ                     |     16904 |     15896 |     15444 |     15084 |     14664 |     11628 |      5531 |     14274 |
|              Improvement %               |       485 |       477 |       476 |       481 |       481 |       409 |       284 |     14274 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3185 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14274 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14274 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3185 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14274 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14274 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3185 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14274 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14274 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3185 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     14274 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     14274 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3185 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17459 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     14274 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     14274 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8337 |      8339 |      8339 |      8339 |      8344 |      8364 |      8429 |      3185 |
|                  jbird                   |      1561 |      1562 |      1562 |      1562 |      1562 |      1574 |      1773 |     17459 |
|                    Δ                     |     -6776 |     -6777 |     -6777 |     -6777 |     -6782 |     -6790 |     -6656 |     14274 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        79 |     14274 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3185 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     14274 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     14274 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       165 |       170 |       174 |       179 |       186 |       208 |       326 |      5561 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        87 |     26403 |
|                    Δ                     |      -133 |      -137 |      -140 |      -144 |      -150 |      -162 |      -239 |     20842 |
|              Improvement %               |        81 |        81 |        80 |        80 |        81 |        78 |        73 |     20842 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       167 |       172 |       176 |       181 |       189 |       207 |       327 |      5561 |
|                  jbird                   |        34 |        35 |        35 |        37 |        38 |        48 |        90 |     26403 |
|                    Δ                     |      -133 |      -137 |      -141 |      -144 |      -151 |      -159 |      -237 |     20842 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        77 |        72 |     20842 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6051 |      5887 |      5743 |      5583 |      5375 |      4815 |      3072 |      5561 |
|                  jbird                   |     31128 |     30383 |     29631 |     28383 |     27631 |     21663 |     11538 |     26403 |
|                    Δ                     |     25077 |     24496 |     23888 |     22800 |     22256 |     16848 |      8466 |     20842 |
|              Improvement %               |       414 |       416 |       416 |       408 |       414 |       350 |       276 |     20842 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      5561 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     26403 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20842 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20842 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5561 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20842 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20842 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5561 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20842 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20842 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5561 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20842 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     20842 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5561 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26403 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     20842 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     20842 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4323 |      4325 |      4325 |      4325 |      4329 |      4346 |      4380 |      5561 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       952 |      1017 |     26403 |
|                    Δ                     |     -3376 |     -3378 |     -3378 |     -3378 |     -3382 |     -3394 |     -3363 |     20842 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        77 |     20842 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5561 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20842 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     20842 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9333 |      9631 |      9919 |     10255 |     10503 |     13127 |     45833 |     73345 |
|                  jbird                   |      7292 |      7543 |      7627 |      7875 |      8083 |     10047 |     43750 |     89326 |
|                    Δ                     |     -2041 |     -2088 |     -2292 |     -2380 |     -2420 |     -3080 |     -2083 |     15981 |
|              Improvement %               |        22 |        22 |        23 |        23 |        23 |        23 |         5 |     15981 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     11041 |     11423 |     11711 |     12127 |     12423 |     15919 |     72083 |     73345 |
|                  jbird                   |      8958 |      9215 |      9335 |      9631 |      9879 |     12503 |     40292 |     89326 |
|                    Δ                     |     -2083 |     -2208 |     -2376 |     -2496 |     -2544 |     -3416 |    -31791 |     15981 |
|              Improvement %               |        19 |        19 |        20 |        21 |        20 |        21 |        44 |     15981 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       107 |       104 |       101 |        98 |        95 |        76 |        22 |     73345 |
|                  jbird                   |       137 |       133 |       131 |       127 |       124 |       100 |        23 |     89326 |
|                    Δ                     |        30 |        29 |        30 |        29 |        29 |        24 |         1 |     15981 |
|              Improvement %               |        28 |        28 |        30 |        30 |        31 |        32 |         5 |     15981 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     73345 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     89326 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15981 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15981 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     73345 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15981 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15981 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     73345 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15981 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15981 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     73345 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     15981 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     15981 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     73345 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89326 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     15981 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     15981 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       288 |     73345 |
|                  jbird                   |       203 |       203 |       204 |       204 |       204 |       208 |       244 |     89326 |
|                    Δ                     |       -50 |       -50 |       -49 |       -49 |       -49 |       -45 |       -44 |     15981 |
|              Improvement %               |        20 |        20 |        19 |        19 |        19 |        18 |        15 |     15981 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     73345 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     15981 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     15981 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1496 |      1567 |      1610 |      1657 |      1710 |      1808 |      1946 |       616 |
|                  jbird                   |       629 |       644 |       655 |       670 |       687 |       735 |       836 |      1506 |
|                    Δ                     |      -867 |      -923 |      -955 |      -987 |     -1023 |     -1073 |     -1110 |       890 |
|              Improvement %               |        58 |        59 |        59 |        60 |        60 |        59 |        57 |       890 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1498 |      1568 |      1611 |      1658 |      1711 |      1814 |      1949 |       616 |
|                  jbird                   |       630 |       646 |       657 |       671 |       688 |       737 |       839 |      1506 |
|                    Δ                     |      -868 |      -922 |      -954 |      -987 |     -1023 |     -1077 |     -1110 |       890 |
|              Improvement %               |        58 |        59 |        59 |        60 |        60 |        59 |        57 |       890 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       669 |       638 |       621 |       604 |       585 |       553 |       514 |       616 |
|                  jbird                   |      1591 |      1554 |      1527 |      1494 |      1457 |      1361 |      1197 |      1506 |
|                    Δ                     |       922 |       916 |       906 |       890 |       872 |       808 |       683 |       890 |
|              Improvement %               |       138 |       144 |       146 |       147 |       149 |       146 |       133 |       890 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       616 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1506 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       616 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       616 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       616 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       890 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       890 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       616 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1506 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       890 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       890 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       616 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1506 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       890 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        55 |        55 |       890 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       616 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       890 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       890 |

<p>
</details>

