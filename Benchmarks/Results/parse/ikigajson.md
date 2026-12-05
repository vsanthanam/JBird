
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
|                ikigajson                 |      1782 |      1895 |      1946 |      2019 |      2059 |      2425 |      2889 |       509 |
|                  jbird                   |       899 |       947 |       974 |       993 |      1008 |      1273 |      6976 |      1006 |
|                    Δ                     |      -883 |      -948 |      -972 |     -1026 |     -1051 |     -1152 |      4087 |       497 |
|              Improvement %               |        50 |        50 |        50 |        51 |        51 |        48 |      -141 |       497 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1784 |      1898 |      1948 |      2017 |      2059 |      2427 |      2892 |       509 |
|                  jbird                   |       901 |       949 |       975 |       994 |      1009 |      1234 |      1431 |      1006 |
|                    Δ                     |      -883 |      -949 |      -973 |     -1023 |     -1050 |     -1193 |     -1461 |       497 |
|              Improvement %               |        49 |        50 |        50 |        51 |        51 |        49 |        51 |       497 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       561 |       528 |       514 |       495 |       486 |       413 |       346 |       509 |
|                  jbird                   |      1112 |      1056 |      1027 |      1008 |       992 |       786 |       143 |      1006 |
|                    Δ                     |       551 |       528 |       513 |       513 |       506 |       373 |      -203 |       497 |
|              Improvement %               |        98 |       100 |       100 |       104 |       104 |        90 |       -59 |       497 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       509 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1006 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       509 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       509 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       509 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1006 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       497 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       497 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       509 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1006 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       497 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       497 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       509 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1006 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       497 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       497 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       509 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1006 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       497 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       497 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1842 |      1922 |      1986 |      2054 |      2087 |      2136 |      2180 |       503 |
|                  jbird                   |       990 |      1029 |      1055 |      1070 |      1086 |      1138 |      1236 |       947 |
|                    Δ                     |      -852 |      -893 |      -931 |      -984 |     -1001 |      -998 |      -944 |       444 |
|              Improvement %               |        46 |        46 |        47 |        48 |        48 |        47 |        43 |       444 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1843 |      1923 |      1985 |      2053 |      2089 |      2138 |      2172 |       503 |
|                  jbird                   |       992 |      1031 |      1057 |      1071 |      1087 |      1138 |      1242 |       947 |
|                    Δ                     |      -851 |      -892 |      -928 |      -982 |     -1002 |     -1000 |      -930 |       444 |
|              Improvement %               |        46 |        46 |        47 |        48 |        48 |        47 |        43 |       444 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       543 |       521 |       504 |       487 |       479 |       468 |       459 |       503 |
|                  jbird                   |      1010 |       972 |       948 |       935 |       921 |       879 |       809 |       947 |
|                    Δ                     |       467 |       451 |       444 |       448 |       442 |       411 |       350 |       444 |
|              Improvement %               |        86 |        87 |        88 |        92 |        92 |        88 |        76 |       444 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       503 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       947 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       444 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       444 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       503 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       444 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       444 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       503 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       444 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       444 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       503 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       947 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       444 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       444 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       503 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       947 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       444 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       444 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       503 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       947 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -23 |       444 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        45 |       444 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       503 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       947 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       444 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       444 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       446 |       473 |       486 |       509 |       520 |       540 |       572 |      2027 |
|                  jbird                   |       232 |       242 |       250 |       255 |       267 |       278 |       296 |      3937 |
|                    Δ                     |      -214 |      -231 |      -236 |      -254 |      -253 |      -262 |      -276 |      1910 |
|              Improvement %               |        48 |        49 |        49 |        50 |        49 |        49 |        48 |      1910 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       447 |       474 |       488 |       511 |       522 |       541 |       578 |      2027 |
|                  jbird                   |       234 |       244 |       252 |       257 |       266 |       279 |       299 |      3937 |
|                    Δ                     |      -213 |      -230 |      -236 |      -254 |      -256 |      -262 |      -279 |      1910 |
|              Improvement %               |        48 |        49 |        48 |        50 |        49 |        48 |        48 |      1910 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2245 |      2117 |      2059 |      1964 |      1922 |      1852 |      1748 |      2027 |
|                  jbird                   |      4309 |      4135 |      4001 |      3921 |      3753 |      3597 |      3380 |      3937 |
|                    Δ                     |      2064 |      2018 |      1942 |      1957 |      1831 |      1745 |      1632 |      1910 |
|              Improvement %               |        92 |        95 |        94 |       100 |        95 |        94 |        93 |      1910 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2027 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3937 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1910 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1910 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2027 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3937 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1910 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1910 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2027 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3937 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1910 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1910 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2027 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3937 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1910 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1910 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2027 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3937 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1910 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1910 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12449 |     12452 |     12452 |     12452 |     12460 |     12476 |     12707 |      2027 |
|                  jbird                   |      6453 |      6455 |      6455 |      6459 |      6459 |      6513 |      6632 |      3937 |
|                    Δ                     |     -5996 |     -5997 |     -5997 |     -5993 |     -6001 |     -5963 |     -6075 |      1910 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1910 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2027 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3937 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1910 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1910 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       454 |       478 |       492 |       514 |       524 |       539 |       575 |      2006 |
|                  jbird                   |       252 |       265 |       271 |       276 |       283 |       299 |       323 |      3636 |
|                    Δ                     |      -202 |      -213 |      -221 |      -238 |      -241 |      -240 |      -252 |      1630 |
|              Improvement %               |        44 |        45 |        45 |        46 |        46 |        45 |        44 |      1630 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       456 |       481 |       494 |       516 |       526 |       538 |       579 |      2006 |
|                  jbird                   |       253 |       267 |       273 |       279 |       285 |       296 |       326 |      3636 |
|                    Δ                     |      -203 |      -214 |      -221 |      -237 |      -241 |      -242 |      -253 |      1630 |
|              Improvement %               |        45 |        44 |        45 |        46 |        46 |        45 |        44 |      1630 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2203 |      2091 |      2034 |      1945 |      1909 |      1857 |      1738 |      2006 |
|                  jbird                   |      3976 |      3777 |      3689 |      3619 |      3531 |      3345 |      3098 |      3636 |
|                    Δ                     |      1773 |      1686 |      1655 |      1674 |      1622 |      1488 |      1360 |      1630 |
|              Improvement %               |        80 |        81 |        81 |        86 |        85 |        80 |        78 |      1630 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2006 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3636 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1630 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1630 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2006 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3636 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1630 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1630 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2006 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3636 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1630 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1630 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2006 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3636 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1630 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1630 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2006 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3636 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1630 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1630 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12680 |     12681 |     12681 |     12681 |     12681 |     12706 |     12947 |      2006 |
|                  jbird                   |      6766 |      6771 |      6771 |      6775 |      6783 |      6824 |      6945 |      3636 |
|                    Δ                     |     -5914 |     -5910 |     -5910 |     -5906 |     -5898 |     -5882 |     -6002 |      1630 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |      1630 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2006 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3636 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1630 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1630 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       901 |       945 |       971 |      1011 |      1036 |      1070 |      1150 |      1019 |
|                  jbird                   |       455 |       478 |       491 |       501 |       509 |       529 |       565 |      2023 |
|                    Δ                     |      -446 |      -467 |      -480 |      -510 |      -527 |      -541 |      -585 |      1004 |
|              Improvement %               |        50 |        49 |        49 |        50 |        51 |        51 |        51 |      1004 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       903 |       947 |       973 |      1012 |      1038 |      1071 |      1154 |      1019 |
|                  jbird                   |       457 |       480 |       493 |       503 |       510 |       527 |       564 |      2023 |
|                    Δ                     |      -446 |      -467 |      -480 |      -509 |      -528 |      -544 |      -590 |      1004 |
|              Improvement %               |        49 |        49 |        49 |        50 |        51 |        51 |        51 |      1004 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1110 |      1058 |      1030 |       990 |       966 |       935 |       869 |      1019 |
|                  jbird                   |      2197 |      2093 |      2036 |      1997 |      1965 |      1892 |      1769 |      2023 |
|                    Δ                     |      1087 |      1035 |      1006 |      1007 |       999 |       957 |       900 |      1004 |
|              Improvement %               |        98 |        98 |        98 |       102 |       103 |       102 |       104 |      1004 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1019 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2023 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |      1004 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |      1004 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1004 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1004 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1004 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1004 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1019 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2023 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1004 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1004 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1019 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2023 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      1004 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1004 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1019 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2023 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |      1004 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1004 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1019 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2023 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1004 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1004 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       910 |       957 |       978 |      1000 |      1038 |      1084 |      1414 |      1013 |
|                  jbird                   |       497 |       520 |       536 |       542 |       551 |       568 |      1050 |      1862 |
|                    Δ                     |      -413 |      -437 |      -442 |      -458 |      -487 |      -516 |      -364 |       849 |
|              Improvement %               |        45 |        46 |        45 |        46 |        47 |        48 |        26 |       849 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       912 |       958 |       980 |      1001 |      1039 |      1086 |      1333 |      1013 |
|                  jbird                   |       499 |       522 |       538 |       544 |       552 |       569 |      1033 |      1862 |
|                    Δ                     |      -413 |      -436 |      -442 |      -457 |      -487 |      -517 |      -300 |       849 |
|              Improvement %               |        45 |        46 |        45 |        46 |        47 |        48 |        23 |       849 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1098 |      1046 |      1022 |      1000 |       964 |       923 |       707 |      1013 |
|                  jbird                   |      2013 |      1922 |      1868 |      1846 |      1816 |      1762 |       953 |      1862 |
|                    Δ                     |       915 |       876 |       846 |       846 |       852 |       839 |       246 |       849 |
|              Improvement %               |        83 |        84 |        83 |        85 |        88 |        91 |        35 |       849 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1013 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1862 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1013 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1013 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1013 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1862 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       849 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       849 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1013 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1862 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       849 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       849 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1013 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1862 |
|                    Δ                     |       -12 |       -11 |       -11 |       -11 |       -11 |       -11 |       -12 |       849 |
|              Improvement %               |        48 |        44 |        44 |        44 |        44 |        44 |        46 |       849 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1013 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1862 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       849 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       849 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9176 |      9363 |      9454 |      9593 |      9732 |     10011 |     10259 |       106 |
|                  jbird                   |      4663 |      4911 |      5136 |      5657 |      5886 |      6454 |      6454 |       189 |
|                    Δ                     |     -4513 |     -4452 |     -4318 |     -3936 |     -3846 |     -3557 |     -3805 |        83 |
|              Improvement %               |        49 |        48 |        46 |        41 |        40 |        36 |        37 |        83 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9168 |      9363 |      9445 |      9593 |      9724 |     10002 |     10266 |       106 |
|                  jbird                   |      4664 |      4915 |      5136 |      5657 |      5878 |      6451 |      6460 |       189 |
|                    Δ                     |     -4504 |     -4448 |     -4309 |     -3936 |     -3846 |     -3551 |     -3806 |        83 |
|              Improvement %               |        49 |        48 |        46 |        41 |        40 |        36 |        37 |        83 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       109 |       107 |       106 |       104 |       103 |       100 |        97 |       106 |
|                  jbird                   |       214 |       204 |       195 |       177 |       170 |       155 |       155 |       189 |
|                    Δ                     |       105 |        97 |        89 |        73 |        67 |        55 |        58 |        83 |
|              Improvement %               |        96 |        91 |        84 |        70 |        65 |        55 |        60 |        83 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       106 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       189 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |        83 |
|              Improvement %               |       -13 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        83 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       106 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       189 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        83 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        83 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       106 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       189 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        83 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        83 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       248 |       249 |       249 |       249 |       249 |       249 |       249 |       106 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       129 |       130 |       189 |
|                    Δ                     |      -119 |      -120 |      -120 |      -120 |      -120 |      -120 |      -119 |        83 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |        83 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       106 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       189 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        83 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        83 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9434 |      9626 |      9765 |      9970 |     10060 |     10232 |     10299 |       102 |
|                  jbird                   |      5040 |      5263 |      5378 |      5485 |      5562 |      7205 |      8286 |       185 |
|                    Δ                     |     -4394 |     -4363 |     -4387 |     -4485 |     -4498 |     -3027 |     -2013 |        83 |
|              Improvement %               |        47 |        45 |        45 |        45 |        45 |        30 |        20 |        83 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9435 |      9617 |      9773 |      9961 |     10060 |     10232 |     10304 |       102 |
|                  jbird                   |      5041 |      5263 |      5378 |      5485 |      5554 |      6230 |      6629 |       185 |
|                    Δ                     |     -4394 |     -4354 |     -4395 |     -4476 |     -4506 |     -4002 |     -3675 |        83 |
|              Improvement %               |        47 |        45 |        45 |        45 |        45 |        39 |        36 |        83 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       106 |       104 |       102 |       100 |        99 |        98 |        97 |       102 |
|                  jbird                   |       198 |       190 |       186 |       182 |       180 |       139 |       121 |       185 |
|                    Δ                     |        92 |        86 |        84 |        82 |        81 |        41 |        24 |        83 |
|              Improvement %               |        87 |        83 |        82 |        82 |        82 |        42 |        25 |        83 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       102 |
|                  jbird                   |        43 |        45 |        45 |        46 |        46 |        46 |        46 |       185 |
|                    Δ                     |         5 |         5 |         5 |         6 |         6 |         6 |         6 |        83 |
|              Improvement %               |       -13 |       -12 |       -12 |       -15 |       -15 |       -15 |       -15 |        83 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       102 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       102 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        83 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       102 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       185 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        83 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        83 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       102 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       185 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        83 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        83 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       254 |       102 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       185 |
|                    Δ                     |      -118 |      -118 |      -118 |      -118 |      -118 |      -117 |      -118 |        83 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |        83 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       102 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       185 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        83 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        83 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       118 |       121 |       126 |       129 |       141 |       155 |      7995 |
|                  jbird                   |        59 |        64 |        65 |        65 |        67 |        70 |       117 |     14555 |
|                    Δ                     |       -52 |       -54 |       -56 |       -61 |       -62 |       -71 |       -38 |      6560 |
|              Improvement %               |        47 |        46 |        46 |        48 |        48 |        50 |        25 |      6560 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       120 |       123 |       128 |       131 |       138 |       149 |      7995 |
|                  jbird                   |        61 |        66 |        66 |        67 |        69 |        73 |        97 |     14555 |
|                    Δ                     |       -52 |       -54 |       -57 |       -61 |       -62 |       -65 |       -52 |      6560 |
|              Improvement %               |        46 |        45 |        46 |        48 |        47 |        47 |        35 |      6560 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8999 |      8487 |      8279 |      7935 |      7771 |      7099 |      6455 |      7995 |
|                  jbird                   |     16902 |     15663 |     15487 |     15287 |     14967 |     14343 |      8523 |     14555 |
|                    Δ                     |      7903 |      7176 |      7208 |      7352 |      7196 |      7244 |      2068 |      6560 |
|              Improvement %               |        88 |        85 |        87 |        93 |        93 |       102 |        32 |      6560 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      7995 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14555 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6560 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7995 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14555 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6560 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7995 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14555 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6560 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7995 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14555 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6560 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6560 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7995 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14555 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6560 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6560 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3107 |      3107 |      3107 |      3107 |      3107 |      3125 |      3154 |      7995 |
|                  jbird                   |      1636 |      1637 |      1637 |      1638 |      1638 |      1656 |      1684 |     14555 |
|                    Δ                     |     -1471 |     -1470 |     -1470 |     -1469 |     -1469 |     -1469 |     -1470 |      6560 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |      6560 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7995 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14555 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6560 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6560 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       119 |       123 |       127 |       130 |       144 |       161 |      7873 |
|                  jbird                   |        65 |        70 |        70 |        71 |        72 |        74 |       113 |     13502 |
|                    Δ                     |       -48 |       -49 |       -53 |       -56 |       -58 |       -70 |       -48 |      5629 |
|              Improvement %               |        42 |        41 |        43 |        44 |        45 |        49 |        30 |      5629 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       121 |       125 |       129 |       132 |       140 |       153 |      7873 |
|                  jbird                   |        66 |        71 |        72 |        73 |        73 |        77 |       101 |     13502 |
|                    Δ                     |       -49 |       -50 |       -53 |       -56 |       -59 |       -63 |       -52 |      5629 |
|              Improvement %               |        43 |        41 |        42 |        43 |        45 |        45 |        34 |      5629 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8859 |      8407 |      8151 |      7871 |      7667 |      6959 |      6214 |      7873 |
|                  jbird                   |     15494 |     14359 |     14255 |     14127 |     13991 |     13535 |      8882 |     13502 |
|                    Δ                     |      6635 |      5952 |      6104 |      6256 |      6324 |      6576 |      2668 |      5629 |
|              Improvement %               |        75 |        71 |        75 |        79 |        82 |        94 |        43 |      5629 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      7873 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5629 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5629 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7873 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5629 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5629 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7873 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5629 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5629 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7873 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13502 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5629 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5629 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7873 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13502 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      5629 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      5629 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3163 |      3164 |      3164 |      3164 |      3164 |      3183 |      3211 |      7873 |
|                  jbird                   |      1713 |      1715 |      1715 |      1716 |      1716 |      1734 |      1762 |     13502 |
|                    Δ                     |     -1450 |     -1449 |     -1449 |     -1448 |     -1448 |     -1449 |     -1449 |      5629 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        45 |      5629 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7873 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13502 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5629 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5629 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       405 |       435 |       447 |       468 |       477 |       495 |       507 |      2204 |
|                  jbird                   |        64 |        73 |        76 |        78 |        81 |        89 |       184 |     12568 |
|                    Δ                     |      -341 |      -362 |      -371 |      -390 |      -396 |      -406 |      -323 |     10364 |
|              Improvement %               |        84 |        83 |        83 |        83 |        83 |        82 |        64 |     10364 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       407 |       438 |       449 |       470 |       479 |       496 |       506 |      2204 |
|                  jbird                   |        66 |        75 |        78 |        80 |        83 |        90 |       154 |     12568 |
|                    Δ                     |      -341 |      -363 |      -371 |      -390 |      -396 |      -406 |      -352 |     10364 |
|              Improvement %               |        84 |        83 |        83 |        83 |        83 |        82 |        70 |     10364 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2466 |      2299 |      2239 |      2135 |      2099 |      2021 |      1973 |      2204 |
|                  jbird                   |     15656 |     13703 |     13191 |     12759 |     12375 |     11295 |      5438 |     12568 |
|                    Δ                     |     13190 |     11404 |     10952 |     10624 |     10276 |      9274 |      3465 |     10364 |
|              Improvement %               |       535 |       496 |       489 |       498 |       490 |       459 |       176 |     10364 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2204 |
|                  jbird                   |        30 |        31 |        32 |        32 |        32 |        32 |        32 |     12568 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |     10364 |
|              Improvement %               |         0 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |     10364 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2204 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12568 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10364 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10364 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2204 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12568 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10364 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10364 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2204 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12568 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10364 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     10364 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2204 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12568 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     10364 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     10364 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13312 |     13320 |     13320 |     13320 |     13320 |     13337 |     13437 |      2204 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2206 |     12568 |
|                    Δ                     |    -11358 |    -11365 |    -11365 |    -11365 |    -11365 |    -11367 |    -11231 |     10364 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        84 |     10364 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2204 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12568 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10364 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     10364 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8882 |      9355 |      9675 |      9929 |     10134 |     10396 |     10492 |       104 |
|                  jbird                   |      3449 |      3598 |      3645 |      3701 |      3744 |      3822 |      4047 |       274 |
|                    Δ                     |     -5433 |     -5757 |     -6030 |     -6228 |     -6390 |     -6574 |     -6445 |       170 |
|              Improvement %               |        61 |        62 |        62 |        63 |        63 |        63 |        61 |       170 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8889 |      9355 |      9675 |      9929 |     10134 |     10396 |     10490 |       104 |
|                  jbird                   |      3443 |      3596 |      3650 |      3701 |      3744 |      3824 |      4052 |       274 |
|                    Δ                     |     -5446 |     -5759 |     -6025 |     -6228 |     -6390 |     -6572 |     -6438 |       170 |
|              Improvement %               |        61 |        62 |        62 |        63 |        63 |        63 |        61 |       170 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       107 |       103 |       101 |        99 |        96 |        95 |       104 |
|                  jbird                   |       290 |       278 |       274 |       270 |       267 |       262 |       247 |       274 |
|                    Δ                     |       177 |       171 |       171 |       169 |       168 |       166 |       152 |       170 |
|              Improvement %               |       157 |       160 |       166 |       167 |       170 |       173 |       160 |       170 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        37 |        37 |        37 |        37 |        37 |        37 |       104 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       274 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       170 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       170 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       104 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       274 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       170 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       170 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       104 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       274 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       170 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       170 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       278 |       278 |       278 |       278 |       278 |       278 |       278 |       104 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       117 |       274 |
|                    Δ                     |      -161 |      -161 |      -161 |      -161 |      -161 |      -161 |      -161 |       170 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |       170 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       104 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       274 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       170 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       170 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        37 |        38 |        39 |        39 |        45 |       266 |     23968 |
|                  jbird                   |        20 |        22 |        23 |        23 |        23 |        24 |        44 |     37924 |
|                    Δ                     |       -15 |       -15 |       -15 |       -16 |       -16 |       -21 |      -222 |     13956 |
|              Improvement %               |        43 |        41 |        39 |        41 |        41 |        47 |        83 |     13956 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        40 |        41 |        41 |        48 |       132 |     23968 |
|                  jbird                   |        22 |        24 |        24 |        25 |        25 |        27 |        40 |     37924 |
|                    Δ                     |       -15 |       -14 |       -16 |       -16 |       -16 |       -21 |       -92 |     13956 |
|              Improvement %               |        41 |        37 |        40 |        39 |        39 |        44 |        70 |     13956 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        27 |        26 |        26 |        25 |        22 |         4 |     23968 |
|                  jbird                   |        49 |        45 |        44 |        44 |        44 |        41 |        23 |     37924 |
|                    Δ                     |        21 |        18 |        18 |        18 |        19 |        19 |        19 |     13956 |
|              Improvement %               |        75 |        67 |        69 |        69 |        76 |        86 |       475 |     13956 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     23968 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     37924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13956 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13956 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23968 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     37924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13956 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13956 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23968 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     37924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13956 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13956 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23968 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     37924 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     13956 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     13956 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     23968 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     37924 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     13956 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     13956 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1171 |      1171 |      1172 |      1172 |      1172 |      1176 |      1234 |     23968 |
|                  jbird                   |       557 |       557 |       557 |       558 |       558 |       568 |       594 |     37924 |
|                    Δ                     |      -614 |      -614 |      -615 |      -614 |      -614 |      -608 |      -640 |     13956 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13956 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23968 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     37924 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     13956 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     13956 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       292 |       310 |       319 |       332 |       340 |       355 |       372 |      3083 |
|                  jbird                   |        52 |        59 |        61 |        62 |        63 |        67 |        91 |     15554 |
|                    Δ                     |      -240 |      -251 |      -258 |      -270 |      -277 |      -288 |      -281 |     12471 |
|              Improvement %               |        82 |        81 |        81 |        81 |        81 |        81 |        76 |     12471 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       294 |       312 |       322 |       333 |       342 |       354 |       365 |      3083 |
|                  jbird                   |        54 |        61 |        63 |        64 |        65 |        69 |        94 |     15554 |
|                    Δ                     |      -240 |      -251 |      -259 |      -269 |      -277 |      -285 |      -271 |     12471 |
|              Improvement %               |        82 |        80 |        80 |        81 |        81 |        81 |        74 |     12471 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3423 |      3231 |      3131 |      3015 |      2939 |      2817 |      2692 |      3083 |
|                  jbird                   |     19292 |     16927 |     16399 |     16199 |     15895 |     14855 |     11039 |     15554 |
|                    Δ                     |     15869 |     13696 |     13268 |     13184 |     12956 |     12038 |      8347 |     12471 |
|              Improvement %               |       464 |       424 |       424 |       437 |       441 |       427 |       310 |     12471 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      3083 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15554 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12471 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3083 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15554 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12471 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3083 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15554 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12471 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3083 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     15554 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     12471 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     12471 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3083 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     15554 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     12471 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     12471 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8331 |      8331 |      8331 |      8331 |      8331 |      8352 |      8414 |      3083 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1781 |     15554 |
|                    Δ                     |     -6769 |     -6768 |     -6768 |     -6768 |     -6768 |     -6774 |     -6633 |     12471 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        79 |     12471 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3083 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     15554 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     12471 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     12471 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       157 |       168 |       172 |       178 |       181 |       195 |      4493 |      5657 |
|                  jbird                   |        33 |        36 |        37 |        38 |        39 |        44 |        77 |     24356 |
|                    Δ                     |      -124 |      -132 |      -135 |      -140 |      -142 |      -151 |     -4416 |     18699 |
|              Improvement %               |        79 |        79 |        78 |        79 |        78 |        77 |        98 |     18699 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       159 |       169 |       174 |       179 |       183 |       191 |       278 |      5657 |
|                  jbird                   |        35 |        38 |        39 |        40 |        41 |        46 |        78 |     24356 |
|                    Δ                     |      -124 |      -131 |      -135 |      -139 |      -142 |      -145 |      -200 |     18699 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        76 |        72 |     18699 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6369 |      5975 |      5823 |      5631 |      5527 |      5127 |       223 |      5657 |
|                  jbird                   |     30457 |     27535 |     27071 |     26495 |     25615 |     22783 |     13036 |     24356 |
|                    Δ                     |     24088 |     21560 |     21248 |     20864 |     20088 |     17656 |     12813 |     18699 |
|              Improvement %               |       378 |       361 |       365 |       371 |       363 |       344 |      5746 |     18699 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      5657 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24356 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18699 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18699 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5657 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24356 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18699 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18699 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5657 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24356 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18699 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18699 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5657 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24356 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     18699 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     18699 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5657 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24356 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     18699 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     18699 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4321 |      4321 |      4321 |      4321 |      4321 |      4342 |      4383 |      5657 |
|                  jbird                   |       947 |       947 |       947 |       948 |       948 |       948 |      1018 |     24356 |
|                    Δ                     |     -3374 |     -3374 |     -3374 |     -3373 |     -3373 |     -3394 |     -3365 |     18699 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        77 |     18699 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5657 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24356 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     18699 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     18699 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9042 |      9503 |      9799 |     10127 |     10335 |     11879 |     30959 |     75073 |
|                  jbird                   |      7500 |      8255 |      8375 |      8463 |      8583 |      8959 |     31542 |     84006 |
|                    Δ                     |     -1542 |     -1248 |     -1424 |     -1664 |     -1752 |     -2920 |       583 |      8933 |
|              Improvement %               |        17 |        13 |        15 |        16 |        17 |        25 |        -2 |      8933 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        12 |        12 |        12 |        14 |        57 |     75073 |
|                  jbird                   |         9 |        10 |        10 |        10 |        11 |        11 |        27 |     84006 |
|                    Δ                     |        -2 |        -1 |        -2 |        -2 |        -1 |        -3 |       -30 |      8933 |
|              Improvement %               |        18 |         9 |        17 |        17 |         8 |        21 |        53 |      8933 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       105 |       102 |        99 |        97 |        84 |        32 |     75073 |
|                  jbird                   |       133 |       121 |       119 |       118 |       117 |       112 |        32 |     84006 |
|                    Δ                     |        22 |        16 |        17 |        19 |        20 |        28 |         0 |      8933 |
|              Improvement %               |        20 |        15 |        17 |        19 |        21 |        33 |         0 |      8933 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     75073 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8933 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8933 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     75073 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8933 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8933 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     75073 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8933 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8933 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     75073 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84006 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |      8933 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |      8933 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     75073 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84006 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      8933 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |      8933 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       280 |     75073 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       245 |     84006 |
|                    Δ                     |       -48 |       -48 |       -48 |       -48 |       -48 |       -43 |       -35 |      8933 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        17 |        12 |      8933 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     75073 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84006 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |      8933 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |      8933 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1477 |      1546 |      1595 |      1636 |      1676 |      1744 |      1819 |       625 |
|                  jbird                   |       628 |       669 |       677 |       686 |       698 |       768 |      1310 |      1464 |
|                    Δ                     |      -849 |      -877 |      -918 |      -950 |      -978 |      -976 |      -509 |       839 |
|              Improvement %               |        57 |        57 |        58 |        58 |        58 |        56 |        28 |       839 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1479 |      1547 |      1596 |      1635 |      1676 |      1743 |      1820 |       625 |
|                  jbird                   |       630 |       671 |       679 |       688 |       698 |       763 |      1105 |      1464 |
|                    Δ                     |      -849 |      -876 |      -917 |      -947 |      -978 |      -980 |      -715 |       839 |
|              Improvement %               |        57 |        57 |        57 |        58 |        58 |        56 |        39 |       839 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       677 |       647 |       627 |       611 |       597 |       574 |       550 |       625 |
|                  jbird                   |      1592 |      1496 |      1478 |      1458 |      1433 |      1302 |       763 |      1464 |
|                    Δ                     |       915 |       849 |       851 |       847 |       836 |       728 |       213 |       839 |
|              Improvement %               |       135 |       131 |       136 |       139 |       140 |       127 |        39 |       839 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |       625 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1464 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       839 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       839 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       625 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       839 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       839 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       625 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       839 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       839 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       625 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1464 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       839 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       839 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       625 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1464 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       839 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       839 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       625 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1464 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       839 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        55 |        55 |       839 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       625 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1464 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       839 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       839 |

<p>
</details>

