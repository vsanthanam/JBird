
## Comparing results between 'ikigajson' and 'jbird'

```
Host 'Kepler.local' with 15 'arm64' processors with 24 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1795 |      1871 |      1909 |      1939 |      1962 |      2208 |      2495 |       522 |
|                  jbird                   |       883 |       917 |       934 |       962 |       976 |      1264 |      1515 |      1051 |
|                    Δ                     |      -912 |      -954 |      -975 |      -977 |      -986 |      -944 |      -980 |       529 |
|              Improvement %               |        51 |        51 |        51 |        50 |        50 |        43 |        39 |       529 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1797 |      1872 |      1912 |      1940 |      1962 |      2210 |      2501 |       522 |
|                  jbird                   |       885 |       919 |       936 |       963 |       976 |      1271 |      1520 |      1051 |
|                    Δ                     |      -912 |      -953 |      -976 |      -977 |      -986 |      -939 |      -981 |       529 |
|              Improvement %               |        51 |        51 |        51 |        50 |        50 |        42 |        39 |       529 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       557 |       535 |       524 |       516 |       510 |       453 |       401 |       522 |
|                  jbird                   |      1132 |      1091 |      1070 |      1039 |      1025 |       792 |       660 |      1051 |
|                    Δ                     |       575 |       556 |       546 |       523 |       515 |       339 |       259 |       529 |
|              Improvement %               |       103 |       104 |       104 |       101 |       101 |        75 |        65 |       529 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        36 |        36 |        36 |        36 |        36 |        36 |       522 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |      1051 |
|                    Δ                     |         3 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|              Improvement %               |        -9 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       522 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       522 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       522 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1051 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       529 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       529 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       522 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1051 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       529 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       529 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        51 |       522 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1051 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -25 |       529 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        49 |       529 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       522 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1051 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       529 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       529 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1834 |      1936 |      1989 |      2032 |      2053 |      2105 |      2175 |       504 |
|                  jbird                   |       989 |      1013 |      1038 |      1066 |      1096 |      1152 |      1166 |       955 |
|                    Δ                     |      -845 |      -923 |      -951 |      -966 |      -957 |      -953 |     -1009 |       451 |
|              Improvement %               |        46 |        48 |        48 |        48 |        47 |        45 |        46 |       451 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1836 |      1936 |      1989 |      2033 |      2055 |      2103 |      2178 |       504 |
|                  jbird                   |       990 |      1015 |      1039 |      1066 |      1097 |      1154 |      1173 |       955 |
|                    Δ                     |      -846 |      -921 |      -950 |      -967 |      -958 |      -949 |     -1005 |       451 |
|              Improvement %               |        46 |        48 |        48 |        48 |        47 |        45 |        46 |       451 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       545 |       516 |       503 |       492 |       487 |       475 |       460 |       504 |
|                  jbird                   |      1012 |       987 |       964 |       939 |       913 |       868 |       858 |       955 |
|                    Δ                     |       467 |       471 |       461 |       447 |       426 |       393 |       398 |       451 |
|              Improvement %               |        86 |        91 |        92 |        91 |        87 |        83 |        87 |       451 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        36 |        36 |        36 |        36 |        36 |        36 |       504 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       955 |
|                    Δ                     |         3 |         0 |         0 |         0 |         0 |         0 |         0 |       451 |
|              Improvement %               |        -9 |         0 |         0 |         0 |         0 |         0 |         0 |       451 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       504 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       451 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       451 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       504 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       451 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       451 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       504 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       451 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       451 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       504 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       451 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       451 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        52 |       504 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       955 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -25 |       451 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        48 |       451 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       504 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       451 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       451 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       445 |       462 |       474 |       483 |       489 |       510 |       528 |      2097 |
|                  jbird                   |       226 |       232 |       236 |       241 |       245 |       265 |       289 |      4159 |
|                    Δ                     |      -219 |      -230 |      -238 |      -242 |      -244 |      -245 |      -239 |      2062 |
|              Improvement %               |        49 |        50 |        50 |        50 |        50 |        48 |        45 |      2062 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       447 |       463 |       476 |       485 |       491 |       506 |       522 |      2097 |
|                  jbird                   |       228 |       233 |       237 |       243 |       247 |       261 |       285 |      4159 |
|                    Δ                     |      -219 |      -230 |      -239 |      -242 |      -244 |      -245 |      -237 |      2062 |
|              Improvement %               |        49 |        50 |        50 |        50 |        50 |        48 |        45 |      2062 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2247 |      2167 |      2109 |      2071 |      2045 |      1959 |      1893 |      2097 |
|                  jbird                   |      4419 |      4323 |      4247 |      4155 |      4079 |      3775 |      3461 |      4159 |
|                    Δ                     |      2172 |      2156 |      2138 |      2084 |      2034 |      1816 |      1568 |      2062 |
|              Improvement %               |        97 |        99 |       101 |       101 |        99 |        93 |        83 |      2062 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2097 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      4159 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2062 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      2062 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2062 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2062 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2062 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2062 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2097 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2062 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      2062 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2097 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2062 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2062 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12480 |     12485 |     12485 |     12485 |     12485 |     12501 |     12680 |      2097 |
|                  jbird                   |      6538 |      6541 |      6541 |      6541 |      6541 |      6558 |      6576 |      4159 |
|                    Δ                     |     -5942 |     -5944 |     -5944 |     -5944 |     -5944 |     -5943 |     -6104 |      2062 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      2062 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2097 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2062 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      2062 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       456 |       473 |       486 |       497 |       504 |       524 |       541 |      2044 |
|                  jbird                   |       249 |       256 |       261 |       264 |       268 |       293 |       307 |      3778 |
|                    Δ                     |      -207 |      -217 |      -225 |      -233 |      -236 |      -231 |      -234 |      1734 |
|              Improvement %               |        45 |        46 |        46 |        47 |        47 |        44 |        43 |      1734 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       457 |       475 |       488 |       498 |       505 |       520 |       535 |      2044 |
|                  jbird                   |       250 |       257 |       263 |       265 |       270 |       287 |       303 |      3778 |
|                    Δ                     |      -207 |      -218 |      -225 |      -233 |      -235 |      -233 |      -232 |      1734 |
|              Improvement %               |        45 |        46 |        46 |        47 |        47 |        45 |        43 |      1734 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2195 |      2115 |      2057 |      2014 |      1984 |      1911 |      1849 |      2044 |
|                  jbird                   |      4020 |      3913 |      3831 |      3793 |      3733 |      3411 |      3256 |      3778 |
|                    Δ                     |      1825 |      1798 |      1774 |      1779 |      1749 |      1500 |      1407 |      1734 |
|              Improvement %               |        83 |        85 |        86 |        88 |        88 |        78 |        76 |      1734 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2044 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      3778 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2044 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3778 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2044 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3778 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1734 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2044 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3778 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1734 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1734 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2044 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3778 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1734 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1734 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12711 |     12714 |     12714 |     12714 |     12722 |     12739 |     12957 |      2044 |
|                  jbird                   |      6850 |      6853 |      6853 |      6853 |      6853 |      6869 |      6888 |      3778 |
|                    Δ                     |     -5861 |     -5861 |     -5861 |     -5861 |     -5869 |     -5870 |     -6069 |      1734 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        47 |      1734 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2044 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3778 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1734 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1734 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       899 |       935 |       961 |       979 |       992 |      1012 |      1026 |      1040 |
|                  jbird                   |       454 |       471 |       477 |       483 |       490 |       515 |       592 |      2077 |
|                    Δ                     |      -445 |      -464 |      -484 |      -496 |      -502 |      -497 |      -434 |      1037 |
|              Improvement %               |        49 |        50 |        50 |        51 |        51 |        49 |        42 |      1037 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       901 |       937 |       962 |       980 |       992 |      1010 |      1019 |      1040 |
|                  jbird                   |       456 |       473 |       478 |       485 |       492 |       513 |       594 |      2077 |
|                    Δ                     |      -445 |      -464 |      -484 |      -495 |      -500 |      -497 |      -425 |      1037 |
|              Improvement %               |        49 |        50 |        50 |        51 |        50 |        49 |        42 |      1037 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1112 |      1069 |      1041 |      1022 |      1009 |       988 |       975 |      1040 |
|                  jbird                   |      2202 |      2123 |      2099 |      2071 |      2040 |      1942 |      1688 |      2077 |
|                    Δ                     |      1090 |      1054 |      1058 |      1049 |      1031 |       954 |       713 |      1037 |
|              Improvement %               |        98 |        99 |       102 |       103 |       102 |        97 |        73 |      1037 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      1040 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      2077 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1037 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      1037 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1037 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1037 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1037 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1037 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1040 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2077 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1037 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1037 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1040 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2077 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      1037 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1037 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1040 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2077 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |      1037 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1037 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1040 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2077 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      1037 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |      1037 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       913 |       942 |       971 |       988 |      1018 |      1054 |      1075 |      1026 |
|                  jbird                   |       495 |       522 |       528 |       534 |       542 |       566 |       627 |      1885 |
|                    Δ                     |      -418 |      -420 |      -443 |      -454 |      -476 |      -488 |      -448 |       859 |
|              Improvement %               |        46 |        45 |        46 |        46 |        47 |        46 |        42 |       859 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       915 |       944 |       973 |       989 |      1016 |      1054 |      1069 |      1026 |
|                  jbird                   |       496 |       524 |       529 |       535 |       544 |       561 |       625 |      1885 |
|                    Δ                     |      -419 |      -420 |      -444 |      -454 |      -472 |      -493 |      -444 |       859 |
|              Improvement %               |        46 |        44 |        46 |        46 |        46 |        47 |        42 |       859 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1095 |      1062 |      1030 |      1012 |       983 |       950 |       930 |      1026 |
|                  jbird                   |      2021 |      1917 |      1895 |      1875 |      1846 |      1766 |      1595 |      1885 |
|                    Δ                     |       926 |       855 |       865 |       863 |       863 |       816 |       665 |       859 |
|              Improvement %               |        85 |        81 |        84 |        85 |        88 |        86 |        72 |       859 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      1026 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1885 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       859 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       859 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1026 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1885 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       859 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       859 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1026 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1885 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       859 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       859 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1026 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1885 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       859 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       859 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1026 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1885 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       859 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       859 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1026 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1885 |
|                    Δ                     |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -12 |       859 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        46 |       859 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1026 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1885 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       859 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       859 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9156 |      9298 |      9413 |      9642 |      9765 |      9929 |     10064 |       106 |
|                  jbird                   |      4472 |      4592 |      4657 |      4817 |      4968 |      5108 |      5159 |       212 |
|                    Δ                     |     -4684 |     -4706 |     -4756 |     -4825 |     -4797 |     -4821 |     -4905 |       106 |
|              Improvement %               |        51 |        51 |        51 |        50 |        49 |        49 |        49 |       106 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9158 |      9298 |      9413 |      9642 |      9765 |      9929 |     10059 |       106 |
|                  jbird                   |      4474 |      4588 |      4653 |      4821 |      4977 |      5100 |      5160 |       212 |
|                    Δ                     |     -4684 |     -4710 |     -4760 |     -4821 |     -4788 |     -4829 |     -4899 |       106 |
|              Improvement %               |        51 |        51 |        51 |        50 |        49 |        49 |        49 |       106 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       109 |       108 |       106 |       104 |       102 |       101 |        99 |       106 |
|                  jbird                   |       224 |       218 |       215 |       208 |       201 |       196 |       194 |       212 |
|                    Δ                     |       115 |       110 |       109 |       104 |        99 |        95 |        95 |       106 |
|              Improvement %               |       106 |       102 |       103 |       100 |        97 |        94 |        96 |       106 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        41 |        43 |        43 |        43 |        43 |        43 |        43 |       106 |
|                  jbird                   |        46 |        48 |        48 |        48 |        48 |        48 |        48 |       212 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |       106 |
|              Improvement %               |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       106 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       106 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       212 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       106 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       106 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       106 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       212 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       106 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       106 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       249 |       249 |       249 |       249 |       249 |       249 |       250 |       106 |
|                  jbird                   |       130 |       130 |       130 |       130 |       130 |       130 |       131 |       212 |
|                    Δ                     |      -119 |      -119 |      -119 |      -119 |      -119 |      -119 |      -119 |       106 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       106 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       106 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       212 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |       106 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |       106 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9521 |      9658 |      9724 |      9880 |     10060 |     10322 |     10378 |       103 |
|                  jbird                   |      5037 |      5145 |      5210 |      5284 |      5374 |      5423 |      5452 |       192 |
|                    Δ                     |     -4484 |     -4513 |     -4514 |     -4596 |     -4686 |     -4899 |     -4926 |        89 |
|              Improvement %               |        47 |        47 |        46 |        47 |        47 |        47 |        47 |        89 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9519 |      9658 |      9724 |      9871 |     10052 |     10314 |     10384 |       103 |
|                  jbird                   |      5038 |      5140 |      5210 |      5276 |      5370 |      5419 |      5455 |       192 |
|                    Δ                     |     -4481 |     -4518 |     -4514 |     -4595 |     -4682 |     -4895 |     -4929 |        89 |
|              Improvement %               |        47 |        47 |        46 |        47 |        47 |        47 |        47 |        89 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       105 |       104 |       103 |       101 |        99 |        97 |        96 |       103 |
|                  jbird                   |       199 |       194 |       192 |       189 |       186 |       184 |       183 |       192 |
|                    Δ                     |        94 |        90 |        89 |        88 |        87 |        87 |        87 |        89 |
|              Improvement %               |        90 |        87 |        86 |        87 |        88 |        90 |        91 |        89 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        41 |        43 |        43 |        43 |        43 |        43 |        43 |       103 |
|                  jbird                   |        46 |        48 |        48 |        48 |        48 |        48 |        48 |       192 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |        89 |
|              Improvement %               |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        89 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        89 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        89 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       103 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        89 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        89 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       192 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        89 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        89 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       103 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       192 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        89 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        89 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       254 |       254 |       254 |       254 |       254 |       254 |       254 |       103 |
|                  jbird                   |       136 |       136 |       136 |       136 |       136 |       136 |       137 |       192 |
|                    Δ                     |      -118 |      -118 |      -118 |      -118 |      -118 |      -118 |      -117 |        89 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |        89 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       103 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       192 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        89 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        89 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       116 |       120 |       124 |       127 |       143 |       157 |      8078 |
|                  jbird                   |        59 |        60 |        62 |        63 |        65 |        81 |       109 |     15295 |
|                    Δ                     |       -52 |       -56 |       -58 |       -61 |       -62 |       -62 |       -48 |      7217 |
|              Improvement %               |        47 |        48 |        48 |        49 |        49 |        43 |        31 |      7217 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       112 |       118 |       122 |       125 |       129 |       139 |       151 |      8078 |
|                  jbird                   |        60 |        61 |        63 |        65 |        66 |        82 |       103 |     15295 |
|                    Δ                     |       -52 |       -57 |       -59 |       -60 |       -63 |       -57 |       -48 |      7217 |
|              Improvement %               |        46 |        48 |        48 |        48 |        49 |        41 |        32 |      7217 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9019 |      8599 |      8335 |      8103 |      7875 |      7003 |      6358 |      8078 |
|                  jbird                   |     17058 |     16703 |     16223 |     15831 |     15511 |     12391 |      9178 |     15295 |
|                    Δ                     |      8039 |      8104 |      7888 |      7728 |      7636 |      5388 |      2820 |      7217 |
|              Improvement %               |        89 |        94 |        95 |        95 |        97 |        77 |        44 |      7217 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      8078 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     15295 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7217 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7217 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8078 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15295 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7217 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7217 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8078 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15295 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7217 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7217 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8078 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15295 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7217 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7217 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8078 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15295 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      7217 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      7217 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3114 |      3115 |      3115 |      3115 |      3115 |      3129 |      3163 |      8078 |
|                  jbird                   |      1663 |      1664 |      1664 |      1664 |      1664 |      1678 |      1721 |     15295 |
|                    Δ                     |     -1451 |     -1451 |     -1451 |     -1451 |     -1451 |     -1451 |     -1442 |      7217 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |      7217 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8078 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15295 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      7217 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      7217 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       120 |       125 |       128 |       134 |       150 |       165 |      7773 |
|                  jbird                   |        64 |        66 |        67 |        71 |        72 |        80 |       107 |     13965 |
|                    Δ                     |       -51 |       -54 |       -58 |       -57 |       -62 |       -70 |       -58 |      6192 |
|              Improvement %               |        44 |        45 |        46 |        45 |        46 |        47 |        35 |      6192 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       117 |       122 |       126 |       130 |       136 |       146 |       164 |      7773 |
|                  jbird                   |        65 |        67 |        68 |        72 |        74 |        83 |       109 |     13965 |
|                    Δ                     |       -52 |       -55 |       -58 |       -58 |       -62 |       -63 |       -55 |      6192 |
|              Improvement %               |        44 |        45 |        46 |        45 |        46 |        43 |        34 |      6192 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8683 |      8319 |      8015 |      7787 |      7475 |      6679 |      6056 |      7773 |
|                  jbird                   |     15738 |     15255 |     14959 |     14127 |     13815 |     12487 |      9320 |     13965 |
|                    Δ                     |      7055 |      6936 |      6944 |      6340 |      6340 |      5808 |      3264 |      6192 |
|              Improvement %               |        81 |        83 |        87 |        81 |        85 |        87 |        54 |      6192 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      7773 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     13965 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6192 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6192 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7773 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13965 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6192 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6192 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7773 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13965 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6192 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6192 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7773 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13965 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6192 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6192 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7773 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13965 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6192 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6192 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3170 |      3170 |      3170 |      3170 |      3170 |      3187 |      3219 |      7773 |
|                  jbird                   |      1741 |      1742 |      1742 |      1742 |      1742 |      1757 |      1765 |     13965 |
|                    Δ                     |     -1429 |     -1428 |     -1428 |     -1428 |     -1428 |     -1430 |     -1454 |      6192 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |      6192 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7773 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13965 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6192 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6192 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       406 |       436 |       449 |       461 |       477 |       498 |       507 |      2207 |
|                  jbird                   |        61 |        62 |        64 |        67 |        68 |        76 |       119 |     14697 |
|                    Δ                     |      -345 |      -374 |      -385 |      -394 |      -409 |      -422 |      -388 |     12490 |
|              Improvement %               |        85 |        86 |        86 |        85 |        86 |        85 |        77 |     12490 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       408 |       438 |       450 |       462 |       477 |       499 |       507 |      2207 |
|                  jbird                   |        63 |        64 |        66 |        68 |        70 |        78 |       122 |     14697 |
|                    Δ                     |      -345 |      -374 |      -384 |      -394 |      -407 |      -421 |      -385 |     12490 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        84 |        76 |     12490 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2461 |      2293 |      2229 |      2171 |      2099 |      2010 |      1971 |      2207 |
|                  jbird                   |     16304 |     16039 |     15551 |     15023 |     14679 |     13143 |      8424 |     14697 |
|                    Δ                     |     13843 |     13746 |     13322 |     12852 |     12580 |     11133 |      6453 |     12490 |
|              Improvement %               |       562 |       599 |       598 |       592 |       599 |       554 |       327 |     12490 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2207 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     14697 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12490 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12490 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2207 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14697 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12490 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12490 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2207 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14697 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12490 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12490 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2207 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14697 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     12490 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     12490 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2207 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14697 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     12490 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     12490 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13322 |     13328 |     13328 |     13328 |     13328 |     13345 |     13495 |      2207 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1963 |      2288 |     14697 |
|                    Δ                     |    -11368 |    -11373 |    -11373 |    -11373 |    -11373 |    -11382 |    -11207 |     12490 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        83 |     12490 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2207 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14697 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     12490 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     12490 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8990 |      9322 |      9519 |      9798 |      9953 |     10084 |     10097 |       105 |
|                  jbird                   |      3256 |      3355 |      3420 |      3527 |      3627 |      3895 |      3917 |       289 |
|                    Δ                     |     -5734 |     -5967 |     -6099 |     -6271 |     -6326 |     -6189 |     -6180 |       184 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        61 |        61 |       184 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8991 |      9322 |      9511 |      9789 |      9953 |     10084 |     10095 |       105 |
|                  jbird                   |      3257 |      3357 |      3418 |      3529 |      3629 |      3891 |      3923 |       289 |
|                    Δ                     |     -5734 |     -5965 |     -6093 |     -6260 |     -6324 |     -6193 |     -6172 |       184 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        61 |        61 |       184 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       107 |       105 |       102 |       100 |        99 |        99 |       105 |
|                  jbird                   |       307 |       298 |       292 |       284 |       276 |       257 |       255 |       289 |
|                    Δ                     |       196 |       191 |       187 |       182 |       176 |       158 |       156 |       184 |
|              Improvement %               |       177 |       179 |       178 |       178 |       176 |       160 |       158 |       184 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       105 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       289 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       184 |
|              Improvement %               |        -3 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       184 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       289 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       184 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       184 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       105 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       289 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       184 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       184 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       280 |       280 |       280 |       280 |       280 |       281 |       105 |
|                  jbird                   |       120 |       120 |       120 |       120 |       120 |       120 |       120 |       289 |
|                    Δ                     |      -160 |      -160 |      -160 |      -160 |      -160 |      -160 |      -161 |       184 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        57 |        57 |       184 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       289 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       184 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       184 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        36 |        37 |        38 |        39 |        40 |        44 |        95 |     23829 |
|                  jbird                   |        20 |        21 |        21 |        22 |        23 |        28 |       858 |     39958 |
|                    Δ                     |       -16 |       -16 |       -17 |       -17 |       -17 |       -16 |       763 |     16129 |
|              Improvement %               |        44 |        43 |        45 |        44 |        42 |        36 |      -803 |     16129 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        39 |        40 |        41 |        42 |        47 |        89 |     23829 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        30 |       127 |     39958 |
|                    Δ                     |       -15 |       -17 |       -17 |       -17 |       -18 |       -17 |        38 |     16129 |
|              Improvement %               |        41 |        44 |        42 |        41 |        43 |        36 |       -43 |     16129 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        27 |        26 |        25 |        25 |        23 |        11 |     23829 |
|                  jbird                   |        49 |        48 |        47 |        45 |        44 |        36 |         1 |     39958 |
|                    Δ                     |        21 |        21 |        21 |        20 |        19 |        13 |       -10 |     16129 |
|              Improvement %               |        75 |        78 |        81 |        80 |        76 |        57 |       -91 |     16129 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     23829 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     39958 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16129 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16129 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23829 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39958 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16129 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16129 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23829 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39958 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16129 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16129 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23829 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39958 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16129 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16129 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     23829 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     39958 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     16129 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     16129 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1177 |      1178 |      1178 |      1178 |      1178 |      1182 |      1219 |     23829 |
|                  jbird                   |       572 |       573 |       573 |       573 |       573 |       583 |       666 |     39958 |
|                    Δ                     |      -605 |      -605 |      -605 |      -605 |      -605 |      -599 |      -553 |     16129 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        45 |     16129 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23829 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39958 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     16129 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     16129 |

<p>
</details>

### Parse (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1695 |      1795 |      1843 |      1868 |      1898 |      1965 |      2001 |       544 |
|                  jbird                   |      1166 |      1200 |      1215 |      1248 |      1299 |      1497 |      3137 |       805 |
|                    Δ                     |      -529 |      -595 |      -628 |      -620 |      -599 |      -468 |      1136 |       261 |
|              Improvement %               |        31 |        33 |        34 |        33 |        32 |        24 |       -57 |       261 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1696 |      1796 |      1844 |      1870 |      1903 |      1966 |      1993 |       544 |
|                  jbird                   |      1168 |      1202 |      1217 |      1249 |      1300 |      1490 |      2235 |       805 |
|                    Δ                     |      -528 |      -594 |      -627 |      -621 |      -603 |      -476 |       242 |       261 |
|              Improvement %               |        31 |        33 |        34 |        33 |        32 |        24 |       -12 |       261 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       590 |       557 |       543 |       535 |       527 |       509 |       500 |       544 |
|                  jbird                   |       857 |       834 |       823 |       801 |       770 |       668 |       319 |       805 |
|                    Δ                     |       267 |       277 |       280 |       266 |       243 |       159 |      -181 |       261 |
|              Improvement %               |        45 |        50 |        52 |        50 |        46 |        31 |       -36 |       261 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        35 |        35 |        35 |        35 |        35 |        35 |       544 |
|                  jbird                   |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       805 |
|                    Δ                     |         2 |         3 |         3 |         3 |         3 |         3 |         3 |       261 |
|              Improvement %               |        -6 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       261 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       544 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       805 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       261 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       261 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       544 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       805 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       261 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       261 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       544 |
|                  jbird                   |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |       805 |
|                    Δ                     |      5646 |      5646 |      5646 |      5646 |      5646 |      5646 |      5646 |       261 |
|              Improvement %               |    -51327 |    -51327 |    -51327 |    -51327 |    -51327 |    -51327 |    -51327 |       261 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2074 |      2074 |      2074 |      2074 |      2074 |      2074 |      2074 |       544 |
|                  jbird                   |      3821 |      3821 |      3821 |      3821 |      3821 |      3821 |      3821 |       805 |
|                    Δ                     |      1747 |      1747 |      1747 |      1747 |      1747 |      1747 |      1747 |       261 |
|              Improvement %               |       -84 |       -84 |       -84 |       -84 |       -84 |       -84 |       -84 |       261 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       544 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       805 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -20 |       261 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        42 |       261 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       544 |
|                  jbird                   |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |       805 |
|                    Δ                     |      5646 |      5646 |      5646 |      5646 |      5646 |      5646 |      5646 |       261 |
|              Improvement %               |    -51327 |    -51327 |    -51327 |    -51327 |    -51327 |    -51327 |    -51327 |       261 |

<p>
</details>

### Parse (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       247 |       250 |       253 |       254 |       257 |       282 |       326 |      3894 |
|                  jbird                   |       323 |       329 |       337 |       346 |       354 |       437 |       543 |      2900 |
|                    Δ                     |        76 |        79 |        84 |        92 |        97 |       155 |       217 |      -994 |
|              Improvement %               |       -31 |       -32 |       -33 |       -36 |       -38 |       -55 |       -67 |      -994 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       249 |       251 |       254 |       255 |       259 |       276 |       324 |      3894 |
|                  jbird                   |       324 |       331 |       339 |       347 |       355 |       437 |       545 |      2900 |
|                    Δ                     |        75 |        80 |        85 |        92 |        96 |       161 |       221 |      -994 |
|              Improvement %               |       -30 |       -32 |       -33 |       -36 |       -37 |       -58 |       -68 |      -994 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4045 |      4005 |      3959 |      3941 |      3887 |      3551 |      3071 |      3894 |
|                  jbird                   |      3099 |      3037 |      2967 |      2895 |      2825 |      2287 |      1840 |      2900 |
|                    Δ                     |      -946 |      -968 |      -992 |     -1046 |     -1062 |     -1264 |     -1231 |      -994 |
|              Improvement %               |       -23 |       -24 |       -25 |       -27 |       -27 |       -36 |       -40 |      -994 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      3894 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      2900 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -994 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3894 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2900 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -994 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3894 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2900 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -994 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      3894 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      2900 |
|                    Δ                     |       910 |       910 |       910 |       910 |       910 |       910 |       910 |      -994 |
|              Improvement %               |    -18200 |    -18200 |    -18200 |    -18200 |    -18200 |    -18200 |    -18200 |      -994 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       277 |       277 |       277 |       277 |       277 |       277 |       277 |      3894 |
|                  jbird                   |       278 |       278 |       278 |       278 |       278 |       278 |       278 |      2900 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      -994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -994 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4795 |      4796 |      4796 |      4796 |      4796 |      4813 |      4905 |      3894 |
|                  jbird                   |      7508 |      7512 |      7512 |      7512 |      7512 |      7528 |      7567 |      2900 |
|                    Δ                     |      2713 |      2716 |      2716 |      2716 |      2716 |      2715 |      2662 |      -994 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -56 |       -54 |      -994 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      3894 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      2900 |
|                    Δ                     |       910 |       910 |       910 |       910 |       910 |       910 |       910 |      -994 |
|              Improvement %               |    -18200 |    -18200 |    -18200 |    -18200 |    -18200 |    -18200 |    -18200 |      -994 |

<p>
</details>

### Parse (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2228 |      2308 |      2361 |      2406 |      2439 |      2515 |      2541 |       423 |
|                  jbird                   |      1393 |      1419 |      1432 |      1449 |      1461 |      1503 |      1600 |       695 |
|                    Δ                     |      -835 |      -889 |      -929 |      -957 |      -978 |     -1012 |      -941 |       272 |
|              Improvement %               |        37 |        39 |        39 |        40 |        40 |        40 |        37 |       272 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2229 |      2308 |      2363 |      2406 |      2441 |      2517 |      2533 |       423 |
|                  jbird                   |      1394 |      1421 |      1433 |      1449 |      1462 |      1506 |      1603 |       695 |
|                    Δ                     |      -835 |      -887 |      -930 |      -957 |      -979 |     -1011 |      -930 |       272 |
|              Improvement %               |        37 |        38 |        39 |        40 |        40 |        40 |        37 |       272 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       449 |       434 |       424 |       416 |       410 |       398 |       394 |       423 |
|                  jbird                   |       718 |       705 |       699 |       690 |       684 |       665 |       625 |       695 |
|                    Δ                     |       269 |       271 |       275 |       274 |       274 |       267 |       231 |       272 |
|              Improvement %               |        60 |        62 |        65 |        66 |        67 |        67 |        59 |       272 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        35 |        35 |        35 |        35 |        35 |        35 |       423 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       695 |
|                    Δ                     |         3 |         1 |         1 |         1 |         1 |         1 |         1 |       272 |
|              Improvement %               |        -9 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       272 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       423 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       423 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       423 |
|                  jbird                   |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |       695 |
|                    Δ                     |      7552 |      7552 |      7552 |      7552 |      7552 |      7552 |      7552 |       272 |
|              Improvement %               |    -68655 |    -68655 |    -68655 |    -68655 |    -68655 |    -68655 |    -68655 |       272 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2074 |      2074 |      2074 |      2074 |      2074 |      2074 |      2074 |       423 |
|                  jbird                   |      2365 |      2365 |      2365 |      2365 |      2365 |      2365 |      2365 |       695 |
|                    Δ                     |       291 |       291 |       291 |       291 |       291 |       291 |       291 |       272 |
|              Improvement %               |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       272 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       423 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       695 |
|                    Δ                     |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       272 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       272 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       423 |
|                  jbird                   |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |       695 |
|                    Δ                     |      7552 |      7552 |      7552 |      7552 |      7552 |      7552 |      7552 |       272 |
|              Improvement %               |    -68655 |    -68655 |    -68655 |    -68655 |    -68655 |    -68655 |    -68655 |       272 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       290 |       301 |       310 |       322 |       336 |       353 |      6021 |      3144 |
|                  jbird                   |        51 |        55 |        56 |        56 |        56 |        63 |        92 |     17007 |
|                    Δ                     |      -239 |      -246 |      -254 |      -266 |      -280 |      -290 |     -5929 |     13863 |
|              Improvement %               |        82 |        82 |        82 |        83 |        83 |        82 |        98 |     13863 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       291 |       303 |       311 |       324 |       337 |       351 |       399 |      3144 |
|                  jbird                   |        53 |        56 |        57 |        58 |        58 |        65 |        96 |     17007 |
|                    Δ                     |      -238 |      -247 |      -254 |      -266 |      -279 |      -286 |      -303 |     13863 |
|              Improvement %               |        82 |        82 |        82 |        82 |        83 |        81 |        76 |     13863 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3450 |      3323 |      3231 |      3105 |      2979 |      2837 |       166 |      3144 |
|                  jbird                   |     19465 |     18335 |     18031 |     17807 |     17727 |     15783 |     10816 |     17007 |
|                    Δ                     |     16015 |     15012 |     14800 |     14702 |     14748 |     12946 |     10650 |     13863 |
|              Improvement %               |       464 |       452 |       458 |       473 |       495 |       456 |      6416 |     13863 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      3144 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     17007 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     13863 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     13863 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3144 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17007 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13863 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13863 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3144 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17007 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13863 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13863 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3144 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17007 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13863 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13863 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3144 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17007 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     13863 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     13863 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8336 |      8339 |      8339 |      8339 |      8344 |      8356 |      8415 |      3144 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1563 |      1732 |     17007 |
|                    Δ                     |     -6774 |     -6776 |     -6776 |     -6776 |     -6781 |     -6793 |     -6683 |     13863 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        79 |     13863 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3144 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17007 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13863 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13863 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       158 |       163 |       169 |       172 |       178 |       194 |      6150 |      5768 |
|                  jbird                   |        32 |        35 |        36 |        37 |        40 |        43 |        87 |     25434 |
|                    Δ                     |      -126 |      -128 |      -133 |      -135 |      -138 |      -151 |     -6063 |     19666 |
|              Improvement %               |        80 |        79 |        79 |        78 |        78 |        78 |        99 |     19666 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       160 |       165 |       171 |       174 |       180 |       190 |       249 |      5768 |
|                  jbird                   |        34 |        36 |        37 |        39 |        41 |        45 |        88 |     25434 |
|                    Δ                     |      -126 |      -129 |      -134 |      -135 |      -139 |      -145 |      -161 |     19666 |
|              Improvement %               |        79 |        78 |        78 |        78 |        77 |        76 |        65 |     19666 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6314 |      6123 |      5915 |      5815 |      5631 |      5159 |       163 |      5768 |
|                  jbird                   |     30849 |     28927 |     28143 |     26975 |     25327 |     23279 |     11533 |     25434 |
|                    Δ                     |     24535 |     22804 |     22228 |     21160 |     19696 |     18120 |     11370 |     19666 |
|              Improvement %               |       389 |       372 |       376 |       364 |       350 |       351 |      6975 |     19666 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      5768 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     25434 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19666 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5768 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25434 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19666 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5768 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25434 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19666 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5768 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25434 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     19666 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     19666 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5768 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     25434 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     19666 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     19666 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4323 |      4325 |      4325 |      4325 |      4325 |      4342 |      4372 |      5768 |
|                  jbird                   |       947 |       947 |       947 |       947 |       948 |       948 |      1036 |     25434 |
|                    Δ                     |     -3376 |     -3378 |     -3378 |     -3378 |     -3377 |     -3394 |     -3336 |     19666 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        76 |     19666 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5768 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25434 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     19666 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     19666 |

<p>
</details>

### Parse (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4416 |      4667 |      4875 |      4959 |      5211 |      5419 |     37459 |    123284 |
|                  jbird                   |      4833 |      5167 |      5375 |      5543 |      5711 |      6167 |     33542 |    117285 |
|                    Δ                     |       417 |       500 |       500 |       584 |       500 |       748 |     -3917 |     -5999 |
|              Improvement %               |        -9 |       -11 |       -10 |       -12 |       -10 |       -14 |        10 |     -5999 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      5916 |      6251 |      6503 |      6627 |      6875 |      7295 |     53874 |    123284 |
|                  jbird                   |      6375 |      6751 |      6959 |      7167 |      7375 |      8003 |     22583 |    117285 |
|                    Δ                     |       459 |       500 |       456 |       540 |       500 |       708 |    -31291 |     -5999 |
|              Improvement %               |        -8 |        -8 |        -7 |        -8 |        -7 |       -10 |        58 |     -5999 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       226 |       214 |       205 |       202 |       192 |       185 |        27 |    123284 |
|                  jbird                   |       207 |       194 |       186 |       180 |       175 |       162 |        30 |    117285 |
|                    Δ                     |       -19 |       -20 |       -19 |       -22 |       -17 |       -23 |         3 |     -5999 |
|              Improvement %               |        -8 |        -9 |        -9 |       -11 |        -9 |       -12 |        11 |     -5999 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    123284 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    117285 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5999 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5999 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    123284 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    117285 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5999 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5999 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    123284 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    117285 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5999 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -5999 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |    123284 |
|                  jbird                   |        40 |        40 |        40 |        40 |        40 |        40 |        40 |    117285 |
|                    Δ                     |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     -5999 |
|              Improvement %               |      -900 |      -900 |      -900 |      -900 |      -900 |      -900 |      -900 |     -5999 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|          Malloc (bytes total) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      5248 |      5248 |      5248 |      5248 |      5248 |      5248 |      5248 |    123284 |
|                  jbird                   |     17048 |     17048 |     17048 |     17048 |     17048 |     17048 |     17048 |    117285 |
|                    Δ                     |     11800 |     11800 |     11800 |     11800 |     11800 |     11800 |     11800 |     -5999 |
|              Improvement %               |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |     -5999 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       110 |       110 |       110 |       110 |       110 |       130 |    123284 |
|                  jbird                   |       128 |       129 |       129 |       129 |       129 |       129 |       149 |    117285 |
|                    Δ                     |        18 |        19 |        19 |        19 |        19 |        19 |        19 |     -5999 |
|              Improvement %               |       -16 |       -17 |       -17 |       -17 |       -17 |       -17 |       -15 |     -5999 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |    123284 |
|                  jbird                   |        40 |        40 |        40 |        40 |        40 |        40 |        40 |    117285 |
|                    Δ                     |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     -5999 |
|              Improvement %               |      -900 |      -900 |      -900 |      -900 |      -900 |      -900 |      -900 |     -5999 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9000 |      9463 |      9799 |     10007 |     10255 |     10711 |   6001500 |     76804 |
|                  jbird                   |      7625 |      7959 |      8127 |      8215 |      8463 |      8919 |     32292 |     87187 |
|                    Δ                     |     -1375 |     -1504 |     -1672 |     -1792 |     -1792 |     -1792 |  -5969208 |     10383 |
|              Improvement %               |        15 |        16 |        17 |        18 |        17 |        17 |        99 |     10383 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10541 |     11007 |     11375 |     11631 |     11919 |     12503 |     50792 |     76804 |
|                  jbird                   |      9249 |      9631 |      9791 |      9919 |     10215 |     10839 |     25708 |     87187 |
|                    Δ                     |     -1292 |     -1376 |     -1584 |     -1712 |     -1704 |     -1664 |    -25084 |     10383 |
|              Improvement %               |        12 |        13 |        14 |        15 |        14 |        13 |        49 |     10383 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       106 |       102 |       100 |        98 |        93 |         0 |     76804 |
|                  jbird                   |       131 |       126 |       123 |       122 |       118 |       112 |        31 |     87187 |
|                    Δ                     |        20 |        20 |        21 |        22 |        20 |        19 |        31 |     10383 |
|              Improvement %               |        18 |        19 |        21 |        22 |        20 |        20 |         0 |     10383 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     76804 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     87187 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10383 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10383 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76804 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87187 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10383 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10383 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76804 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87187 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10383 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10383 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     76804 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87187 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10383 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     10383 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     76804 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     87187 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     10383 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10383 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       280 |     76804 |
|                  jbird                   |       207 |       207 |       207 |       207 |       207 |       207 |       249 |     87187 |
|                    Δ                     |       -46 |       -46 |       -46 |       -46 |       -46 |       -46 |       -31 |     10383 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        11 |     10383 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     76804 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87187 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10383 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     10383 |

<p>
</details>

### Parse (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4489 |      4694 |      4796 |      4858 |      4956 |      5116 |      5163 |       209 |
|                  jbird                   |      1830 |      1888 |      1965 |      1992 |      2011 |      2066 |      2230 |       513 |
|                    Δ                     |     -2659 |     -2806 |     -2831 |     -2866 |     -2945 |     -3050 |     -2933 |       304 |
|              Improvement %               |        59 |        60 |        59 |        59 |        59 |        60 |        57 |       304 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4490 |      4694 |      4788 |      4862 |      4956 |      5120 |      5165 |       209 |
|                  jbird                   |      1832 |      1889 |      1967 |      1993 |      2013 |      2068 |      2233 |       513 |
|                    Δ                     |     -2658 |     -2805 |     -2821 |     -2869 |     -2943 |     -3052 |     -2932 |       304 |
|              Improvement %               |        59 |        60 |        59 |        59 |        59 |        60 |        57 |       304 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       223 |       213 |       209 |       206 |       202 |       195 |       194 |       209 |
|                  jbird                   |       546 |       530 |       509 |       502 |       497 |       484 |       448 |       513 |
|                    Δ                     |       323 |       317 |       300 |       296 |       295 |       289 |       254 |       304 |
|              Improvement %               |       145 |       149 |       144 |       144 |       146 |       148 |       131 |       304 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        34 |        38 |        38 |        38 |        38 |        38 |        38 |       209 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       513 |
|                    Δ                     |         4 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |
|              Improvement %               |       -12 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       209 |
|                  jbird                   |     14903 |     14903 |     14903 |     14903 |     14903 |     14903 |     14903 |       513 |
|                    Δ                     |     14891 |     14891 |     14891 |     14891 |     14891 |     14891 |     14891 |       304 |
|              Improvement %               |   -124092 |   -124092 |   -124092 |   -124092 |   -124092 |   -124092 |   -124092 |       304 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4171 |      4171 |      4171 |      4171 |      4171 |      4171 |      4171 |       209 |
|                  jbird                   |      4042 |      4042 |      4042 |      4042 |      4042 |      4042 |      4042 |       513 |
|                    Δ                     |      -129 |      -129 |      -129 |      -129 |      -129 |      -129 |      -129 |       304 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       304 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       126 |       126 |       126 |       126 |       126 |       126 |       126 |       209 |
|                  jbird                   |        46 |        46 |        46 |        46 |        46 |        46 |        47 |       513 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -79 |       304 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |       304 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       209 |
|                  jbird                   |     14903 |     14903 |     14903 |     14903 |     14903 |     14903 |     14903 |       513 |
|                    Δ                     |     14891 |     14891 |     14891 |     14891 |     14891 |     14891 |     14891 |       304 |
|              Improvement %               |   -124092 |   -124092 |   -124092 |   -124092 |   -124092 |   -124092 |   -124092 |       304 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1490 |      1533 |      1572 |      1608 |      1657 |      1713 |      2140 |       632 |
|                  jbird                   |       624 |       640 |       647 |       654 |       666 |       703 |       772 |      1532 |
|                    Δ                     |      -866 |      -893 |      -925 |      -954 |      -991 |     -1010 |     -1368 |       900 |
|              Improvement %               |        58 |        58 |        59 |        59 |        60 |        59 |        64 |       900 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1491 |      1534 |      1573 |      1609 |      1656 |      1711 |      1940 |       632 |
|                  jbird                   |       626 |       642 |       649 |       656 |       666 |       699 |       775 |      1532 |
|                    Δ                     |      -865 |      -892 |      -924 |      -953 |      -990 |     -1012 |     -1165 |       900 |
|              Improvement %               |        58 |        58 |        59 |        59 |        60 |        59 |        60 |       900 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       671 |       653 |       636 |       622 |       604 |       584 |       467 |       632 |
|                  jbird                   |      1602 |      1564 |      1547 |      1530 |      1502 |      1423 |      1296 |      1532 |
|                    Δ                     |       931 |       911 |       911 |       908 |       898 |       839 |       829 |       900 |
|              Improvement %               |       139 |       140 |       143 |       146 |       149 |       144 |       178 |       900 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        35 |        35 |        35 |        35 |        35 |        35 |       632 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1532 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       632 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       632 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       900 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       632 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1532 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       900 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       900 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       632 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1532 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       900 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       900 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       632 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |      1532 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       900 |
|              Improvement %               |        55 |        55 |        55 |        55 |        55 |        55 |        55 |       900 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       632 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1532 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       900 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       900 |

<p>
</details>

### Parse (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       112 |       113 |       116 |       118 |       132 |       208 |      8486 |
|                  jbird                   |       150 |       154 |       155 |       157 |       166 |       180 |       252 |      6236 |
|                    Δ                     |        39 |        42 |        42 |        41 |        48 |        48 |        44 |     -2250 |
|              Improvement %               |       -35 |       -38 |       -37 |       -35 |       -41 |       -36 |       -21 |     -2250 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       112 |       114 |       115 |       117 |       120 |       133 |       210 |      8486 |
|                  jbird                   |       151 |       155 |       157 |       159 |       168 |       178 |       254 |      6236 |
|                    Δ                     |        39 |        41 |        42 |        42 |        48 |        45 |        44 |     -2250 |
|              Improvement %               |       -35 |       -36 |       -37 |       -36 |       -40 |       -34 |       -21 |     -2250 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9023 |      8895 |      8823 |      8647 |      8471 |      7567 |      4819 |      8486 |
|                  jbird                   |      6680 |      6511 |      6455 |      6359 |      6035 |      5547 |      3972 |      6236 |
|                    Δ                     |     -2343 |     -2384 |     -2368 |     -2288 |     -2436 |     -2020 |      -847 |     -2250 |
|              Improvement %               |       -26 |       -27 |       -27 |       -26 |       -29 |       -27 |       -18 |     -2250 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      8486 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      6236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -2250 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -2250 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8486 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -2250 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -2250 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8486 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -2250 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -2250 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      8486 |
|                  jbird                   |       914 |       914 |       914 |       914 |       914 |       914 |       914 |      6236 |
|                    Δ                     |       909 |       909 |       909 |       909 |       909 |       909 |       909 |     -2250 |
|              Improvement %               |    -18180 |    -18180 |    -18180 |    -18180 |    -18180 |    -18180 |    -18180 |     -2250 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       277 |       277 |       277 |       277 |       277 |       277 |       277 |      8486 |
|                  jbird                   |       277 |       277 |       277 |       277 |       277 |       277 |       277 |      6236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -2250 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -2250 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2496 |      2497 |      2497 |      2497 |      2497 |      2513 |      2731 |      8486 |
|                  jbird                   |      3682 |      3684 |      3684 |      3684 |      3684 |      3701 |      3706 |      6236 |
|                    Δ                     |      1186 |      1187 |      1187 |      1187 |      1187 |      1188 |       975 |     -2250 |
|              Improvement %               |       -48 |       -48 |       -48 |       -48 |       -48 |       -47 |       -36 |     -2250 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      8486 |
|                  jbird                   |       914 |       914 |       914 |       914 |       914 |       914 |       914 |      6236 |
|                    Δ                     |       909 |       909 |       909 |       909 |       909 |       909 |       909 |     -2250 |
|              Improvement %               |    -18180 |    -18180 |    -18180 |    -18180 |    -18180 |    -18180 |    -18180 |     -2250 |

<p>
</details>

