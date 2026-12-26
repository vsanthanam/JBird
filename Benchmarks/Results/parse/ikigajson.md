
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
|                ikigajson                 |      1905 |      1934 |      1958 |      2004 |      2045 |      2185 |      2487 |       505 |
|                  jbird                   |       836 |       856 |       874 |       899 |       909 |      1078 |      6767 |      1114 |
|                    Δ                     |     -1069 |     -1078 |     -1084 |     -1105 |     -1136 |     -1107 |      4280 |       609 |
|              Improvement %               |        56 |        56 |        55 |        55 |        56 |        51 |      -172 |       609 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1907 |      1935 |      1955 |      1999 |      2047 |      2191 |      2491 |       505 |
|                  jbird                   |       838 |       858 |       876 |       901 |       911 |      1079 |      1286 |      1114 |
|                    Δ                     |     -1069 |     -1077 |     -1079 |     -1098 |     -1136 |     -1112 |     -1205 |       609 |
|              Improvement %               |        56 |        56 |        55 |        55 |        55 |        51 |        48 |       609 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       525 |       517 |       511 |       499 |       489 |       458 |       402 |       505 |
|                  jbird                   |      1196 |      1169 |      1144 |      1112 |      1100 |       928 |       148 |      1114 |
|                    Δ                     |       671 |       652 |       633 |       613 |       611 |       470 |      -254 |       609 |
|              Improvement %               |       128 |       126 |       124 |       123 |       125 |       103 |       -63 |       609 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        36 |        36 |        36 |        36 |        36 |        36 |       505 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |      1114 |
|                    Δ                     |         3 |         1 |         1 |         1 |         1 |         1 |         1 |       609 |
|              Improvement %               |        -9 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       609 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1114 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       609 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1114 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       609 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       505 |
|                  jbird                   |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |      1114 |
|                    Δ                     |     10525 |     10525 |     10525 |     10525 |     10525 |     10525 |     10525 |       609 |
|              Improvement %               |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |       609 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       505 |
|                  jbird                   |      4430 |      4430 |      4430 |      4430 |      4430 |      4430 |      4430 |      1114 |
|                    Δ                     |      1831 |      1831 |      1831 |      1831 |      1831 |      1831 |      1831 |       609 |
|              Improvement %               |       -70 |       -70 |       -70 |       -70 |       -70 |       -70 |       -70 |       609 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        51 |       505 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1114 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -27 |       -28 |       609 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        54 |        55 |       609 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       505 |
|                  jbird                   |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |      1114 |
|                    Δ                     |     10525 |     10525 |     10525 |     10525 |     10525 |     10525 |     10525 |       609 |
|              Improvement %               |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |       609 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1967 |      2006 |      2024 |      2054 |      2091 |      2114 |      2197 |       491 |
|                  jbird                   |       973 |       988 |      1012 |      1054 |      1115 |      1148 |      1167 |       960 |
|                    Δ                     |      -994 |     -1018 |     -1012 |     -1000 |      -976 |      -966 |     -1030 |       469 |
|              Improvement %               |        51 |        51 |        50 |        49 |        47 |        46 |        47 |       469 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1969 |      2008 |      2024 |      2050 |      2092 |      2111 |      2199 |       491 |
|                  jbird                   |       974 |       990 |      1009 |      1056 |      1115 |      1150 |      1172 |       960 |
|                    Δ                     |      -995 |     -1018 |     -1015 |      -994 |      -977 |      -961 |     -1027 |       469 |
|              Improvement %               |        51 |        51 |        50 |        48 |        47 |        46 |        47 |       469 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       508 |       499 |       494 |       487 |       478 |       473 |       455 |       491 |
|                  jbird                   |      1028 |      1012 |       988 |       949 |       897 |       871 |       857 |       960 |
|                    Δ                     |       520 |       513 |       494 |       462 |       419 |       398 |       402 |       469 |
|              Improvement %               |       102 |       103 |       100 |        95 |        88 |        84 |        88 |       469 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        36 |        36 |        36 |        36 |        36 |        36 |       491 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |       960 |
|                    Δ                     |         3 |         1 |         1 |         1 |         1 |         1 |         1 |       469 |
|              Improvement %               |        -9 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       469 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       491 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       469 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       469 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       491 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       469 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       469 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       491 |
|                  jbird                   |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |       960 |
|                    Δ                     |     10525 |     10525 |     10525 |     10525 |     10525 |     10525 |     10525 |       469 |
|              Improvement %               |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |       469 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       491 |
|                  jbird                   |      4627 |      4627 |      4627 |      4627 |      4627 |      4627 |      4627 |       960 |
|                    Δ                     |      2028 |      2028 |      2028 |      2028 |      2028 |      2028 |      2028 |       469 |
|              Improvement %               |       -78 |       -78 |       -78 |       -78 |       -78 |       -78 |       -78 |       469 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        52 |       491 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       960 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -27 |       -28 |       469 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        54 |       469 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       491 |
|                  jbird                   |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |       960 |
|                    Δ                     |     10525 |     10525 |     10525 |     10525 |     10525 |     10525 |     10525 |       469 |
|              Improvement %               |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |    -95682 |       469 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       476 |       486 |       493 |       511 |       524 |       548 |       591 |      1986 |
|                  jbird                   |       213 |       227 |       231 |       242 |       260 |       272 |      6070 |      4152 |
|                    Δ                     |      -263 |      -259 |      -262 |      -269 |      -264 |      -276 |      5479 |      2166 |
|              Improvement %               |        55 |        53 |        53 |        53 |        50 |        50 |      -927 |      2166 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       478 |       488 |       495 |       513 |       525 |       547 |       561 |      1986 |
|                  jbird                   |       215 |       228 |       232 |       244 |       262 |       272 |       297 |      4152 |
|                    Δ                     |      -263 |      -260 |      -263 |      -269 |      -263 |      -275 |      -264 |      2166 |
|              Improvement %               |        55 |        53 |        53 |        52 |        50 |        50 |        47 |      2166 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2102 |      2057 |      2028 |      1957 |      1911 |      1826 |      1692 |      1986 |
|                  jbird                   |      4688 |      4415 |      4339 |      4127 |      3841 |      3685 |       165 |      4152 |
|                    Δ                     |      2586 |      2358 |      2311 |      2170 |      1930 |      1859 |     -1527 |      2166 |
|              Improvement %               |       123 |       115 |       114 |       111 |       101 |       102 |       -90 |      2166 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      1986 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      4152 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2166 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      2166 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1986 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2166 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2166 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1986 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2166 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2166 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1986 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      4152 |
|                    Δ                     |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      2166 |
|              Improvement %               |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |      2166 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      1986 |
|                  jbird                   |      1130 |      1130 |      1130 |      1130 |      1130 |      1130 |      1130 |      4152 |
|                    Δ                     |       497 |       497 |       497 |       497 |       497 |       497 |       497 |      2166 |
|              Improvement %               |       -79 |       -79 |       -79 |       -79 |       -79 |       -79 |       -79 |      2166 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12480 |     12485 |     12485 |     12485 |     12501 |     12509 |     12681 |      1986 |
|                  jbird                   |      5797 |      5800 |      5800 |      5800 |      5800 |      5816 |      5876 |      4152 |
|                    Δ                     |     -6683 |     -6685 |     -6685 |     -6685 |     -6701 |     -6693 |     -6805 |      2166 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        54 |        54 |      2166 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1986 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      4152 |
|                    Δ                     |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      2166 |
|              Improvement %               |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |      2166 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       485 |       497 |       502 |       508 |       517 |       539 |       884 |      1966 |
|                  jbird                   |       244 |       258 |       259 |       265 |       280 |       289 |       320 |      3742 |
|                    Δ                     |      -241 |      -239 |      -243 |      -243 |      -237 |      -250 |      -564 |      1776 |
|              Improvement %               |        50 |        48 |        48 |        48 |        46 |        46 |        64 |      1776 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       487 |       498 |       504 |       510 |       517 |       538 |       761 |      1966 |
|                  jbird                   |       246 |       260 |       261 |       268 |       281 |       290 |       311 |      3742 |
|                    Δ                     |      -241 |      -238 |      -243 |      -242 |      -236 |      -248 |      -450 |      1776 |
|              Improvement %               |        49 |        48 |        48 |        47 |        46 |        46 |        59 |      1776 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2061 |      2014 |      1992 |      1968 |      1935 |      1858 |      1131 |      1966 |
|                  jbird                   |      4092 |      3877 |      3855 |      3769 |      3575 |      3461 |      3123 |      3742 |
|                    Δ                     |      2031 |      1863 |      1863 |      1801 |      1640 |      1603 |      1992 |      1776 |
|              Improvement %               |        99 |        93 |        94 |        92 |        85 |        86 |       176 |      1776 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      1966 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      3742 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1776 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1776 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1966 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3742 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1776 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1776 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1966 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3742 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1776 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1776 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1966 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      3742 |
|                    Δ                     |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      1776 |
|              Improvement %               |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |      1776 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      1966 |
|                  jbird                   |      1179 |      1179 |      1179 |      1179 |      1179 |      1179 |      1179 |      3742 |
|                    Δ                     |       546 |       546 |       546 |       546 |       546 |       546 |       546 |      1776 |
|              Improvement %               |       -86 |       -86 |       -86 |       -86 |       -86 |       -86 |       -86 |      1776 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12711 |     12714 |     12714 |     12714 |     12722 |     12739 |     12996 |      1966 |
|                  jbird                   |      6047 |      6054 |      6054 |      6054 |      6054 |      6070 |      6145 |      3742 |
|                    Δ                     |     -6664 |     -6660 |     -6660 |     -6660 |     -6668 |     -6669 |     -6851 |      1776 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        53 |      1776 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1966 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      3742 |
|                    Δ                     |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      2641 |      1776 |
|              Improvement %               |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |    -29344 |      1776 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       955 |       971 |       984 |       997 |      1007 |      1026 |      1071 |      1011 |
|                  jbird                   |       430 |       440 |       446 |       457 |       462 |       482 |       491 |      2209 |
|                    Δ                     |      -525 |      -531 |      -538 |      -540 |      -545 |      -544 |      -580 |      1198 |
|              Improvement %               |        55 |        55 |        55 |        54 |        54 |        53 |        54 |      1198 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       956 |       973 |       985 |       998 |      1008 |      1022 |      1066 |      1011 |
|                  jbird                   |       431 |       442 |       447 |       458 |       463 |       478 |       495 |      2209 |
|                    Δ                     |      -525 |      -531 |      -538 |      -540 |      -545 |      -544 |      -571 |      1198 |
|              Improvement %               |        55 |        55 |        55 |        54 |        54 |        53 |        54 |      1198 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1047 |      1030 |      1017 |      1004 |       994 |       975 |       934 |      1011 |
|                  jbird                   |      2328 |      2273 |      2245 |      2191 |      2165 |      2077 |      2035 |      2209 |
|                    Δ                     |      1281 |      1243 |      1228 |      1187 |      1171 |      1102 |      1101 |      1198 |
|              Improvement %               |       122 |       121 |       121 |       118 |       118 |       113 |       118 |      1198 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        35 |        35 |        35 |        35 |        35 |        35 |      1011 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      2209 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1198 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1198 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1011 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1198 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1011 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1198 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1011 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      2209 |
|                    Δ                     |      5269 |      5269 |      5269 |      5269 |      5269 |      5269 |      5269 |      1198 |
|              Improvement %               |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |      1198 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1011 |
|                  jbird                   |      2224 |      2224 |      2224 |      2224 |      2224 |      2224 |      2224 |      2209 |
|                    Δ                     |       936 |       936 |       936 |       936 |       936 |       936 |       936 |      1198 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |      1198 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1011 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      2209 |
|                    Δ                     |       -13 |       -13 |       -13 |       -13 |       -13 |       -13 |       -13 |      1198 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |      1198 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1011 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      2209 |
|                    Δ                     |      5269 |      5269 |      5269 |      5269 |      5269 |      5269 |      5269 |      1198 |
|              Improvement %               |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |      1198 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       967 |       981 |       987 |      1005 |      1018 |      1037 |      1083 |      1003 |
|                  jbird                   |       491 |       499 |       505 |       526 |       533 |       551 |       579 |      1940 |
|                    Δ                     |      -476 |      -482 |      -482 |      -479 |      -485 |      -486 |      -504 |       937 |
|              Improvement %               |        49 |        49 |        49 |        48 |        48 |        47 |        47 |       937 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       969 |       983 |       989 |      1004 |      1019 |      1035 |      1087 |      1003 |
|                  jbird                   |       492 |       500 |       507 |       527 |       535 |       547 |       573 |      1940 |
|                    Δ                     |      -477 |      -483 |      -482 |      -477 |      -484 |      -488 |      -514 |       937 |
|              Improvement %               |        49 |        49 |        49 |        48 |        47 |        47 |        47 |       937 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1034 |      1020 |      1013 |       996 |       982 |       964 |       923 |      1003 |
|                  jbird                   |      2038 |      2006 |      1980 |      1903 |      1877 |      1816 |      1727 |      1940 |
|                    Δ                     |      1004 |       986 |       967 |       907 |       895 |       852 |       804 |       937 |
|              Improvement %               |        97 |        97 |        95 |        91 |        91 |        88 |        87 |       937 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        35 |        35 |        35 |        35 |        35 |        35 |      1003 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1940 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       937 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       937 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1003 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       937 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       937 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1003 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       937 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       937 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1003 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      1940 |
|                    Δ                     |      5269 |      5269 |      5269 |      5269 |      5269 |      5269 |      5269 |       937 |
|              Improvement %               |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |       937 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1003 |
|                  jbird                   |      2323 |      2323 |      2323 |      2323 |      2323 |      2323 |      2323 |      1940 |
|                    Δ                     |      1035 |      1035 |      1035 |      1035 |      1035 |      1035 |      1035 |       937 |
|              Improvement %               |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       937 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1003 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      1940 |
|                    Δ                     |       -13 |       -13 |       -13 |       -13 |       -13 |       -13 |       -14 |       937 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        54 |       937 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1003 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      1940 |
|                    Δ                     |      5269 |      5269 |      5269 |      5269 |      5269 |      5269 |      5269 |       937 |
|              Improvement %               |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |    -52690 |       937 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9788 |      9945 |     10002 |     10060 |     10109 |     10297 |     10319 |       100 |
|                  jbird                   |      4292 |      4375 |      4542 |      4727 |      4780 |      4911 |      5070 |       219 |
|                    Δ                     |     -5496 |     -5570 |     -5460 |     -5333 |     -5329 |     -5386 |     -5249 |       119 |
|              Improvement %               |        56 |        56 |        55 |        53 |        53 |        52 |        51 |       119 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9790 |      9945 |      9994 |     10060 |     10109 |     10289 |     10314 |       100 |
|                  jbird                   |      4294 |      4379 |      4547 |      4731 |      4780 |      4903 |      5073 |       219 |
|                    Δ                     |     -5496 |     -5566 |     -5447 |     -5329 |     -5329 |     -5386 |     -5241 |       119 |
|              Improvement %               |        56 |        56 |        55 |        53 |        53 |        52 |        51 |       119 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       102 |       101 |       100 |        99 |        99 |        97 |        97 |       100 |
|                  jbird                   |       233 |       229 |       220 |       212 |       209 |       204 |       197 |       219 |
|                    Δ                     |       131 |       128 |       120 |       113 |       110 |       107 |       100 |       119 |
|              Improvement %               |       128 |       127 |       120 |       114 |       111 |       110 |       103 |       119 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        41 |        43 |        43 |        43 |        43 |        43 |        43 |       100 |
|                  jbird                   |        49 |        51 |        51 |        51 |        51 |        51 |        51 |       219 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       119 |
|              Improvement %               |       -20 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       119 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       119 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       119 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       119 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       119 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       100 |
|                  jbird                   |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |       219 |
|                    Δ                     |     52573 |     52573 |     52573 |     52573 |     52573 |     52573 |     52573 |       119 |
|              Improvement %               |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |       119 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       100 |
|                  jbird                   |        22 |        22 |        22 |        22 |        22 |        22 |        22 |       219 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |       119 |
|              Improvement %               |       -47 |       -47 |       -47 |       -47 |       -47 |       -47 |       -47 |       119 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       249 |       249 |       249 |       249 |       249 |       249 |       250 |       100 |
|                  jbird                   |       115 |       115 |       115 |       115 |       115 |       115 |       115 |       219 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -135 |       119 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        54 |        54 |       119 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       100 |
|                  jbird                   |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |       219 |
|                    Δ                     |     52573 |     52573 |     52573 |     52573 |     52573 |     52573 |     52573 |       119 |
|              Improvement %               |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |       119 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9794 |      9921 |      9986 |     10060 |     10117 |     10199 |     10259 |       100 |
|                  jbird                   |      4885 |      4952 |      5038 |      5140 |      5243 |      5382 |      5408 |       198 |
|                    Δ                     |     -4909 |     -4969 |     -4948 |     -4920 |     -4874 |     -4817 |     -4851 |        98 |
|              Improvement %               |        50 |        50 |        50 |        49 |        48 |        47 |        47 |        98 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9800 |      9921 |      9986 |     10060 |     10109 |     10199 |     10252 |       100 |
|                  jbird                   |      4886 |      4956 |      5038 |      5136 |      5247 |      5378 |      5408 |       198 |
|                    Δ                     |     -4914 |     -4965 |     -4948 |     -4924 |     -4862 |     -4821 |     -4844 |        98 |
|              Improvement %               |        50 |        50 |        50 |        49 |        48 |        47 |        47 |        98 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       102 |       101 |       100 |        99 |        99 |        97 |        97 |       100 |
|                  jbird                   |       205 |       202 |       199 |       195 |       191 |       186 |       185 |       198 |
|                    Δ                     |       103 |       101 |        99 |        96 |        92 |        89 |        88 |        98 |
|              Improvement %               |       101 |       100 |        99 |        97 |        93 |        92 |        91 |        98 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        41 |        43 |        43 |        43 |        43 |        43 |        43 |       100 |
|                  jbird                   |        49 |        51 |        51 |        51 |        51 |        51 |        51 |       198 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |        98 |
|              Improvement %               |       -20 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       100 |
|                  jbird                   |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |       198 |
|                    Δ                     |     52573 |     52573 |     52573 |     52573 |     52573 |     52573 |     52573 |        98 |
|              Improvement %               |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |        98 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       100 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       198 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |        98 |
|              Improvement %               |       -53 |       -53 |       -53 |       -53 |       -53 |       -53 |       -53 |        98 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       254 |       254 |       254 |       254 |       254 |       254 |       255 |       100 |
|                  jbird                   |       120 |       120 |       120 |       120 |       120 |       120 |       121 |       198 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |        98 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        98 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       100 |
|                  jbird                   |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |       198 |
|                    Δ                     |     52573 |     52573 |     52573 |     52573 |     52573 |     52573 |     52573 |        98 |
|              Improvement %               |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |   -404408 |        98 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       120 |       122 |       123 |       124 |       126 |       142 |       158 |      7856 |
|                  jbird                   |        56 |        57 |        59 |        59 |        61 |        66 |        94 |     16101 |
|                    Δ                     |       -64 |       -65 |       -64 |       -65 |       -65 |       -76 |       -64 |      8245 |
|              Improvement %               |        53 |        53 |        52 |        52 |        52 |        54 |        41 |      8245 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       122 |       124 |       125 |       126 |       127 |       138 |       156 |      7856 |
|                  jbird                   |        57 |        59 |        60 |        61 |        62 |        69 |        84 |     16101 |
|                    Δ                     |       -65 |       -65 |       -65 |       -65 |       -65 |       -69 |       -72 |      8245 |
|              Improvement %               |        53 |        52 |        52 |        52 |        51 |        50 |        46 |      8245 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8328 |      8179 |      8115 |      8067 |      7959 |      7039 |      6341 |      7856 |
|                  jbird                   |     17937 |     17439 |     17055 |     16879 |     16511 |     15135 |     10648 |     16101 |
|                    Δ                     |      9609 |      9260 |      8940 |      8812 |      8552 |      8096 |      4307 |      8245 |
|              Improvement %               |       115 |       113 |       110 |       109 |       107 |       115 |        68 |      8245 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      7856 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     16101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8245 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8245 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7856 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8245 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8245 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7856 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8245 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8245 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7856 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     16101 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |      8245 |
|              Improvement %               |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |      8245 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7856 |
|                  jbird                   |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     16101 |
|                    Δ                     |       167 |       167 |       167 |       167 |       167 |       167 |       167 |      8245 |
|              Improvement %               |      -118 |      -118 |      -118 |      -118 |      -118 |      -118 |      -118 |      8245 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3114 |      3115 |      3115 |      3115 |      3115 |      3129 |      3162 |      7856 |
|                  jbird                   |      1484 |      1485 |      1486 |      1486 |      1486 |      1493 |      1521 |     16101 |
|                    Δ                     |     -1630 |     -1630 |     -1629 |     -1629 |     -1629 |     -1636 |     -1641 |      8245 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |      8245 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7856 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     16101 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |      8245 |
|              Improvement %               |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |      8245 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       121 |       125 |       126 |       127 |       129 |       146 |       161 |      7699 |
|                  jbird                   |        61 |        65 |        67 |        68 |        69 |        76 |       100 |     14210 |
|                    Δ                     |       -60 |       -60 |       -59 |       -59 |       -60 |       -70 |       -61 |      6511 |
|              Improvement %               |        50 |        48 |        47 |        46 |        47 |        48 |        38 |      6511 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       123 |       127 |       127 |       128 |       131 |       141 |       163 |      7699 |
|                  jbird                   |        62 |        67 |        69 |        70 |        71 |        78 |        93 |     14210 |
|                    Δ                     |       -61 |       -60 |       -58 |       -58 |       -60 |       -63 |       -70 |      6511 |
|              Improvement %               |        50 |        47 |        46 |        45 |        46 |        45 |        43 |      6511 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8247 |      8003 |      7955 |      7895 |      7767 |      6863 |      6211 |      7699 |
|                  jbird                   |     16427 |     15319 |     14911 |     14695 |     14535 |     13191 |     10013 |     14210 |
|                    Δ                     |      8180 |      7316 |      6956 |      6800 |      6768 |      6328 |      3802 |      6511 |
|              Improvement %               |        99 |        91 |        87 |        86 |        87 |        92 |        61 |      6511 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      7699 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     14210 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6511 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6511 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7699 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14210 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6511 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6511 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7699 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14210 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6511 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6511 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7699 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     14210 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |      6511 |
|              Improvement %               |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |      6511 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7699 |
|                  jbird                   |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     14210 |
|                    Δ                     |       167 |       167 |       167 |       167 |       167 |       167 |       167 |      6511 |
|              Improvement %               |      -118 |      -118 |      -118 |      -118 |      -118 |      -118 |      -118 |      6511 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3170 |      3170 |      3170 |      3170 |      3170 |      3187 |      3219 |      7699 |
|                  jbird                   |      1547 |      1548 |      1548 |      1548 |      1548 |      1559 |      1578 |     14210 |
|                    Δ                     |     -1623 |     -1622 |     -1622 |     -1622 |     -1622 |     -1628 |     -1641 |      6511 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      6511 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7699 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     14210 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |      6511 |
|              Improvement %               |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |     -9529 |      6511 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       428 |       438 |       445 |       455 |       461 |       481 |       505 |      2219 |
|                  jbird                   |        50 |        56 |        57 |        59 |        60 |        72 |       256 |     16419 |
|                    Δ                     |      -378 |      -382 |      -388 |      -396 |      -401 |      -409 |      -249 |     14200 |
|              Improvement %               |        88 |        87 |        87 |        87 |        87 |        85 |        49 |     14200 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       430 |       439 |       447 |       456 |       462 |       483 |       508 |      2219 |
|                  jbird                   |        52 |        57 |        59 |        60 |        62 |        71 |       263 |     16419 |
|                    Δ                     |      -378 |      -382 |      -388 |      -396 |      -400 |      -412 |      -245 |     14200 |
|              Improvement %               |        88 |        87 |        87 |        87 |        87 |        85 |        48 |     14200 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2334 |      2287 |      2251 |      2199 |      2173 |      2079 |      1980 |      2219 |
|                  jbird                   |     19900 |     17983 |     17535 |     17087 |     16623 |     13847 |      3899 |     16419 |
|                    Δ                     |     17566 |     15696 |     15284 |     14888 |     14450 |     11768 |      1919 |     14200 |
|              Improvement %               |       753 |       686 |       679 |       677 |       665 |       566 |        97 |     14200 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2219 |
|                  jbird                   |        33 |        34 |        35 |        35 |        35 |        35 |        35 |     16419 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |     14200 |
|              Improvement %               |         0 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |     14200 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2219 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16419 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14200 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14200 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2219 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16419 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14200 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14200 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2219 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16419 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     14200 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     14200 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2219 |
|                  jbird                   |       551 |       551 |       551 |       551 |       551 |       551 |       551 |     16419 |
|                    Δ                     |       115 |       115 |       115 |       115 |       115 |       115 |       115 |     14200 |
|              Improvement %               |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |     14200 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13322 |     13328 |     13328 |     13328 |     13328 |     13345 |     13462 |      2219 |
|                  jbird                   |      1586 |      1586 |      1586 |      1586 |      1586 |      1602 |      1865 |     16419 |
|                    Δ                     |    -11736 |    -11742 |    -11742 |    -11742 |    -11742 |    -11743 |    -11597 |     14200 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        86 |     14200 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2219 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16419 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     14200 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     14200 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9180 |      9347 |      9511 |      9855 |      9961 |     10037 |     10037 |       105 |
|                  jbird                   |      3502 |      3572 |      3668 |      3717 |      3764 |      3869 |      3911 |       274 |
|                    Δ                     |     -5678 |     -5775 |     -5843 |     -6138 |     -6197 |     -6168 |     -6126 |       169 |
|              Improvement %               |        62 |        62 |        61 |        62 |        62 |        61 |        61 |       169 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9182 |      9339 |      9511 |      9855 |      9961 |     10034 |     10034 |       105 |
|                  jbird                   |      3503 |      3572 |      3668 |      3719 |      3766 |      3860 |      3904 |       274 |
|                    Δ                     |     -5679 |     -5767 |     -5843 |     -6136 |     -6195 |     -6174 |     -6130 |       169 |
|              Improvement %               |        62 |        62 |        61 |        62 |        62 |        62 |        61 |       169 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       109 |       107 |       105 |       102 |       100 |       100 |       100 |       105 |
|                  jbird                   |       286 |       280 |       273 |       269 |       266 |       258 |       256 |       274 |
|                    Δ                     |       177 |       173 |       168 |       167 |       166 |       158 |       156 |       169 |
|              Improvement %               |       162 |       162 |       160 |       164 |       166 |       158 |       156 |       169 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        41 |        41 |        41 |        41 |        41 |        41 |       105 |
|                  jbird                   |        42 |        44 |        44 |        44 |        44 |        44 |        44 |       274 |
|                    Δ                     |         4 |         3 |         3 |         3 |         3 |         3 |         3 |       169 |
|              Improvement %               |       -11 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       169 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       169 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       169 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       169 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       169 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     56087 |     56087 |     56087 |     56087 |     56087 |     56087 |     56087 |       274 |
|                    Δ                     |     56074 |     56074 |     56074 |     56074 |     56074 |     56074 |     56074 |       169 |
|              Improvement %               |   -431338 |   -431338 |   -431338 |   -431338 |   -431338 |   -431338 |   -431338 |       169 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       105 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       274 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       169 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       169 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       280 |       280 |       280 |       280 |       280 |       281 |       105 |
|                  jbird                   |       115 |       116 |       116 |       116 |       116 |       116 |       116 |       274 |
|                    Δ                     |      -165 |      -164 |      -164 |      -164 |      -164 |      -164 |      -165 |       169 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       169 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     56087 |     56087 |     56087 |     56087 |     56087 |     56087 |     56087 |       274 |
|                    Δ                     |     56074 |     56074 |     56074 |     56074 |     56074 |     56074 |     56074 |       169 |
|              Improvement %               |   -431338 |   -431338 |   -431338 |   -431338 |   -431338 |   -431338 |   -431338 |       169 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        39 |        39 |        40 |        43 |        73 |     23696 |
|                  jbird                   |        21 |        22 |        23 |        23 |        24 |        26 |        53 |     38148 |
|                    Δ                     |       -16 |       -16 |       -16 |       -16 |       -16 |       -17 |       -20 |     14452 |
|              Improvement %               |        43 |        42 |        41 |        41 |        40 |        40 |        27 |     14452 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        39 |        40 |        40 |        41 |        42 |        44 |        68 |     23696 |
|                  jbird                   |        22 |        24 |        24 |        25 |        26 |        28 |        51 |     38148 |
|                    Δ                     |       -17 |       -16 |       -16 |       -16 |       -16 |       -16 |       -17 |     14452 |
|              Improvement %               |        44 |        40 |        40 |        39 |        38 |        36 |        25 |     14452 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        27 |        26 |        26 |        26 |        25 |        24 |        14 |     23696 |
|                  jbird                   |        48 |        45 |        44 |        43 |        42 |        39 |        19 |     38148 |
|                    Δ                     |        21 |        19 |        18 |        17 |        17 |        15 |         5 |     14452 |
|              Improvement %               |        78 |        73 |        69 |        65 |        68 |        62 |        36 |     14452 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     23696 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     38148 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14452 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14452 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23696 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38148 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14452 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14452 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23696 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38148 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14452 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14452 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23696 |
|                  jbird                   |       169 |       169 |       169 |       169 |       169 |       169 |       169 |     38148 |
|                    Δ                     |       165 |       165 |       165 |       165 |       165 |       165 |       165 |     14452 |
|              Improvement %               |     -4125 |     -4125 |     -4125 |     -4125 |     -4125 |     -4125 |     -4125 |     14452 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     23696 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     38148 |
|                    Δ                     |       129 |       129 |       129 |       129 |       129 |       129 |       129 |     14452 |
|              Improvement %               |       -96 |       -96 |       -96 |       -96 |       -96 |       -96 |       -96 |     14452 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1177 |      1178 |      1178 |      1178 |      1178 |      1178 |      1266 |     23696 |
|                  jbird                   |       578 |       579 |       579 |       579 |       579 |       588 |       613 |     38148 |
|                    Δ                     |      -599 |      -599 |      -599 |      -599 |      -599 |      -590 |      -653 |     14452 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        50 |        52 |     14452 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     23696 |
|                  jbird                   |       169 |       169 |       169 |       169 |       169 |       169 |       169 |     38148 |
|                    Δ                     |       165 |       165 |       165 |       165 |       165 |       165 |       165 |     14452 |
|              Improvement %               |     -4125 |     -4125 |     -4125 |     -4125 |     -4125 |     -4125 |     -4125 |     14452 |

<p>
</details>

### Parse (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1829 |      1866 |      1881 |      1912 |      1927 |      1939 |      2008 |       529 |
|                  jbird                   |      1168 |      1198 |      1220 |      1264 |      1289 |      1394 |      1498 |       808 |
|                    Δ                     |      -661 |      -668 |      -661 |      -648 |      -638 |      -545 |      -510 |       279 |
|              Improvement %               |        36 |        36 |        35 |        34 |        33 |        28 |        25 |       279 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1831 |      1868 |      1882 |      1910 |      1927 |      1938 |      2011 |       529 |
|                  jbird                   |      1170 |      1200 |      1221 |      1265 |      1290 |      1400 |      1501 |       808 |
|                    Δ                     |      -661 |      -668 |      -661 |      -645 |      -637 |      -538 |      -510 |       279 |
|              Improvement %               |        36 |        36 |        35 |        34 |        33 |        28 |        25 |       279 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       547 |       536 |       532 |       523 |       519 |       516 |       498 |       529 |
|                  jbird                   |       856 |       835 |       820 |       791 |       776 |       718 |       668 |       808 |
|                    Δ                     |       309 |       299 |       288 |       268 |       257 |       202 |       170 |       279 |
|              Improvement %               |        56 |        56 |        54 |        51 |        50 |        39 |        34 |       279 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        34 |        35 |        35 |        35 |        35 |        35 |        35 |       529 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       808 |
|                    Δ                     |         2 |         3 |         3 |         3 |         3 |         3 |         3 |       279 |
|              Improvement %               |        -6 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       279 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       808 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       279 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       808 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       279 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       529 |
|                  jbird                   |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |       808 |
|                    Δ                     |      5658 |      5658 |      5658 |      5658 |      5658 |      5658 |      5658 |       279 |
|              Improvement %               |    -51436 |    -51436 |    -51436 |    -51436 |    -51436 |    -51436 |    -51436 |       279 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2074 |      2074 |      2074 |      2074 |      2074 |      2074 |      2074 |       529 |
|                  jbird                   |      4904 |      4904 |      4904 |      4904 |      4904 |      4904 |      4904 |       808 |
|                    Δ                     |      2830 |      2830 |      2830 |      2830 |      2830 |      2830 |      2830 |       279 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |       279 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       529 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        26 |       808 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -22 |       279 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        46 |       279 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       529 |
|                  jbird                   |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |       808 |
|                    Δ                     |      5658 |      5658 |      5658 |      5658 |      5658 |      5658 |      5658 |       279 |
|              Improvement %               |    -51436 |    -51436 |    -51436 |    -51436 |    -51436 |    -51436 |    -51436 |       279 |

<p>
</details>

### Parse (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       248 |       266 |       268 |       270 |       272 |       289 |       343 |      3690 |
|                  jbird                   |       287 |       313 |       324 |       335 |       349 |       413 |       504 |      3023 |
|                    Δ                     |        39 |        47 |        56 |        65 |        77 |       124 |       161 |      -667 |
|              Improvement %               |       -16 |       -18 |       -21 |       -24 |       -28 |       -43 |       -47 |      -667 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       250 |       268 |       270 |       271 |       273 |       283 |       346 |      3690 |
|                  jbird                   |       288 |       314 |       325 |       337 |       349 |       415 |       497 |      3023 |
|                    Δ                     |        38 |        46 |        55 |        66 |        76 |       132 |       151 |      -667 |
|              Improvement %               |       -15 |       -17 |       -20 |       -24 |       -28 |       -47 |       -44 |      -667 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4026 |      3759 |      3737 |      3713 |      3685 |      3467 |      2914 |      3690 |
|                  jbird                   |      3488 |      3201 |      3093 |      2983 |      2867 |      2421 |      1982 |      3023 |
|                    Δ                     |      -538 |      -558 |      -644 |      -730 |      -818 |     -1046 |      -932 |      -667 |
|              Improvement %               |       -13 |       -15 |       -17 |       -20 |       -22 |       -30 |       -32 |      -667 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      3690 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      3023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -667 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -667 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3690 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -667 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -667 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3690 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -667 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -667 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      3690 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      3023 |
|                    Δ                     |       903 |       903 |       903 |       903 |       903 |       903 |       903 |      -667 |
|              Improvement %               |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |      -667 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       277 |       277 |       277 |       277 |       277 |       277 |       277 |      3690 |
|                  jbird                   |      1012 |      1012 |      1012 |      1012 |      1012 |      1012 |      1012 |      3023 |
|                    Δ                     |       735 |       735 |       735 |       735 |       735 |       735 |       735 |      -667 |
|              Improvement %               |      -265 |      -265 |      -265 |      -265 |      -265 |      -265 |      -265 |      -667 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4795 |      4796 |      4796 |      4796 |      4796 |      4813 |      4942 |      3690 |
|                  jbird                   |      6981 |      6984 |      6984 |      6984 |      6984 |      7000 |      7066 |      3023 |
|                    Δ                     |      2186 |      2188 |      2188 |      2188 |      2188 |      2187 |      2124 |      -667 |
|              Improvement %               |       -46 |       -46 |       -46 |       -46 |       -46 |       -45 |       -43 |      -667 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      3690 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      3023 |
|                    Δ                     |       903 |       903 |       903 |       903 |       903 |       903 |       903 |      -667 |
|              Improvement %               |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |      -667 |

<p>
</details>

### Parse (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2352 |      2410 |      2431 |      2451 |      2460 |      2482 |      2510 |       411 |
|                  jbird                   |      1493 |      1514 |      1532 |      1546 |      1562 |      1657 |      1745 |       650 |
|                    Δ                     |      -859 |      -896 |      -899 |      -905 |      -898 |      -825 |      -765 |       239 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        33 |        30 |       239 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2353 |      2410 |      2433 |      2449 |      2462 |      2484 |      2513 |       411 |
|                  jbird                   |      1494 |      1517 |      1532 |      1547 |      1562 |      1658 |      1737 |       650 |
|                    Δ                     |      -859 |      -893 |      -901 |      -902 |      -900 |      -826 |      -776 |       239 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        33 |        31 |       239 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       425 |       415 |       412 |       408 |       407 |       403 |       398 |       411 |
|                  jbird                   |       670 |       660 |       653 |       647 |       640 |       604 |       573 |       650 |
|                    Δ                     |       245 |       245 |       241 |       239 |       233 |       201 |       175 |       239 |
|              Improvement %               |        58 |        59 |        58 |        59 |        57 |        50 |        44 |       239 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        34 |        35 |        35 |        35 |        35 |        35 |        35 |       411 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |       650 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       239 |
|              Improvement %               |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       239 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       411 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       650 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       239 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       239 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       411 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       650 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       239 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       239 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       411 |
|                  jbird                   |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |       650 |
|                    Δ                     |      8066 |      8066 |      8066 |      8066 |      8066 |      8066 |      8066 |       239 |
|              Improvement %               |    -73327 |    -73327 |    -73327 |    -73327 |    -73327 |    -73327 |    -73327 |       239 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2074 |      2074 |      2074 |      2074 |      2074 |      2074 |      2074 |       411 |
|                  jbird                   |      3375 |      3375 |      3375 |      3375 |      3375 |      3375 |      3375 |       650 |
|                    Δ                     |      1301 |      1301 |      1301 |      1301 |      1301 |      1301 |      1301 |       239 |
|              Improvement %               |       -63 |       -63 |       -63 |       -63 |       -63 |       -63 |       -63 |       239 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       411 |
|                  jbird                   |        29 |        29 |        29 |        29 |        29 |        30 |        30 |       650 |
|                    Δ                     |       -31 |       -31 |       -31 |       -31 |       -31 |       -30 |       -30 |       239 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        50 |        50 |       239 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       411 |
|                  jbird                   |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |       650 |
|                    Δ                     |      8066 |      8066 |      8066 |      8066 |      8066 |      8066 |      8066 |       239 |
|              Improvement %               |    -73327 |    -73327 |    -73327 |    -73327 |    -73327 |    -73327 |    -73327 |       239 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       304 |       316 |       324 |       326 |       329 |       344 |       355 |      3073 |
|                  jbird                   |        35 |        39 |        39 |        41 |        41 |        47 |        73 |     23207 |
|                    Δ                     |      -269 |      -277 |      -285 |      -285 |      -288 |      -297 |      -282 |     20134 |
|              Improvement %               |        88 |        88 |        88 |        87 |        88 |        86 |        79 |     20134 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       318 |       325 |       328 |       330 |       338 |       345 |      3073 |
|                  jbird                   |        37 |        41 |        41 |        42 |        43 |        49 |        74 |     23207 |
|                    Δ                     |      -268 |      -277 |      -284 |      -286 |      -287 |      -289 |      -271 |     20134 |
|              Improvement %               |        88 |        87 |        87 |        87 |        87 |        86 |        79 |     20134 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3294 |      3163 |      3091 |      3067 |      3045 |      2911 |      2813 |      3073 |
|                  jbird                   |     28504 |     25679 |     25407 |     24703 |     24527 |     21327 |     13730 |     23207 |
|                    Δ                     |     25210 |     22516 |     22316 |     21636 |     21482 |     18416 |     10917 |     20134 |
|              Improvement %               |       765 |       712 |       722 |       705 |       705 |       633 |       388 |     20134 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      3073 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     23207 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     20134 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |     20134 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3073 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23207 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20134 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3073 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23207 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20134 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3073 |
|                  jbird                   |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     23207 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     20134 |
|              Improvement %               |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     20134 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3073 |
|                  jbird                   |       317 |       317 |       317 |       317 |       317 |       317 |       317 |     23207 |
|                    Δ                     |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     20134 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     20134 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8336 |      8339 |      8339 |      8339 |      8339 |      8356 |      8410 |      3073 |
|                  jbird                   |      1040 |      1040 |      1040 |      1040 |      1040 |      1043 |      1182 |     23207 |
|                    Δ                     |     -7296 |     -7299 |     -7299 |     -7299 |     -7299 |     -7313 |     -7228 |     20134 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        86 |     20134 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3073 |
|                  jbird                   |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     23207 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     20134 |
|              Improvement %               |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     20134 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       167 |       172 |       175 |       179 |       180 |       195 |       211 |      5589 |
|                  jbird                   |        24 |        26 |        27 |        27 |        28 |        30 |        72 |     33009 |
|                    Δ                     |      -143 |      -146 |      -148 |      -152 |      -152 |      -165 |      -139 |     27420 |
|              Improvement %               |        86 |        85 |        85 |        85 |        84 |        85 |        66 |     27420 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       169 |       173 |       177 |       180 |       182 |       189 |       204 |      5589 |
|                  jbird                   |        26 |        28 |        29 |        29 |        29 |        32 |        71 |     33009 |
|                    Δ                     |      -143 |      -145 |      -148 |      -151 |      -153 |      -157 |      -133 |     27420 |
|              Improvement %               |        85 |        84 |        84 |        84 |        84 |        83 |        65 |     27420 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      5981 |      5827 |      5715 |      5595 |      5555 |      5139 |      4743 |      5589 |
|                  jbird                   |     40957 |     37919 |     37119 |     36767 |     36159 |     33663 |     13905 |     33009 |
|                    Δ                     |     34976 |     32092 |     31404 |     31172 |     30604 |     28524 |      9162 |     27420 |
|              Improvement %               |       585 |       551 |       550 |       557 |       551 |       555 |       193 |     27420 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      5589 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     33009 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     27420 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |     27420 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5589 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33009 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27420 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27420 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5589 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33009 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27420 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27420 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5589 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     33009 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |     27420 |
|              Improvement %               |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |     27420 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5589 |
|                  jbird                   |       198 |       198 |       198 |       198 |       198 |       198 |       198 |     33009 |
|                    Δ                     |        57 |        57 |        57 |        57 |        57 |        57 |        57 |     27420 |
|              Improvement %               |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |     27420 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4323 |      4325 |      4325 |      4325 |      4325 |      4342 |      4372 |      5589 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       737 |     33009 |
|                    Δ                     |     -3641 |     -3643 |     -3643 |     -3643 |     -3643 |     -3660 |     -3635 |     27420 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        84 |        83 |     27420 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5589 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     33009 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |     27420 |
|              Improvement %               |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |       -71 |     27420 |

<p>
</details>

### Parse (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4667 |      4875 |      4959 |      5167 |      5291 |      5627 |   5902917 |    119969 |
|                  jbird                   |      5416 |      5627 |      5711 |      5751 |      5875 |      6295 |     33750 |    111915 |
|                    Δ                     |       749 |       752 |       752 |       584 |       584 |       668 |  -5869167 |     -8054 |
|              Improvement %               |       -16 |       -15 |       -15 |       -11 |       -11 |       -12 |        99 |     -8054 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6249 |      6503 |      6627 |      6835 |      7043 |      7587 |     41208 |    119969 |
|                  jbird                   |      6959 |      7251 |      7335 |      7375 |      7503 |      8127 |     32292 |    111915 |
|                    Δ                     |       710 |       748 |       708 |       540 |       460 |       540 |     -8916 |     -8054 |
|              Improvement %               |       -11 |       -12 |       -11 |        -8 |        -7 |        -7 |        22 |     -8054 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       214 |       205 |       202 |       194 |       189 |       178 |         0 |    119969 |
|                  jbird                   |       185 |       178 |       175 |       174 |       170 |       159 |        30 |    111915 |
|                    Δ                     |       -29 |       -27 |       -27 |       -20 |       -19 |       -19 |        30 |     -8054 |
|              Improvement %               |       -14 |       -13 |       -13 |       -10 |       -10 |       -11 |         0 |     -8054 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    119969 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    111915 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -8054 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -8054 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    119969 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    111915 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -8054 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -8054 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    119969 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    111915 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -8054 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -8054 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |    119969 |
|                  jbird                   |        50 |        50 |        50 |        50 |        50 |        50 |        50 |    111915 |
|                    Δ                     |        46 |        46 |        46 |        46 |        46 |        46 |        46 |     -8054 |
|              Improvement %               |     -1150 |     -1150 |     -1150 |     -1150 |     -1150 |     -1150 |     -1150 |     -8054 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|          Malloc (bytes total) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      5248 |      5248 |      5248 |      5248 |      5248 |      5248 |      5248 |    119969 |
|                  jbird                   |     33816 |     33816 |     33816 |     33816 |     33816 |     33816 |     33816 |    111915 |
|                    Δ                     |     28568 |     28568 |     28568 |     28568 |     28568 |     28568 |     28568 |     -8054 |
|              Improvement %               |      -544 |      -544 |      -544 |      -544 |      -544 |      -544 |      -544 |     -8054 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       110 |       110 |       110 |       110 |       110 |       130 |    119969 |
|                  jbird                   |       139 |       139 |       139 |       139 |       139 |       140 |       158 |    111915 |
|                    Δ                     |        29 |        29 |        29 |        29 |        29 |        30 |        28 |     -8054 |
|              Improvement %               |       -26 |       -26 |       -26 |       -26 |       -26 |       -27 |       -22 |     -8054 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |    119969 |
|                  jbird                   |        50 |        50 |        50 |        50 |        50 |        50 |        50 |    111915 |
|                    Δ                     |        46 |        46 |        46 |        46 |        46 |        46 |        46 |     -8054 |
|              Improvement %               |     -1150 |     -1150 |     -1150 |     -1150 |     -1150 |     -1150 |     -1150 |     -8054 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9750 |     10087 |     10215 |     10375 |     10583 |     10919 |     33625 |     73467 |
|                  jbird                   |      7417 |      8003 |      8043 |      8167 |      8335 |      8751 |     38167 |     88308 |
|                    Δ                     |     -2333 |     -2084 |     -2172 |     -2208 |     -2248 |     -2168 |      4542 |     14841 |
|              Improvement %               |        24 |        21 |        21 |        21 |        21 |        20 |       -14 |     14841 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     11333 |     11751 |     11879 |     12127 |     12375 |     12959 |     26666 |     73467 |
|                  jbird                   |      8916 |      9583 |      9671 |      9799 |      9959 |     10543 |     39749 |     88308 |
|                    Δ                     |     -2417 |     -2168 |     -2208 |     -2328 |     -2416 |     -2416 |     13083 |     14841 |
|              Improvement %               |        21 |        18 |        19 |        19 |        20 |        19 |       -49 |     14841 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       103 |        99 |        98 |        96 |        95 |        92 |        30 |     73467 |
|                  jbird                   |       135 |       125 |       124 |       122 |       120 |       114 |        26 |     88308 |
|                    Δ                     |        32 |        26 |        26 |        26 |        25 |        22 |        -4 |     14841 |
|              Improvement %               |        31 |        26 |        27 |        27 |        26 |        24 |       -13 |     14841 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     73467 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     88308 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     14841 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     14841 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     73467 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88308 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14841 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14841 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     73467 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88308 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14841 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14841 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     73467 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     88308 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     14841 |
|              Improvement %               |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     14841 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     73467 |
|                  jbird                   |       191 |       191 |       191 |       191 |       191 |       191 |       191 |     88308 |
|                    Δ                     |       121 |       121 |       121 |       121 |       121 |       121 |       121 |     14841 |
|              Improvement %               |      -173 |      -173 |      -173 |      -173 |      -173 |      -173 |      -173 |     14841 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       281 |     73467 |
|                  jbird                   |       203 |       203 |       203 |       203 |       203 |       203 |       246 |     88308 |
|                    Δ                     |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -35 |     14841 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        12 |     14841 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     73467 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     88308 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     14841 |
|              Improvement %               |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     14841 |

<p>
</details>

### Parse (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4788 |      4887 |      4927 |      5022 |      5210 |      5251 |      5294 |       201 |
|                  jbird                   |      1800 |      1848 |      1873 |      1918 |      1963 |      2023 |      2086 |       529 |
|                    Δ                     |     -2988 |     -3039 |     -3054 |     -3104 |     -3247 |     -3228 |     -3208 |       328 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        61 |        61 |       328 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4792 |      4882 |      4927 |      5022 |      5214 |      5259 |      5296 |       201 |
|                  jbird                   |      1801 |      1850 |      1874 |      1920 |      1966 |      2023 |      2079 |       529 |
|                    Δ                     |     -2991 |     -3032 |     -3053 |     -3102 |     -3248 |     -3236 |     -3217 |       328 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        61 |       328 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       209 |       205 |       203 |       199 |       192 |       191 |       189 |       201 |
|                  jbird                   |       556 |       541 |       534 |       521 |       510 |       494 |       479 |       529 |
|                    Δ                     |       347 |       336 |       331 |       322 |       318 |       303 |       290 |       328 |
|              Improvement %               |       166 |       164 |       163 |       162 |       166 |       159 |       153 |       328 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       201 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       529 |
|                    Δ                     |         4 |         3 |         3 |         3 |         3 |         3 |         3 |       328 |
|              Improvement %               |       -11 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       328 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       201 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       328 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       328 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       201 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       328 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       328 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       201 |
|                  jbird                   |     14916 |     14916 |     14916 |     14916 |     14916 |     14916 |     14916 |       529 |
|                    Δ                     |     14904 |     14904 |     14904 |     14904 |     14904 |     14904 |     14904 |       328 |
|              Improvement %               |   -124200 |   -124200 |   -124200 |   -124200 |   -124200 |   -124200 |   -124200 |       328 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4171 |      4171 |      4171 |      4171 |      4171 |      4171 |      4171 |       201 |
|                  jbird                   |      7578 |      7578 |      7578 |      7578 |      7578 |      7578 |      7578 |       529 |
|                    Δ                     |      3407 |      3407 |      3407 |      3407 |      3407 |      3407 |      3407 |       328 |
|              Improvement %               |       -82 |       -82 |       -82 |       -82 |       -82 |       -82 |       -82 |       328 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       126 |       126 |       126 |       126 |       126 |       126 |       126 |       201 |
|                  jbird                   |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       529 |
|                    Δ                     |       -84 |       -84 |       -84 |       -84 |       -84 |       -84 |       -84 |       328 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        67 |       328 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       201 |
|                  jbird                   |     14916 |     14916 |     14916 |     14916 |     14916 |     14916 |     14916 |       529 |
|                    Δ                     |     14904 |     14904 |     14904 |     14904 |     14904 |     14904 |     14904 |       328 |
|              Improvement %               |   -124200 |   -124200 |   -124200 |   -124200 |   -124200 |   -124200 |   -124200 |       328 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1606 |      1622 |      1633 |      1656 |      1700 |      1714 |      1734 |       607 |
|                  jbird                   |       593 |       617 |       621 |       626 |       645 |       666 |       734 |      1593 |
|                    Δ                     |     -1013 |     -1005 |     -1012 |     -1030 |     -1055 |     -1048 |     -1000 |       986 |
|              Improvement %               |        63 |        62 |        62 |        62 |        62 |        61 |        58 |       986 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1607 |      1624 |      1635 |      1652 |      1701 |      1716 |      1737 |       607 |
|                  jbird                   |       595 |       618 |       623 |       628 |       643 |       666 |       736 |      1593 |
|                    Δ                     |     -1012 |     -1006 |     -1012 |     -1024 |     -1058 |     -1050 |     -1001 |       986 |
|              Improvement %               |        63 |        62 |        62 |        62 |        62 |        61 |        58 |       986 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       623 |       617 |       612 |       604 |       588 |       583 |       577 |       607 |
|                  jbird                   |      1686 |      1622 |      1611 |      1597 |      1552 |      1503 |      1362 |      1593 |
|                    Δ                     |      1063 |      1005 |       999 |       993 |       964 |       920 |       785 |       986 |
|              Improvement %               |       171 |       163 |       163 |       164 |       164 |       158 |       136 |       986 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        35 |        35 |        35 |        35 |        35 |        35 |       607 |
|                  jbird                   |        35 |        36 |        36 |        36 |        36 |        36 |        36 |      1593 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       986 |
|              Improvement %               |        -6 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       986 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       607 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1593 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       607 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1593 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       607 |
|                  jbird                   |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      1593 |
|                    Δ                     |      4080 |      4080 |      4080 |      4080 |      4080 |      4080 |      4080 |       986 |
|              Improvement %               |    -40800 |    -40800 |    -40800 |    -40800 |    -40800 |    -40800 |    -40800 |       986 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       607 |
|                  jbird                   |      3261 |      3261 |      3261 |      3261 |      3261 |      3261 |      3261 |      1593 |
|                    Δ                     |      1449 |      1449 |      1449 |      1449 |      1449 |      1449 |      1449 |       986 |
|              Improvement %               |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       986 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       607 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1593 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -23 |       986 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        61 |       986 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       607 |
|                  jbird                   |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      1593 |
|                    Δ                     |      4080 |      4080 |      4080 |      4080 |      4080 |      4080 |      4080 |       986 |
|              Improvement %               |    -40800 |    -40800 |    -40800 |    -40800 |    -40800 |    -40800 |    -40800 |       986 |

<p>
</details>

### Parse (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       122 |       124 |       126 |       127 |       141 |       178 |      7830 |
|                  jbird                   |       132 |       143 |       147 |       150 |       156 |       175 |       254 |      6604 |
|                    Δ                     |        19 |        21 |        23 |        24 |        29 |        34 |        76 |     -1226 |
|              Improvement %               |       -17 |       -17 |       -19 |       -19 |       -23 |       -24 |       -43 |     -1226 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       124 |       125 |       127 |       129 |       137 |       173 |      7830 |
|                  jbird                   |       134 |       144 |       148 |       151 |       158 |       173 |       251 |      6604 |
|                    Δ                     |        19 |        20 |        23 |        24 |        29 |        36 |        78 |     -1226 |
|              Improvement %               |       -17 |       -16 |       -18 |       -19 |       -22 |       -26 |       -45 |     -1226 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8833 |      8199 |      8095 |      7963 |      7895 |      7099 |      5602 |      7830 |
|                  jbird                   |      7561 |      7015 |      6827 |      6683 |      6403 |      5731 |      3936 |      6604 |
|                    Δ                     |     -1272 |     -1184 |     -1268 |     -1280 |     -1492 |     -1368 |     -1666 |     -1226 |
|              Improvement %               |       -14 |       -14 |       -16 |       -16 |       -19 |       -19 |       -30 |     -1226 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      7830 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      6604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1226 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1226 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7830 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1226 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1226 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7830 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1226 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1226 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      7830 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      6604 |
|                    Δ                     |       903 |       903 |       903 |       903 |       903 |       903 |       903 |     -1226 |
|              Improvement %               |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |     -1226 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       277 |       277 |       277 |       277 |       277 |       277 |       277 |      7830 |
|                  jbird                   |       766 |       766 |       766 |       766 |       766 |       766 |       766 |      6604 |
|                    Δ                     |       489 |       489 |       489 |       489 |       489 |       489 |       489 |     -1226 |
|              Improvement %               |      -177 |      -177 |      -177 |      -177 |      -177 |      -177 |      -177 |     -1226 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2496 |      2497 |      2497 |      2497 |      2497 |      2515 |      2573 |      7830 |
|                  jbird                   |      3429 |      3430 |      3430 |      3430 |      3430 |      3447 |      3472 |      6604 |
|                    Δ                     |       933 |       933 |       933 |       933 |       933 |       932 |       899 |     -1226 |
|              Improvement %               |       -37 |       -37 |       -37 |       -37 |       -37 |       -37 |       -35 |     -1226 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      7830 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      6604 |
|                    Δ                     |       903 |       903 |       903 |       903 |       903 |       903 |       903 |     -1226 |
|              Improvement %               |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |    -18060 |     -1226 |

<p>
</details>

