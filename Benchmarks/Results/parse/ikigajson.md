
## Comparing results between 'ikigajson' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.2.0: Wed Oct 28 21:51:24 PDT 2026; root:xnu-13432.41.4~62/RELEASE_ARM64_T6050
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1782 |      1945 |      2001 |      2103 |      2320 |      3017 |      8827 |       477 |
|                  jbird                   |       889 |       920 |       936 |       954 |       984 |      1219 |      8205 |      1038 |
|                    Δ                     |      -893 |     -1025 |     -1065 |     -1149 |     -1336 |     -1798 |      -622 |       561 |
|              Improvement %               |        50 |        53 |        53 |        55 |        58 |        60 |         7 |       561 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1784 |      1945 |      1996 |      2070 |      2216 |      2699 |      3018 |       477 |
|                  jbird                   |       891 |       922 |       938 |       956 |       982 |      1196 |      1484 |      1038 |
|                    Δ                     |      -893 |     -1023 |     -1058 |     -1114 |     -1234 |     -1503 |     -1534 |       561 |
|              Improvement %               |        50 |        53 |        53 |        54 |        56 |        56 |        51 |       561 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       561 |       514 |       500 |       476 |       431 |       332 |       113 |       477 |
|                  jbird                   |      1125 |      1088 |      1068 |      1048 |      1017 |       821 |       122 |      1038 |
|                    Δ                     |       564 |       574 |       568 |       572 |       586 |       489 |         9 |       561 |
|              Improvement %               |       101 |       112 |       114 |       120 |       136 |       147 |         8 |       561 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        32 |        37 |        37 |        38 |        38 |        38 |        38 |       477 |
|                  jbird                   |        33 |        33 |        34 |        34 |        34 |        34 |        34 |      1038 |
|                    Δ                     |         1 |        -4 |        -3 |        -4 |        -4 |        -4 |        -4 |       561 |
|              Improvement %               |        -3 |        11 |         8 |        11 |        11 |        11 |        11 |       561 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       477 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       477 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       477 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1038 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       561 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       561 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       477 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1038 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       561 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       561 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        51 |       477 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1038 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -25 |       561 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        49 |       561 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       477 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1038 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       561 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       561 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1808 |      1882 |      1921 |      1966 |      2009 |      2101 |     15136 |       510 |
|                  jbird                   |       963 |       987 |       997 |      1017 |      1039 |      1106 |      1232 |       985 |
|                    Δ                     |      -845 |      -895 |      -924 |      -949 |      -970 |      -995 |    -13904 |       475 |
|              Improvement %               |        47 |        48 |        48 |        48 |        48 |        47 |        92 |       475 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1810 |      1884 |      1923 |      1965 |      2011 |      2097 |      2381 |       510 |
|                  jbird                   |       965 |       989 |       998 |      1017 |      1040 |      1109 |      1234 |       985 |
|                    Δ                     |      -845 |      -895 |      -925 |      -948 |      -971 |      -988 |     -1147 |       475 |
|              Improvement %               |        47 |        48 |        48 |        48 |        48 |        47 |        48 |       475 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       553 |       531 |       521 |       509 |       498 |       476 |        66 |       510 |
|                  jbird                   |      1038 |      1013 |      1003 |       984 |       963 |       905 |       811 |       985 |
|                    Δ                     |       485 |       482 |       482 |       475 |       465 |       429 |       745 |       475 |
|              Improvement %               |        88 |        91 |        93 |        93 |        93 |        90 |      1129 |       475 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       510 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       985 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       475 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       475 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       510 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       475 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       475 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       510 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       475 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       475 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       510 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       985 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       475 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       475 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       510 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       985 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       475 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       475 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        52 |       510 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       985 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       475 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        46 |       475 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       510 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       985 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       475 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       475 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       443 |       455 |       464 |       472 |       482 |       507 |      8333 |      2115 |
|                  jbird                   |       225 |       233 |       235 |       238 |       245 |       265 |      6183 |      4132 |
|                    Δ                     |      -218 |      -222 |      -229 |      -234 |      -237 |      -242 |     -2150 |      2017 |
|              Improvement %               |        49 |        49 |        49 |        50 |        49 |        48 |        26 |      2017 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       445 |       457 |       466 |       473 |       483 |       506 |       597 |      2115 |
|                  jbird                   |       226 |       235 |       237 |       240 |       247 |       264 |       343 |      4132 |
|                    Δ                     |      -219 |      -222 |      -229 |      -233 |      -236 |      -242 |      -254 |      2017 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        48 |        43 |      2017 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2256 |      2197 |      2157 |      2123 |      2077 |      1975 |       120 |      2115 |
|                  jbird                   |      4453 |      4295 |      4259 |      4199 |      4081 |      3777 |       162 |      4132 |
|                    Δ                     |      2197 |      2098 |      2102 |      2076 |      2004 |      1802 |        42 |      2017 |
|              Improvement %               |        97 |        95 |        97 |        98 |        96 |        91 |        35 |      2017 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2115 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4132 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      2017 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      2017 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2115 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4132 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2017 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2017 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2115 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4132 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2017 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2017 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2115 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4132 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2017 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      2017 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2115 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4132 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2017 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2017 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12480 |     12485 |     12485 |     12485 |     12493 |     12509 |     12702 |      2115 |
|                  jbird                   |      6444 |      6447 |      6447 |      6451 |      6455 |      6504 |      6628 |      4132 |
|                    Δ                     |     -6036 |     -6038 |     -6038 |     -6034 |     -6038 |     -6005 |     -6074 |      2017 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2017 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2115 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4132 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2017 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      2017 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       460 |       478 |       492 |       511 |       540 |       581 |       616 |      1990 |
|                  jbird                   |       244 |       250 |       253 |       261 |       268 |       288 |       438 |      3847 |
|                    Δ                     |      -216 |      -228 |      -239 |      -250 |      -272 |      -293 |      -178 |      1857 |
|              Improvement %               |        47 |        48 |        49 |        49 |        50 |        50 |        29 |      1857 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       461 |       480 |       494 |       513 |       542 |       583 |       624 |      1990 |
|                  jbird                   |       246 |       252 |       255 |       263 |       270 |       287 |       445 |      3847 |
|                    Δ                     |      -215 |      -228 |      -239 |      -250 |      -272 |      -296 |      -179 |      1857 |
|              Improvement %               |        47 |        48 |        48 |        49 |        50 |        51 |        29 |      1857 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2176 |      2093 |      2033 |      1956 |      1852 |      1722 |      1623 |      1990 |
|                  jbird                   |      4091 |      3995 |      3957 |      3835 |      3739 |      3471 |      2284 |      3847 |
|                    Δ                     |      1915 |      1902 |      1924 |      1879 |      1887 |      1749 |       661 |      1857 |
|              Improvement %               |        88 |        91 |        95 |        96 |       102 |       102 |        41 |      1857 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      1990 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3847 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1857 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1857 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1990 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3847 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1857 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1857 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1990 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3847 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1857 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1857 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1990 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3847 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1857 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1857 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      1990 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3847 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1857 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1857 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12711 |     12714 |     12714 |     12722 |     12739 |     12755 |     12945 |      1990 |
|                  jbird                   |      6757 |      6758 |      6758 |      6762 |      6775 |      6816 |      6932 |      3847 |
|                    Δ                     |     -5954 |     -5956 |     -5956 |     -5960 |     -5964 |     -5939 |     -6013 |      1857 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        46 |      1857 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1990 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3847 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1857 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1857 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       883 |       928 |       946 |       967 |       995 |      1044 |      1121 |      1047 |
|                  jbird                   |       450 |       464 |       469 |       479 |       493 |       524 |       566 |      2095 |
|                    Δ                     |      -433 |      -464 |      -477 |      -488 |      -502 |      -520 |      -555 |      1048 |
|              Improvement %               |        49 |        50 |        50 |        50 |        50 |        50 |        50 |      1048 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       884 |       929 |       948 |       968 |       995 |      1049 |      1124 |      1047 |
|                  jbird                   |       452 |       465 |       471 |       481 |       494 |       524 |       569 |      2095 |
|                    Δ                     |      -432 |      -464 |      -477 |      -487 |      -501 |      -525 |      -555 |      1048 |
|              Improvement %               |        49 |        50 |        50 |        50 |        50 |        50 |        49 |      1048 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1133 |      1078 |      1057 |      1034 |      1005 |       958 |       892 |      1047 |
|                  jbird                   |      2221 |      2159 |      2133 |      2087 |      2029 |      1907 |      1766 |      2095 |
|                    Δ                     |      1088 |      1081 |      1076 |      1053 |      1024 |       949 |       874 |      1048 |
|              Improvement %               |        96 |       100 |       102 |       102 |       102 |        99 |        98 |      1048 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1047 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2095 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |      1048 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |      1048 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1047 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1048 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1048 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1047 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1048 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1048 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1047 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2095 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1048 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1048 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1047 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2095 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      1048 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1048 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1047 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2095 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |      1048 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1048 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1047 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2095 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1048 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1048 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       908 |       934 |       954 |       975 |       996 |      1051 |      1100 |      1039 |
|                  jbird                   |       494 |       505 |       513 |       546 |       550 |       565 |       631 |      1899 |
|                    Δ                     |      -414 |      -429 |      -441 |      -429 |      -446 |      -486 |      -469 |       860 |
|              Improvement %               |        46 |        46 |        46 |        44 |        45 |        46 |        43 |       860 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       910 |       936 |       957 |       975 |       997 |      1053 |      1104 |      1039 |
|                  jbird                   |       496 |       506 |       515 |       548 |       553 |       563 |       634 |      1899 |
|                    Δ                     |      -414 |      -430 |      -442 |      -427 |      -444 |      -490 |      -470 |       860 |
|              Improvement %               |        45 |        46 |        46 |        44 |        45 |        47 |        43 |       860 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1101 |      1070 |      1048 |      1026 |      1004 |       952 |       909 |      1039 |
|                  jbird                   |      2023 |      1983 |      1951 |      1834 |      1817 |      1771 |      1584 |      1899 |
|                    Δ                     |       922 |       913 |       903 |       808 |       813 |       819 |       675 |       860 |
|              Improvement %               |        84 |        85 |        86 |        79 |        81 |        86 |        74 |       860 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1039 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1899 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       860 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       860 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1039 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1899 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       860 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       860 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1039 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1899 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       860 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       860 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1039 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1899 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       860 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       860 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1039 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1899 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       860 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       860 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1039 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1899 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -11 |       -11 |       -12 |       860 |
|              Improvement %               |        48 |        48 |        48 |        48 |        44 |        44 |        46 |       860 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1039 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1899 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       860 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       860 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9139 |      9306 |      9429 |     10207 |     12165 |     13959 |     14027 |       100 |
|                  jbird                   |      4517 |      4628 |      4817 |      4989 |      5050 |      5214 |      5359 |       208 |
|                    Δ                     |     -4622 |     -4678 |     -4612 |     -5218 |     -7115 |     -8745 |     -8668 |       108 |
|              Improvement %               |        51 |        50 |        49 |        51 |        58 |        63 |        62 |       108 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9137 |      9306 |      9421 |     10199 |     12165 |     13959 |     14025 |       100 |
|                  jbird                   |      4519 |      4633 |      4817 |      4985 |      5050 |      5222 |      5354 |       208 |
|                    Δ                     |     -4618 |     -4673 |     -4604 |     -5214 |     -7115 |     -8737 |     -8671 |       108 |
|              Improvement %               |        51 |        50 |        49 |        51 |        58 |        63 |        62 |       108 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       109 |       107 |       106 |        95 |        82 |        71 |        71 |       100 |
|                  jbird                   |       221 |       216 |       208 |       200 |       198 |       192 |       187 |       208 |
|                    Δ                     |       112 |       109 |       102 |       105 |       116 |       121 |       116 |       108 |
|              Improvement %               |       103 |       102 |        96 |       111 |       141 |       170 |       163 |       108 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       100 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       208 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |       108 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       108 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       208 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       208 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       100 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       208 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       108 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       108 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       100 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       208 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       108 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       108 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       249 |       249 |       249 |       249 |       249 |       249 |       250 |       100 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       208 |
|                    Δ                     |      -121 |      -121 |      -121 |      -121 |      -121 |      -120 |      -120 |       108 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        48 |        48 |       108 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       100 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       208 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       108 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       108 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9314 |      9486 |      9535 |      9634 |      9691 |      9789 |      9802 |       105 |
|                  jbird                   |      4889 |      5042 |      5104 |      5149 |      5206 |      5439 |      5571 |       196 |
|                    Δ                     |     -4425 |     -4444 |     -4431 |     -4485 |     -4485 |     -4350 |     -4231 |        91 |
|              Improvement %               |        48 |        47 |        46 |        47 |        46 |        44 |        43 |        91 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9311 |      9486 |      9535 |      9634 |      9683 |      9789 |      9802 |       105 |
|                  jbird                   |      4891 |      5046 |      5104 |      5153 |      5202 |      5444 |      5575 |       196 |
|                    Δ                     |     -4420 |     -4440 |     -4431 |     -4481 |     -4481 |     -4345 |     -4227 |        91 |
|              Improvement %               |        47 |        47 |        46 |        47 |        46 |        44 |        43 |        91 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       107 |       105 |       105 |       104 |       103 |       102 |       102 |       105 |
|                  jbird                   |       205 |       198 |       196 |       194 |       192 |       184 |       179 |       196 |
|                    Δ                     |        98 |        93 |        91 |        90 |        89 |        82 |        77 |        91 |
|              Improvement %               |        92 |        89 |        87 |        87 |        86 |        80 |        75 |        91 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       105 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       196 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |        91 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        91 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        91 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        91 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        91 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        91 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       196 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        91 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        91 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       105 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       196 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        91 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        91 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       254 |       254 |       254 |       254 |       254 |       254 |       254 |       105 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       196 |
|                    Δ                     |      -119 |      -119 |      -119 |      -119 |      -119 |      -118 |      -118 |        91 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |        91 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       196 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        91 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        91 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       116 |       119 |       122 |       126 |       143 |       219 |      8131 |
|                  jbird                   |        59 |        61 |        61 |        62 |        64 |        79 |       159 |     15289 |
|                    Δ                     |       -51 |       -55 |       -58 |       -60 |       -62 |       -64 |       -60 |      7158 |
|              Improvement %               |        46 |        47 |        49 |        49 |        49 |        45 |        27 |      7158 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       112 |       118 |       120 |       124 |       127 |       142 |       220 |      8131 |
|                  jbird                   |        60 |        62 |        63 |        63 |        65 |        81 |       161 |     15289 |
|                    Δ                     |       -52 |       -56 |       -57 |       -61 |       -62 |       -61 |       -59 |      7158 |
|              Improvement %               |        46 |        47 |        48 |        49 |        49 |        43 |        27 |      7158 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9091 |      8591 |      8431 |      8199 |      7971 |      6975 |      4573 |      8131 |
|                  jbird                   |     17009 |     16495 |     16375 |     16231 |     15743 |     12591 |      6283 |     15289 |
|                    Δ                     |      7918 |      7904 |      7944 |      8032 |      7772 |      5616 |      1710 |      7158 |
|              Improvement %               |        87 |        92 |        94 |        98 |        98 |        81 |        37 |      7158 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      8131 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7158 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7158 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8131 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7158 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7158 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8131 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7158 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7158 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8131 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15289 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7158 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7158 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8131 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15289 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      7158 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      7158 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3114 |      3115 |      3115 |      3115 |      3115 |      3133 |      3163 |      8131 |
|                  jbird                   |      1633 |      1634 |      1635 |      1635 |      1635 |      1653 |      1685 |     15289 |
|                    Δ                     |     -1481 |     -1481 |     -1480 |     -1480 |     -1480 |     -1480 |     -1478 |      7158 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        47 |        47 |      7158 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8131 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15289 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7158 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7158 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       114 |       116 |       121 |       180 |       194 |       212 |       252 |      6799 |
|                  jbird                   |        63 |        65 |        66 |        67 |        70 |        85 |       145 |     14174 |
|                    Δ                     |       -51 |       -51 |       -55 |      -113 |      -124 |      -127 |      -107 |      7375 |
|              Improvement %               |        45 |        44 |        45 |        63 |        64 |        60 |        42 |      7375 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       118 |       123 |       182 |       196 |       214 |       259 |      6799 |
|                  jbird                   |        65 |        67 |        68 |        68 |        72 |        86 |       147 |     14174 |
|                    Δ                     |       -50 |       -51 |       -55 |      -114 |      -124 |      -128 |      -112 |      7375 |
|              Improvement %               |        43 |        43 |        45 |        63 |        63 |        60 |        43 |      7375 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8807 |      8623 |      8271 |      5555 |      5159 |      4719 |      3971 |      6799 |
|                  jbird                   |     15758 |     15279 |     15159 |     14983 |     14199 |     11719 |      6891 |     14174 |
|                    Δ                     |      6951 |      6656 |      6888 |      9428 |      9040 |      7000 |      2920 |      7375 |
|              Improvement %               |        79 |        77 |        83 |       170 |       175 |       148 |        74 |      7375 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      6799 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14174 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7375 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7375 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6799 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14174 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7375 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7375 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6799 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14174 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7375 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7375 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      6799 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14174 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7375 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7375 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      6799 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14174 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      7375 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      7375 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3171 |      3172 |      3172 |      3172 |      3172 |      3191 |      3220 |      6799 |
|                  jbird                   |      1711 |      1711 |      1712 |      1713 |      1714 |      1733 |      1764 |     14174 |
|                    Δ                     |     -1460 |     -1461 |     -1460 |     -1459 |     -1458 |     -1458 |     -1456 |      7375 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        45 |      7375 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      6799 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14174 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7375 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7375 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       388 |       415 |       426 |       438 |       447 |       473 |       510 |      2321 |
|                  jbird                   |        62 |        66 |        67 |        69 |        73 |        82 |       126 |     13957 |
|                    Δ                     |      -326 |      -349 |      -359 |      -369 |      -374 |      -391 |      -384 |     11636 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        83 |        75 |     11636 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       389 |       417 |       428 |       440 |       449 |       472 |       513 |      2321 |
|                  jbird                   |        64 |        68 |        69 |        71 |        75 |        83 |       129 |     13957 |
|                    Δ                     |      -325 |      -349 |      -359 |      -369 |      -374 |      -389 |      -384 |     11636 |
|              Improvement %               |        84 |        84 |        84 |        84 |        83 |        82 |        75 |     11636 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2581 |      2409 |      2349 |      2285 |      2235 |      2115 |      1962 |      2321 |
|                  jbird                   |     16173 |     15079 |     14975 |     14455 |     13719 |     12183 |      7952 |     13957 |
|                    Δ                     |     13592 |     12670 |     12626 |     12170 |     11484 |     10068 |      5990 |     11636 |
|              Improvement %               |       527 |       526 |       538 |       533 |       514 |       476 |       305 |     11636 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2321 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11636 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2321 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11636 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2321 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11636 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2321 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13957 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11636 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11636 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2321 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13957 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     11636 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     11636 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13322 |     13328 |     13328 |     13328 |     13337 |     13345 |     13447 |      2321 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1956 |      1971 |      2204 |     13957 |
|                    Δ                     |    -11367 |    -11373 |    -11373 |    -11373 |    -11381 |    -11374 |    -11243 |     11636 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        84 |     11636 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2321 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13957 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11636 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11636 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8773 |      9118 |      9265 |      9437 |      9585 |      9994 |     10056 |       108 |
|                  jbird                   |      3314 |      3383 |      3420 |      3461 |      3516 |      3707 |      4019 |       291 |
|                    Δ                     |     -5459 |     -5735 |     -5845 |     -5976 |     -6069 |     -6287 |     -6037 |       183 |
|              Improvement %               |        62 |        63 |        63 |        63 |        63 |        63 |        60 |       183 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8771 |      9110 |      9265 |      9437 |      9585 |      9986 |     10050 |       108 |
|                  jbird                   |      3319 |      3385 |      3422 |      3463 |      3514 |      3713 |      4012 |       291 |
|                    Δ                     |     -5452 |     -5725 |     -5843 |     -5974 |     -6071 |     -6273 |     -6038 |       183 |
|              Improvement %               |        62 |        63 |        63 |        63 |        63 |        63 |        60 |       183 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       114 |       110 |       108 |       106 |       104 |       100 |        99 |       108 |
|                  jbird                   |       302 |       296 |       293 |       289 |       284 |       270 |       249 |       291 |
|                    Δ                     |       188 |       186 |       185 |       183 |       180 |       170 |       150 |       183 |
|              Improvement %               |       165 |       169 |       171 |       173 |       173 |       170 |       152 |       183 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       108 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       291 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       108 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       291 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       183 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       183 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       108 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       291 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       183 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       183 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       280 |       280 |       280 |       280 |       280 |       281 |       108 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       291 |
|                    Δ                     |      -164 |      -164 |      -164 |      -163 |      -163 |      -163 |      -164 |       183 |
|              Improvement %               |        59 |        59 |        59 |        58 |        58 |        58 |        58 |       183 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       108 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       291 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       183 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       183 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        36 |        38 |        39 |        40 |        44 |        60 |     23961 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        29 |        59 |     40629 |
|                    Δ                     |       -15 |       -15 |       -17 |       -18 |       -19 |       -15 |        -1 |     16668 |
|              Improvement %               |        43 |        42 |        45 |        46 |        48 |        34 |         2 |     16668 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        40 |        41 |        42 |        46 |        63 |     23961 |
|                  jbird                   |        22 |        22 |        23 |        23 |        23 |        31 |        53 |     40629 |
|                    Δ                     |       -15 |       -16 |       -17 |       -18 |       -19 |       -15 |       -10 |     16668 |
|              Improvement %               |        41 |        42 |        42 |        44 |        45 |        33 |        16 |     16668 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        28 |        26 |        25 |        25 |        23 |        17 |     23961 |
|                  jbird                   |        50 |        49 |        48 |        48 |        47 |        35 |        17 |     40629 |
|                    Δ                     |        22 |        21 |        22 |        23 |        22 |        12 |         0 |     16668 |
|              Improvement %               |        79 |        75 |        85 |        92 |        88 |        52 |         0 |     16668 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     23961 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40629 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16668 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23961 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40629 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16668 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23961 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40629 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16668 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23961 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40629 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16668 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16668 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     23961 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40629 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     16668 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     16668 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1177 |      1178 |      1178 |      1178 |      1178 |      1183 |      1219 |     23961 |
|                  jbird                   |       556 |       556 |       556 |       557 |       557 |       567 |       613 |     40629 |
|                    Δ                     |      -621 |      -622 |      -622 |      -621 |      -621 |      -616 |      -606 |     16668 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        52 |        50 |     16668 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23961 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40629 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16668 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16668 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       282 |       312 |       317 |       325 |       341 |       357 |       414 |      3094 |
|                  jbird                   |        53 |        55 |        55 |        56 |        57 |        69 |       132 |     16881 |
|                    Δ                     |      -229 |      -257 |      -262 |      -269 |      -284 |      -288 |      -282 |     13787 |
|              Improvement %               |        81 |        82 |        83 |        83 |        83 |        81 |        68 |     13787 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       283 |       314 |       319 |       326 |       343 |       357 |       392 |      3094 |
|                  jbird                   |        55 |        56 |        57 |        58 |        59 |        71 |       136 |     16881 |
|                    Δ                     |      -228 |      -258 |      -262 |      -268 |      -284 |      -286 |      -256 |     13787 |
|              Improvement %               |        81 |        82 |        82 |        82 |        83 |        80 |        65 |     13787 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3551 |      3209 |      3159 |      3081 |      2937 |      2799 |      2414 |      3094 |
|                  jbird                   |     18765 |     18319 |     18127 |     17791 |     17503 |     14471 |      7554 |     16881 |
|                    Δ                     |     15214 |     15110 |     14968 |     14710 |     14566 |     11672 |      5140 |     13787 |
|              Improvement %               |       428 |       471 |       474 |       477 |       496 |       417 |       213 |     13787 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      3094 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13787 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13787 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3094 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13787 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13787 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3094 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13787 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13787 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3094 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16881 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13787 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13787 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3094 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16881 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     13787 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     13787 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8337 |      8339 |      8339 |      8339 |      8344 |      8364 |      8422 |      3094 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1910 |     16881 |
|                    Δ                     |     -6775 |     -6776 |     -6776 |     -6776 |     -6781 |     -6786 |     -6512 |     13787 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        77 |     13787 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3094 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16881 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13787 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13787 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       154 |       160 |       166 |       173 |       183 |       200 |       239 |      5828 |
|                  jbird                   |        32 |        33 |        33 |        34 |        35 |        45 |       124 |     26960 |
|                    Δ                     |      -122 |      -127 |      -133 |      -139 |      -148 |      -155 |      -115 |     21132 |
|              Improvement %               |        79 |        79 |        80 |        80 |        81 |        78 |        48 |     21132 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       156 |       162 |       168 |       175 |       184 |       199 |       223 |      5828 |
|                  jbird                   |        34 |        34 |        35 |        36 |        37 |        47 |       125 |     26960 |
|                    Δ                     |      -122 |      -128 |      -133 |      -139 |      -147 |      -152 |       -98 |     21132 |
|              Improvement %               |        78 |        79 |        79 |        79 |        80 |        76 |        44 |     21132 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6479 |      6251 |      6015 |      5787 |      5483 |      5003 |      4192 |      5828 |
|                  jbird                   |     31291 |     30623 |     30191 |     29455 |     28415 |     22479 |      8086 |     26960 |
|                    Δ                     |     24812 |     24372 |     24176 |     23668 |     22932 |     17476 |      3894 |     21132 |
|              Improvement %               |       383 |       390 |       402 |       409 |       418 |       349 |        93 |     21132 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      5828 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21132 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5828 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21132 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5828 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21132 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5828 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26960 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     21132 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     21132 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5828 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26960 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     21132 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     21132 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4324 |      4325 |      4325 |      4325 |      4329 |      4346 |      4383 |      5828 |
|                  jbird                   |       947 |       948 |       948 |       948 |       948 |       953 |      1022 |     26960 |
|                    Δ                     |     -3377 |     -3377 |     -3377 |     -3377 |     -3381 |     -3393 |     -3361 |     21132 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        77 |     21132 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5828 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26960 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     21132 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     21132 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9042 |      9335 |      9543 |      9879 |     10167 |     15215 |     39666 |     77038 |
|                  jbird                   |      7375 |      7667 |      7751 |      7919 |      8083 |     10215 |     43833 |     89138 |
|                    Δ                     |     -1667 |     -1668 |     -1792 |     -1960 |     -2084 |     -5000 |      4167 |     12100 |
|              Improvement %               |        18 |        18 |        19 |        20 |        20 |        33 |       -11 |     12100 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10583 |     10959 |     11167 |     11583 |     11879 |     17471 |     38750 |     77038 |
|                  jbird                   |      8999 |      9335 |      9423 |      9591 |      9839 |     12631 |     45542 |     89138 |
|                    Δ                     |     -1584 |     -1624 |     -1744 |     -1992 |     -2040 |     -4840 |      6792 |     12100 |
|              Improvement %               |        15 |        15 |        16 |        17 |        17 |        28 |       -18 |     12100 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       107 |       105 |       101 |        98 |        66 |        25 |     77038 |
|                  jbird                   |       136 |       130 |       129 |       126 |       124 |        98 |        23 |     89138 |
|                    Δ                     |        25 |        23 |        24 |        25 |        26 |        32 |        -2 |     12100 |
|              Improvement %               |        23 |        21 |        23 |        25 |        27 |        48 |        -8 |     12100 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     77038 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     89138 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12100 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12100 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77038 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89138 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12100 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12100 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77038 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89138 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12100 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12100 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     77038 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89138 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     12100 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     12100 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     77038 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89138 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     12100 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     12100 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       258 |       281 |     77038 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       245 |     89138 |
|                    Δ                     |       -48 |       -48 |       -48 |       -48 |       -48 |       -48 |       -36 |     12100 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        13 |     12100 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     77038 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89138 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     12100 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     12100 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1486 |      1518 |      1544 |      1578 |      1619 |      1680 |      1794 |       643 |
|                  jbird                   |       624 |       637 |       644 |       654 |       670 |       708 |       843 |      1533 |
|                    Δ                     |      -862 |      -881 |      -900 |      -924 |      -949 |      -972 |      -951 |       890 |
|              Improvement %               |        58 |        58 |        58 |        59 |        59 |        58 |        53 |       890 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1488 |      1520 |      1545 |      1580 |      1618 |      1674 |      1798 |       643 |
|                  jbird                   |       626 |       639 |       645 |       656 |       670 |       709 |       846 |      1533 |
|                    Δ                     |      -862 |      -881 |      -900 |      -924 |      -948 |      -965 |      -952 |       890 |
|              Improvement %               |        58 |        58 |        58 |        58 |        59 |        58 |        53 |       890 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       673 |       659 |       648 |       634 |       618 |       595 |       557 |       643 |
|                  jbird                   |      1602 |      1569 |      1555 |      1530 |      1493 |      1414 |      1187 |      1533 |
|                    Δ                     |       929 |       910 |       907 |       896 |       875 |       819 |       630 |       890 |
|              Improvement %               |       138 |       138 |       140 |       141 |       142 |       138 |       113 |       890 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |       643 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1533 |
|                    Δ                     |         2 |         0 |         0 |         1 |         1 |         1 |         1 |       890 |
|              Improvement %               |        -7 |         0 |         0 |        -3 |        -3 |        -3 |        -3 |       890 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       890 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       643 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       890 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       890 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       643 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1533 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       890 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       890 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       643 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1533 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       890 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        55 |        55 |       890 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       643 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       890 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       890 |

<p>
</details>

