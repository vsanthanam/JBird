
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
|                ikigajson                 |      1758 |      1818 |      1846 |      1878 |      1913 |      2013 |      2085 |       539 |
|                  jbird                   |       885 |       911 |       930 |       956 |       996 |      1312 |      1527 |      1052 |
|                    Δ                     |      -873 |      -907 |      -916 |      -922 |      -917 |      -701 |      -558 |       513 |
|              Improvement %               |        50 |        50 |        50 |        49 |        48 |        35 |        27 |       513 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1760 |      1821 |      1847 |      1880 |      1913 |      2015 |      2089 |       539 |
|                  jbird                   |       887 |       913 |       932 |       957 |       997 |      1315 |      1532 |      1052 |
|                    Δ                     |      -873 |      -908 |      -915 |      -923 |      -916 |      -700 |      -557 |       513 |
|              Improvement %               |        50 |        50 |        50 |        49 |        48 |        35 |        27 |       513 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       569 |       550 |       542 |       533 |       523 |       497 |       480 |       539 |
|                  jbird                   |      1130 |      1097 |      1075 |      1046 |      1004 |       763 |       655 |      1052 |
|                    Δ                     |       561 |       547 |       533 |       513 |       481 |       266 |       175 |       513 |
|              Improvement %               |        99 |        99 |        98 |        96 |        92 |        54 |        36 |       513 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       539 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1052 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       539 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       539 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       539 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1052 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       513 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       513 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       539 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1052 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       513 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       513 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        51 |       539 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1052 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -25 |       513 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        49 |       513 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       539 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1052 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       513 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       513 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1824 |      1854 |      1879 |      1922 |      2000 |      2099 |      8590 |       522 |
|                  jbird                   |       967 |       987 |      1001 |      1025 |      1055 |      1118 |      1146 |       985 |
|                    Δ                     |      -857 |      -867 |      -878 |      -897 |      -945 |      -981 |     -7444 |       463 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        87 |       463 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1826 |      1858 |      1880 |      1921 |      2001 |      2094 |      2305 |       522 |
|                  jbird                   |       969 |       989 |      1004 |      1024 |      1057 |      1123 |      1148 |       985 |
|                    Δ                     |      -857 |      -869 |      -876 |      -897 |      -944 |      -971 |     -1157 |       463 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        50 |       463 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       548 |       540 |       532 |       520 |       500 |       477 |       116 |       522 |
|                  jbird                   |      1034 |      1013 |       999 |       976 |       949 |       894 |       872 |       985 |
|                    Δ                     |       486 |       473 |       467 |       456 |       449 |       417 |       756 |       463 |
|              Improvement %               |        89 |        88 |        88 |        88 |        90 |        87 |       652 |       463 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       522 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       985 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       522 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       522 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       522 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       985 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       463 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       463 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       522 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       985 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       463 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       463 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        52 |       522 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       985 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       463 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        46 |       463 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       522 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       985 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       463 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       463 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       439 |       451 |       457 |       472 |       483 |       511 |       667 |      2135 |
|                  jbird                   |       229 |       233 |       235 |       238 |       246 |       268 |       411 |      4127 |
|                    Δ                     |      -210 |      -218 |      -222 |      -234 |      -237 |      -243 |      -256 |      1992 |
|              Improvement %               |        48 |        48 |        49 |        50 |        49 |        48 |        38 |      1992 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       441 |       452 |       459 |       474 |       483 |       510 |       669 |      2135 |
|                  jbird                   |       230 |       235 |       237 |       240 |       248 |       265 |       413 |      4127 |
|                    Δ                     |      -211 |      -217 |      -222 |      -234 |      -235 |      -245 |      -256 |      1992 |
|              Improvement %               |        48 |        48 |        48 |        49 |        49 |        48 |        38 |      1992 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2277 |      2221 |      2189 |      2119 |      2073 |      1957 |      1500 |      2135 |
|                  jbird                   |      4372 |      4291 |      4259 |      4199 |      4071 |      3735 |      2434 |      4127 |
|                    Δ                     |      2095 |      2070 |      2070 |      2080 |      1998 |      1778 |       934 |      1992 |
|              Improvement %               |        92 |        93 |        95 |        98 |        96 |        91 |        62 |      1992 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2135 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4127 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1992 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1992 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2135 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4127 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1992 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1992 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2135 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4127 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1992 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1992 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2135 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4127 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1992 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1992 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2135 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4127 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1992 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1992 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12480 |     12485 |     12485 |     12485 |     12493 |     12509 |     12706 |      2135 |
|                  jbird                   |      6443 |      6443 |      6447 |      6447 |      6455 |      6500 |      6627 |      4127 |
|                    Δ                     |     -6037 |     -6042 |     -6038 |     -6038 |     -6038 |     -6009 |     -6079 |      1992 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1992 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2135 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4127 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1992 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1992 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       452 |       462 |       469 |       484 |       497 |       527 |       597 |      2092 |
|                  jbird                   |       245 |       252 |       255 |       261 |       268 |       287 |       312 |      3828 |
|                    Δ                     |      -207 |      -210 |      -214 |      -223 |      -229 |      -240 |      -285 |      1736 |
|              Improvement %               |        46 |        45 |        46 |        46 |        46 |        46 |        48 |      1736 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       454 |       464 |       471 |       485 |       498 |       526 |       600 |      2092 |
|                  jbird                   |       247 |       254 |       257 |       263 |       270 |       285 |       315 |      3828 |
|                    Δ                     |      -207 |      -210 |      -214 |      -222 |      -228 |      -241 |      -285 |      1736 |
|              Improvement %               |        46 |        45 |        45 |        46 |        46 |        46 |        48 |      1736 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2210 |      2163 |      2135 |      2067 |      2013 |      1898 |      1675 |      2092 |
|                  jbird                   |      4077 |      3965 |      3921 |      3833 |      3741 |      3481 |      3207 |      3828 |
|                    Δ                     |      1867 |      1802 |      1786 |      1766 |      1728 |      1583 |      1532 |      1736 |
|              Improvement %               |        84 |        83 |        84 |        85 |        86 |        83 |        91 |      1736 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2092 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3828 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1736 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1736 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3828 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1736 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1736 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3828 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1736 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1736 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2092 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3828 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1736 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1736 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2092 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3828 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1736 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1736 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12711 |     12714 |     12714 |     12714 |     12722 |     12739 |     12940 |      2092 |
|                  jbird                   |      6756 |      6758 |      6758 |      6762 |      6775 |      6820 |      6939 |      3828 |
|                    Δ                     |     -5955 |     -5956 |     -5956 |     -5952 |     -5947 |     -5919 |     -6001 |      1736 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |      1736 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2092 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3828 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1736 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1736 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       886 |       910 |       925 |       951 |       972 |      1000 |      1161 |      1068 |
|                  jbird                   |       451 |       462 |       469 |       478 |       493 |       521 |       584 |      2097 |
|                    Δ                     |      -435 |      -448 |      -456 |      -473 |      -479 |      -479 |      -577 |      1029 |
|              Improvement %               |        49 |        49 |        49 |        50 |        49 |        48 |        50 |      1029 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       887 |       912 |       927 |       951 |       973 |      1003 |      1162 |      1068 |
|                  jbird                   |       453 |       464 |       471 |       481 |       493 |       522 |       581 |      2097 |
|                    Δ                     |      -434 |      -448 |      -456 |      -470 |      -480 |      -481 |      -581 |      1029 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        48 |        50 |      1029 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1129 |      1099 |      1082 |      1052 |      1029 |      1000 |       862 |      1068 |
|                  jbird                   |      2215 |      2165 |      2133 |      2091 |      2029 |      1919 |      1711 |      2097 |
|                    Δ                     |      1086 |      1066 |      1051 |      1039 |      1000 |       919 |       849 |      1029 |
|              Improvement %               |        96 |        97 |        97 |        99 |        97 |        92 |        98 |      1029 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1068 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2097 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1068 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1068 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1068 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2097 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1029 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1029 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1068 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2097 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      1029 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1029 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1068 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2097 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |      1029 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1029 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1068 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2097 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1029 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1029 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       907 |       926 |       935 |       962 |      1000 |      1042 |      1119 |      1051 |
|                  jbird                   |       490 |       503 |       509 |       519 |       538 |       573 |       686 |      1930 |
|                    Δ                     |      -417 |      -423 |      -426 |      -443 |      -462 |      -469 |      -433 |       879 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        45 |        39 |       879 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       909 |       928 |       937 |       960 |      1000 |      1044 |      1122 |      1051 |
|                  jbird                   |       492 |       505 |       511 |       521 |       538 |       575 |       688 |      1930 |
|                    Δ                     |      -417 |      -423 |      -426 |      -439 |      -462 |      -469 |      -434 |       879 |
|              Improvement %               |        46 |        46 |        45 |        46 |        46 |        45 |        39 |       879 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1103 |      1080 |      1069 |      1040 |      1000 |       960 |       894 |      1051 |
|                  jbird                   |      2039 |      1989 |      1964 |      1928 |      1859 |      1745 |      1458 |      1930 |
|                    Δ                     |       936 |       909 |       895 |       888 |       859 |       785 |       564 |       879 |
|              Improvement %               |        85 |        84 |        84 |        85 |        86 |        82 |        63 |       879 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1051 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1930 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       879 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       879 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1930 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       879 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       879 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1930 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       879 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       879 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1051 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1930 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       879 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       879 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1051 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1930 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       879 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       879 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1051 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1930 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -11 |       -11 |       -12 |       879 |
|              Improvement %               |        48 |        48 |        48 |        48 |        44 |        44 |        46 |       879 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1051 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1930 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       879 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       879 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8839 |      9028 |      9118 |      9249 |      9478 |      9716 |      9788 |       109 |
|                  jbird                   |      4509 |      4657 |      4702 |      4760 |      4854 |      5001 |      5598 |       212 |
|                    Δ                     |     -4330 |     -4371 |     -4416 |     -4489 |     -4624 |     -4715 |     -4190 |       103 |
|              Improvement %               |        49 |        48 |        48 |        49 |        49 |        49 |        43 |       103 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8837 |      9028 |      9126 |      9241 |      9470 |      9716 |      9791 |       109 |
|                  jbird                   |      4510 |      4657 |      4702 |      4764 |      4850 |      5009 |      5590 |       212 |
|                    Δ                     |     -4327 |     -4371 |     -4424 |     -4477 |     -4620 |     -4707 |     -4201 |       103 |
|              Improvement %               |        49 |        48 |        48 |        48 |        49 |        48 |        43 |       103 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       111 |       110 |       108 |       106 |       103 |       102 |       109 |
|                  jbird                   |       222 |       215 |       213 |       210 |       206 |       200 |       179 |       212 |
|                    Δ                     |       109 |       104 |       103 |       102 |       100 |        97 |        77 |       103 |
|              Improvement %               |        96 |        94 |        94 |        94 |        94 |        94 |        75 |       103 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       109 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       212 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |       103 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       103 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       109 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       212 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       103 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       103 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       109 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       212 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       103 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       249 |       249 |       249 |       249 |       249 |       249 |       250 |       109 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       212 |
|                    Δ                     |      -121 |      -121 |      -121 |      -121 |      -121 |      -120 |      -120 |       103 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        48 |        48 |       103 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       109 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       212 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       103 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       103 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9093 |      9257 |      9355 |      9503 |      9708 |      9855 |      9889 |       107 |
|                  jbird                   |      4885 |      4997 |      5054 |      5112 |      5235 |      5415 |      5491 |       197 |
|                    Δ                     |     -4208 |     -4260 |     -4301 |     -4391 |     -4473 |     -4440 |     -4398 |        90 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        45 |        44 |        90 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9100 |      9257 |      9355 |      9503 |      9699 |      9863 |      9890 |       107 |
|                  jbird                   |      4892 |      4993 |      5054 |      5112 |      5235 |      5427 |      5494 |       197 |
|                    Δ                     |     -4208 |     -4264 |     -4301 |     -4391 |     -4464 |     -4436 |     -4396 |        90 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        45 |        44 |        90 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       108 |       107 |       105 |       103 |       101 |       101 |       107 |
|                  jbird                   |       205 |       200 |       198 |       196 |       191 |       185 |       182 |       197 |
|                    Δ                     |        95 |        92 |        91 |        91 |        88 |        84 |        81 |        90 |
|              Improvement %               |        86 |        85 |        85 |        87 |        85 |        83 |        80 |        90 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       107 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       197 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |        90 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        90 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        90 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       107 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       197 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        90 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        90 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       107 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       197 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        90 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        90 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       254 |       254 |       254 |       254 |       254 |       254 |       254 |       107 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       197 |
|                    Δ                     |      -119 |      -119 |      -119 |      -119 |      -119 |      -118 |      -118 |        90 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |        90 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       107 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       197 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        90 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        90 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       112 |       114 |       119 |       122 |       141 |       167 |      8360 |
|                  jbird                   |        59 |        60 |        61 |        61 |        65 |        79 |       632 |     15303 |
|                    Δ                     |       -51 |       -52 |       -53 |       -58 |       -57 |       -62 |       465 |      6943 |
|              Improvement %               |        46 |        46 |        46 |        49 |        47 |        44 |      -278 |      6943 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       112 |       114 |       116 |       121 |       124 |       138 |       169 |      8360 |
|                  jbird                   |        61 |        62 |        62 |        63 |        67 |        79 |       178 |     15303 |
|                    Δ                     |       -51 |       -52 |       -54 |       -58 |       -57 |       -59 |         9 |      6943 |
|              Improvement %               |        46 |        46 |        47 |        48 |        46 |        43 |        -5 |      6943 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9105 |      8903 |      8791 |      8415 |      8199 |      7119 |      5982 |      8360 |
|                  jbird                   |     16997 |     16639 |     16511 |     16311 |     15431 |     12607 |      1582 |     15303 |
|                    Δ                     |      7892 |      7736 |      7720 |      7896 |      7232 |      5488 |     -4400 |      6943 |
|              Improvement %               |        87 |        87 |        88 |        94 |        88 |        77 |       -74 |      6943 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      8360 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6943 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6943 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8360 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6943 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6943 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8360 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6943 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6943 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8360 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15303 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6943 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6943 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8360 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15303 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6943 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6943 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3114 |      3115 |      3115 |      3115 |      3115 |      3133 |      3163 |      8360 |
|                  jbird                   |      1633 |      1634 |      1634 |      1635 |      1635 |      1653 |      1699 |     15303 |
|                    Δ                     |     -1481 |     -1481 |     -1481 |     -1480 |     -1480 |     -1480 |     -1464 |      6943 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        47 |        46 |      6943 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8360 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15303 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6943 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6943 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       115 |       117 |       119 |       124 |       144 |       287 |      8193 |
|                  jbird                   |        63 |        64 |        65 |        66 |        70 |        84 |       169 |     14317 |
|                    Δ                     |       -50 |       -51 |       -52 |       -53 |       -54 |       -60 |      -118 |      6124 |
|              Improvement %               |        44 |        44 |        44 |        45 |        44 |        42 |        41 |      6124 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       114 |       117 |       119 |       121 |       126 |       142 |       289 |      8193 |
|                  jbird                   |        64 |        66 |        67 |        68 |        72 |        85 |       171 |     14317 |
|                    Δ                     |       -50 |       -51 |       -52 |       -53 |       -54 |       -57 |      -118 |      6124 |
|              Improvement %               |        44 |        44 |        44 |        44 |        43 |        40 |        41 |      6124 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8879 |      8671 |      8559 |      8375 |      8095 |      6951 |      3486 |      8193 |
|                  jbird                   |     15958 |     15527 |     15407 |     15143 |     14255 |     11863 |      5917 |     14317 |
|                    Δ                     |      7079 |      6856 |      6848 |      6768 |      6160 |      4912 |      2431 |      6124 |
|              Improvement %               |        80 |        79 |        80 |        81 |        76 |        71 |        70 |      6124 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      8193 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14317 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6124 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8193 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14317 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6124 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8193 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14317 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6124 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8193 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14317 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6124 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6124 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8193 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14317 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6124 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6124 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3171 |      3172 |      3172 |      3172 |      3172 |      3191 |      3227 |      8193 |
|                  jbird                   |      1710 |      1712 |      1712 |      1713 |      1715 |      1731 |      1763 |     14317 |
|                    Δ                     |     -1461 |     -1460 |     -1460 |     -1459 |     -1457 |     -1460 |     -1464 |      6124 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        45 |      6124 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8193 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14317 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6124 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6124 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       390 |       410 |       418 |       430 |       440 |       464 |       508 |      2356 |
|                  jbird                   |        62 |        70 |        71 |        75 |        78 |        92 |       134 |     13152 |
|                    Δ                     |      -328 |      -340 |      -347 |      -355 |      -362 |      -372 |      -374 |     10796 |
|              Improvement %               |        84 |        83 |        83 |        83 |        82 |        80 |        74 |     10796 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       392 |       412 |       420 |       432 |       441 |       464 |       508 |      2356 |
|                  jbird                   |        64 |        72 |        73 |        77 |        80 |        91 |       137 |     13152 |
|                    Δ                     |      -328 |      -340 |      -347 |      -355 |      -361 |      -373 |      -371 |     10796 |
|              Improvement %               |        84 |        83 |        83 |        82 |        82 |        80 |        73 |     10796 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2561 |      2439 |      2393 |      2329 |      2275 |      2157 |      1970 |      2356 |
|                  jbird                   |     16129 |     14271 |     14135 |     13367 |     12775 |     10879 |      7470 |     13152 |
|                    Δ                     |     13568 |     11832 |     11742 |     11038 |     10500 |      8722 |      5500 |     10796 |
|              Improvement %               |       530 |       485 |       491 |       474 |       462 |       404 |       279 |     10796 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2356 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10796 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10796 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2356 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10796 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10796 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2356 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10796 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10796 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2356 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13152 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10796 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     10796 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2356 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13152 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     10796 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     10796 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13322 |     13328 |     13328 |     13328 |     13337 |     13353 |     13449 |      2356 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1955 |      1971 |      2236 |     13152 |
|                    Δ                     |    -11367 |    -11373 |    -11373 |    -11373 |    -11382 |    -11382 |    -11213 |     10796 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        83 |     10796 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2356 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13152 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10796 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     10796 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8644 |      8913 |      9028 |      9126 |      9265 |      9519 |      9725 |       111 |
|                  jbird                   |      3270 |      3371 |      3412 |      3459 |      3535 |      3828 |      3943 |       291 |
|                    Δ                     |     -5374 |     -5542 |     -5616 |     -5667 |     -5730 |     -5691 |     -5782 |       180 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        60 |        59 |       180 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8651 |      8905 |      9028 |      9134 |      9257 |      9519 |      9733 |       111 |
|                  jbird                   |      3272 |      3373 |      3412 |      3457 |      3533 |      3836 |      3936 |       291 |
|                    Δ                     |     -5379 |     -5532 |     -5616 |     -5677 |     -5724 |     -5683 |     -5797 |       180 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        60 |        60 |       180 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       116 |       112 |       111 |       110 |       108 |       105 |       103 |       111 |
|                  jbird                   |       306 |       297 |       293 |       289 |       283 |       261 |       254 |       291 |
|                    Δ                     |       190 |       185 |       182 |       179 |       175 |       156 |       151 |       180 |
|              Improvement %               |       164 |       165 |       164 |       163 |       162 |       149 |       147 |       180 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        37 |        37 |        38 |        38 |        38 |        38 |       111 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       291 |
|                    Δ                     |         1 |         1 |         1 |         0 |         0 |         0 |         0 |       180 |
|              Improvement %               |        -3 |        -3 |        -3 |         0 |         0 |         0 |         0 |       180 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       111 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       180 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       180 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       111 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       180 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       180 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       111 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       291 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       180 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       180 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       111 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       291 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       180 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       180 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       280 |       280 |       280 |       280 |       280 |       281 |       111 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       291 |
|                    Δ                     |      -164 |      -164 |      -164 |      -163 |      -163 |      -163 |      -164 |       180 |
|              Improvement %               |        59 |        59 |        59 |        58 |        58 |        58 |        58 |       180 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       111 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       291 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       180 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       180 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        36 |        36 |        37 |        39 |        54 |       201 |     24463 |
|                  jbird                   |        20 |        20 |        20 |        21 |        21 |        28 |        53 |     41218 |
|                    Δ                     |       -15 |       -16 |       -16 |       -16 |       -18 |       -26 |      -148 |     16755 |
|              Improvement %               |        43 |        44 |        44 |        43 |        46 |        48 |        74 |     16755 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        38 |        39 |        41 |        56 |       158 |     24463 |
|                  jbird                   |        22 |        22 |        22 |        22 |        23 |        30 |        55 |     41218 |
|                    Δ                     |       -15 |       -16 |       -16 |       -17 |       -18 |       -26 |      -103 |     16755 |
|              Improvement %               |        41 |        42 |        42 |        44 |        44 |        46 |        65 |     16755 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        28 |        28 |        27 |        26 |        19 |         5 |     24463 |
|                  jbird                   |        50 |        49 |        49 |        49 |        47 |        36 |        19 |     41218 |
|                    Δ                     |        22 |        21 |        21 |        22 |        21 |        17 |        14 |     16755 |
|              Improvement %               |        79 |        75 |        75 |        81 |        81 |        89 |       280 |     16755 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24463 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     41218 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16755 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16755 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24463 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41218 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16755 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16755 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24463 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41218 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16755 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16755 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24463 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     41218 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16755 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16755 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     24463 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     41218 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     16755 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     16755 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1177 |      1178 |      1178 |      1178 |      1178 |      1184 |      1262 |     24463 |
|                  jbird                   |       556 |       557 |       557 |       557 |       557 |       567 |       593 |     41218 |
|                    Δ                     |      -621 |      -621 |      -621 |      -621 |      -621 |      -617 |      -669 |     16755 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        52 |        53 |     16755 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24463 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     41218 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16755 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16755 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       288 |       295 |       298 |       303 |       313 |       337 |       490 |      3280 |
|                  jbird                   |        54 |        56 |        57 |        58 |        60 |        73 |       184 |     16251 |
|                    Δ                     |      -234 |      -239 |      -241 |      -245 |      -253 |      -264 |      -306 |     12971 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        78 |        62 |     12971 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       290 |       297 |       300 |       305 |       316 |       338 |       492 |      3280 |
|                  jbird                   |        56 |        58 |        59 |        60 |        62 |        74 |       178 |     16251 |
|                    Δ                     |      -234 |      -239 |      -241 |      -245 |      -254 |      -264 |      -314 |     12971 |
|              Improvement %               |        81 |        80 |        80 |        80 |        80 |        78 |        64 |     12971 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3468 |      3387 |      3357 |      3305 |      3193 |      2965 |      2043 |      3280 |
|                  jbird                   |     18519 |     17791 |     17439 |     17151 |     16735 |     13679 |      5436 |     16251 |
|                    Δ                     |     15051 |     14404 |     14082 |     13846 |     13542 |     10714 |      3393 |     12971 |
|              Improvement %               |       434 |       425 |       419 |       419 |       424 |       361 |       166 |     12971 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      3280 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16251 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12971 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12971 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3280 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16251 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12971 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12971 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3280 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16251 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12971 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12971 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3280 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16251 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     12971 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     12971 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3280 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16251 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     12971 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     12971 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8337 |      8339 |      8339 |      8339 |      8344 |      8360 |      8421 |      3280 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1777 |     16251 |
|                    Δ                     |     -6775 |     -6776 |     -6776 |     -6776 |     -6781 |     -6782 |     -6644 |     12971 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        79 |     12971 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3280 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16251 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     12971 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     12971 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       156 |       158 |       160 |       165 |       171 |       190 |       303 |      6023 |
|                  jbird                   |        32 |        33 |        33 |        34 |        35 |        46 |        94 |     26856 |
|                    Δ                     |      -124 |      -125 |      -127 |      -131 |      -136 |      -144 |      -209 |     20833 |
|              Improvement %               |        79 |        79 |        79 |        79 |        80 |        76 |        69 |     20833 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       158 |       159 |       161 |       167 |       173 |       189 |       305 |      6023 |
|                  jbird                   |        34 |        35 |        35 |        35 |        37 |        48 |        98 |     26856 |
|                    Δ                     |      -124 |      -124 |      -126 |      -132 |      -136 |      -141 |      -207 |     20833 |
|              Improvement %               |        78 |        78 |        78 |        79 |        79 |        75 |        68 |     20833 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6414 |      6339 |      6271 |      6071 |      5867 |      5263 |      3297 |      6023 |
|                  jbird                   |     31579 |     30431 |     30191 |     29855 |     28335 |     21983 |     10619 |     26856 |
|                    Δ                     |     25165 |     24092 |     23920 |     23784 |     22468 |     16720 |      7322 |     20833 |
|              Improvement %               |       392 |       380 |       381 |       392 |       383 |       318 |       222 |     20833 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      6023 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26856 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20833 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20833 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6023 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26856 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20833 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20833 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6023 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26856 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20833 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20833 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      6023 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26856 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20833 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     20833 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      6023 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26856 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     20833 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     20833 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4324 |      4325 |      4325 |      4325 |      4325 |      4342 |      4372 |      6023 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       953 |      1017 |     26856 |
|                    Δ                     |     -3377 |     -3378 |     -3378 |     -3378 |     -3378 |     -3389 |     -3355 |     20833 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        77 |     20833 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      6023 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26856 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20833 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     20833 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9000 |      9255 |      9335 |      9463 |      9631 |     12631 |     46041 |     77637 |
|                  jbird                   |      7459 |      7667 |      7751 |      7795 |      7959 |     10423 |     42375 |     88576 |
|                    Δ                     |     -1541 |     -1588 |     -1584 |     -1668 |     -1672 |     -2208 |     -3666 |     10939 |
|              Improvement %               |        17 |        17 |        17 |        18 |        17 |        17 |         8 |     10939 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10625 |     10919 |     11047 |     11167 |     11375 |     15087 |     47750 |     77637 |
|                  jbird                   |      9166 |      9423 |      9503 |      9583 |      9751 |     13007 |     44333 |     88576 |
|                    Δ                     |     -1459 |     -1496 |     -1544 |     -1584 |     -1624 |     -2080 |     -3417 |     10939 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |         7 |     10939 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       108 |       107 |       106 |       104 |        79 |        22 |     77637 |
|                  jbird                   |       134 |       130 |       129 |       128 |       126 |        96 |        24 |     88576 |
|                    Δ                     |        23 |        22 |        22 |        22 |        22 |        17 |         2 |     10939 |
|              Improvement %               |        21 |        20 |        21 |        21 |        21 |        22 |         9 |     10939 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     77637 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     88576 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10939 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10939 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77637 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88576 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10939 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10939 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77637 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88576 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10939 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10939 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     77637 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     88576 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10939 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     10939 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     77637 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     88576 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     10939 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10939 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       281 |     77637 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       230 |     88576 |
|                    Δ                     |       -48 |       -48 |       -48 |       -48 |       -48 |       -43 |       -51 |     10939 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        17 |        18 |     10939 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     77637 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     88576 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10939 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     10939 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1483 |      1505 |      1522 |      1543 |      1572 |      1664 |      1755 |       652 |
|                  jbird                   |       624 |       633 |       642 |       656 |       674 |       733 |       830 |      1533 |
|                    Δ                     |      -859 |      -872 |      -880 |      -887 |      -898 |      -931 |      -925 |       881 |
|              Improvement %               |        58 |        58 |        58 |        57 |        57 |        56 |        53 |       881 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1485 |      1507 |      1524 |      1543 |      1573 |      1662 |      1759 |       652 |
|                  jbird                   |       626 |       635 |       644 |       657 |       675 |       734 |       834 |      1533 |
|                    Δ                     |      -859 |      -872 |      -880 |      -886 |      -898 |      -928 |      -925 |       881 |
|              Improvement %               |        58 |        58 |        58 |        57 |        57 |        56 |        53 |       881 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       674 |       664 |       657 |       648 |       636 |       601 |       570 |       652 |
|                  jbird                   |      1603 |      1580 |      1558 |      1524 |      1483 |      1365 |      1205 |      1533 |
|                    Δ                     |       929 |       916 |       901 |       876 |       847 |       764 |       635 |       881 |
|              Improvement %               |       138 |       138 |       137 |       135 |       133 |       127 |       111 |       881 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |       652 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1533 |
|                    Δ                     |         2 |         0 |         0 |         1 |         1 |         1 |         1 |       881 |
|              Improvement %               |        -7 |         0 |         0 |        -3 |        -3 |        -3 |        -3 |       881 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       652 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       881 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       881 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       652 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       881 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       881 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       652 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       881 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       881 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       652 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1533 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       881 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       881 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       652 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1533 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       881 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        55 |        55 |       881 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       652 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       881 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       881 |

<p>
</details>

