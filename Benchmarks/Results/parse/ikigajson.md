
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
|                ikigajson                 |      1778 |      1869 |      1908 |      1938 |      1967 |      2022 |      2097 |       524 |
|                  jbird                   |       922 |       965 |       987 |      1009 |      1034 |      1286 |      7604 |       987 |
|                    Δ                     |      -856 |      -904 |      -921 |      -929 |      -933 |      -736 |      5507 |       463 |
|              Improvement %               |        48 |        48 |        48 |        48 |        47 |        36 |      -263 |       463 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1779 |      1871 |      1909 |      1938 |      1971 |      2028 |      2099 |       524 |
|                  jbird                   |       923 |       967 |       989 |      1010 |      1034 |      1281 |      1428 |       987 |
|                    Δ                     |      -856 |      -904 |      -920 |      -928 |      -937 |      -747 |      -671 |       463 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        37 |        32 |       463 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       562 |       535 |       524 |       516 |       508 |       495 |       477 |       524 |
|                  jbird                   |      1085 |      1037 |      1013 |       991 |       968 |       778 |       132 |       987 |
|                    Δ                     |       523 |       502 |       489 |       475 |       460 |       283 |      -345 |       463 |
|              Improvement %               |        93 |        94 |        93 |        92 |        91 |        57 |       -72 |       463 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       524 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       987 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       524 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       524 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       463 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       524 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       987 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       463 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       463 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       524 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       987 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       463 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       463 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        51 |       524 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       987 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -25 |       463 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        49 |       463 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       524 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       987 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       463 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       463 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1813 |      1888 |      1925 |      1956 |      1987 |      2068 |      2162 |       518 |
|                  jbird                   |       977 |      1038 |      1064 |      1086 |      1103 |      1162 |      1201 |       931 |
|                    Δ                     |      -836 |      -850 |      -861 |      -870 |      -884 |      -906 |      -961 |       413 |
|              Improvement %               |        46 |        45 |        45 |        44 |        44 |        44 |        44 |       413 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1814 |      1890 |      1926 |      1957 |      1989 |      2071 |      2157 |       518 |
|                  jbird                   |       979 |      1040 |      1065 |      1089 |      1105 |      1163 |      1203 |       931 |
|                    Δ                     |      -835 |      -850 |      -861 |      -868 |      -884 |      -908 |      -954 |       413 |
|              Improvement %               |        46 |        45 |        45 |        44 |        44 |        44 |        44 |       413 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       552 |       530 |       520 |       511 |       503 |       484 |       462 |       518 |
|                  jbird                   |      1023 |       964 |       940 |       921 |       907 |       861 |       832 |       931 |
|                    Δ                     |       471 |       434 |       420 |       410 |       404 |       377 |       370 |       413 |
|              Improvement %               |        85 |        82 |        81 |        80 |        80 |        78 |        80 |       413 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       518 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       931 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       413 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       413 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       518 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       931 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       413 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       413 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       518 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       931 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       413 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       413 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       518 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       931 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       413 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       413 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       518 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       931 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       413 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       413 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        52 |       518 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       931 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       413 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        46 |       413 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       518 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       931 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       413 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       413 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       442 |       464 |       478 |       488 |       502 |       528 |       655 |      2077 |
|                  jbird                   |       228 |       241 |       247 |       253 |       262 |       283 |       495 |      3939 |
|                    Δ                     |      -214 |      -223 |      -231 |      -235 |      -240 |      -245 |      -160 |      1862 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        46 |        24 |      1862 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       444 |       465 |       479 |       489 |       503 |       530 |       657 |      2077 |
|                  jbird                   |       230 |       242 |       249 |       255 |       264 |       284 |       497 |      3939 |
|                    Δ                     |      -214 |      -223 |      -230 |      -234 |      -239 |      -246 |      -160 |      1862 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        46 |        24 |      1862 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2263 |      2157 |      2095 |      2051 |      1995 |      1895 |      1526 |      2077 |
|                  jbird                   |      4386 |      4159 |      4053 |      3949 |      3815 |      3537 |      2022 |      3939 |
|                    Δ                     |      2123 |      2002 |      1958 |      1898 |      1820 |      1642 |       496 |      1862 |
|              Improvement %               |        94 |        93 |        93 |        93 |        91 |        87 |        33 |      1862 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2077 |
|                  jbird                   |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      3939 |
|                    Δ                     |         1 |         0 |         1 |         1 |         1 |         1 |         1 |      1862 |
|              Improvement %               |        -3 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |      1862 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3939 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3939 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2077 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3939 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1862 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1862 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2077 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3939 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1862 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1862 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12480 |     12485 |     12485 |     12485 |     12493 |     12509 |     12701 |      2077 |
|                  jbird                   |      6437 |      6443 |      6443 |      6447 |      6455 |      6500 |      6644 |      3939 |
|                    Δ                     |     -6043 |     -6042 |     -6042 |     -6038 |     -6038 |     -6009 |     -6057 |      1862 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1862 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2077 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3939 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1862 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1862 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       452 |       475 |       484 |       495 |       503 |       531 |       552 |      2044 |
|                  jbird                   |       248 |       264 |       270 |       276 |       281 |       305 |       434 |      3644 |
|                    Δ                     |      -204 |      -211 |      -214 |      -219 |      -222 |      -226 |      -118 |      1600 |
|              Improvement %               |        45 |        44 |        44 |        44 |        44 |        43 |        21 |      1600 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       453 |       477 |       486 |       497 |       505 |       527 |       562 |      2044 |
|                  jbird                   |       250 |       265 |       272 |       278 |       283 |       302 |       436 |      3644 |
|                    Δ                     |      -203 |      -212 |      -214 |      -219 |      -222 |      -225 |      -126 |      1600 |
|              Improvement %               |        45 |        44 |        44 |        44 |        44 |        43 |        22 |      1600 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2214 |      2107 |      2065 |      2021 |      1987 |      1884 |      1811 |      2044 |
|                  jbird                   |      4030 |      3795 |      3705 |      3629 |      3557 |      3277 |      2304 |      3644 |
|                    Δ                     |      1816 |      1688 |      1640 |      1608 |      1570 |      1393 |       493 |      1600 |
|              Improvement %               |        82 |        80 |        79 |        80 |        79 |        74 |        27 |      1600 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2044 |
|                  jbird                   |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      3644 |
|                    Δ                     |         1 |         0 |         1 |         1 |         1 |         1 |         1 |      1600 |
|              Improvement %               |        -3 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |      1600 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2044 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3644 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1600 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1600 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2044 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3644 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1600 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1600 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2044 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3644 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1600 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1600 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2044 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3644 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1600 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1600 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12711 |     12714 |     12714 |     12714 |     12722 |     12739 |     12970 |      2044 |
|                  jbird                   |      6751 |      6754 |      6758 |      6758 |      6771 |      6816 |      6949 |      3644 |
|                    Δ                     |     -5960 |     -5960 |     -5956 |     -5956 |     -5951 |     -5923 |     -6021 |      1600 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |      1600 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2044 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3644 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1600 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1600 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       874 |       922 |       943 |       965 |       987 |      1072 |      1114 |      1052 |
|                  jbird                   |       450 |       475 |       486 |       498 |       508 |       534 |       625 |      2038 |
|                    Δ                     |      -424 |      -447 |      -457 |      -467 |      -479 |      -538 |      -489 |       986 |
|              Improvement %               |        49 |        48 |        48 |        48 |        49 |        50 |        44 |       986 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       876 |       924 |       944 |       967 |       988 |      1070 |      1115 |      1052 |
|                  jbird                   |       451 |       477 |       488 |       499 |       509 |       532 |       627 |      2038 |
|                    Δ                     |      -425 |      -447 |      -456 |      -468 |      -479 |      -538 |      -488 |       986 |
|              Improvement %               |        49 |        48 |        48 |        48 |        48 |        50 |        44 |       986 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1144 |      1085 |      1061 |      1036 |      1014 |       933 |       898 |      1052 |
|                  jbird                   |      2225 |      2107 |      2059 |      2010 |      1969 |      1873 |      1600 |      2038 |
|                    Δ                     |      1081 |      1022 |       998 |       974 |       955 |       940 |       702 |       986 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |       101 |        78 |       986 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1052 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2038 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       986 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1052 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2038 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       986 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       986 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1052 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2038 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       986 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       986 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1052 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2038 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       986 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       986 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1052 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2038 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       986 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       986 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       903 |       931 |       953 |       973 |       986 |      1024 |      1109 |      1045 |
|                  jbird                   |       497 |       519 |       532 |       542 |       554 |       579 |       683 |      1866 |
|                    Δ                     |      -406 |      -412 |      -421 |      -431 |      -432 |      -445 |      -426 |       821 |
|              Improvement %               |        45 |        44 |        44 |        44 |        44 |        43 |        38 |       821 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       904 |       933 |       954 |       974 |       987 |      1020 |      1112 |      1045 |
|                  jbird                   |       498 |       521 |       535 |       544 |       554 |       580 |       685 |      1866 |
|                    Δ                     |      -406 |      -412 |      -419 |      -430 |      -433 |      -440 |      -427 |       821 |
|              Improvement %               |        45 |        44 |        44 |        44 |        44 |        43 |        38 |       821 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1108 |      1074 |      1050 |      1028 |      1015 |       977 |       902 |      1045 |
|                  jbird                   |      2013 |      1926 |      1878 |      1845 |      1806 |      1729 |      1464 |      1866 |
|                    Δ                     |       905 |       852 |       828 |       817 |       791 |       752 |       562 |       821 |
|              Improvement %               |        82 |        79 |        79 |        79 |        78 |        77 |        62 |       821 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1045 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1866 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       821 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       821 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1866 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       821 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       821 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1866 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       821 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       821 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1045 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1866 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       821 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       821 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1045 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1866 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       821 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       821 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1045 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1866 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -11 |       -11 |       -12 |       821 |
|              Improvement %               |        48 |        48 |        48 |        48 |        44 |        44 |        46 |       821 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1045 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1866 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       821 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       821 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9083 |      9216 |      9273 |      9355 |      9421 |      9593 |      9633 |       108 |
|                  jbird                   |      4583 |      4780 |      4850 |      4932 |      4985 |      5095 |      5175 |       206 |
|                    Δ                     |     -4500 |     -4436 |     -4423 |     -4423 |     -4436 |     -4498 |     -4458 |        98 |
|              Improvement %               |        50 |        48 |        48 |        47 |        47 |        47 |        46 |        98 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9081 |      9216 |      9273 |      9355 |      9421 |      9593 |      9628 |       108 |
|                  jbird                   |      4580 |      4788 |      4850 |      4932 |      4989 |      5087 |      5181 |       206 |
|                    Δ                     |     -4501 |     -4428 |     -4423 |     -4423 |     -4432 |     -4506 |     -4447 |        98 |
|              Improvement %               |        50 |        48 |        48 |        47 |        47 |        47 |        46 |        98 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       108 |       108 |       107 |       106 |       104 |       104 |       108 |
|                  jbird                   |       218 |       209 |       206 |       203 |       201 |       196 |       193 |       206 |
|                    Δ                     |       108 |       101 |        98 |        96 |        95 |        92 |        89 |        98 |
|              Improvement %               |        98 |        94 |        91 |        90 |        90 |        88 |        86 |        98 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       108 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       206 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |        98 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       108 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       206 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        98 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        98 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       108 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       206 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        98 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        98 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       249 |       249 |       249 |       249 |       249 |       249 |       250 |       108 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       206 |
|                    Δ                     |      -121 |      -121 |      -121 |      -121 |      -121 |      -120 |      -120 |        98 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        48 |        48 |        98 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       108 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       206 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        98 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        98 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9273 |      9462 |      9560 |      9667 |      9781 |     10011 |     10039 |       105 |
|                  jbird                   |      4870 |      5128 |      5202 |      5284 |      5349 |      5538 |      5598 |       192 |
|                    Δ                     |     -4403 |     -4334 |     -4358 |     -4383 |     -4432 |     -4473 |     -4441 |        87 |
|              Improvement %               |        47 |        46 |        46 |        45 |        45 |        45 |        44 |        87 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9271 |      9462 |      9560 |      9667 |      9773 |     10002 |     10040 |       105 |
|                  jbird                   |      4872 |      5128 |      5206 |      5284 |      5349 |      5530 |      5593 |       192 |
|                    Δ                     |     -4399 |     -4334 |     -4354 |     -4383 |     -4424 |     -4472 |     -4447 |        87 |
|              Improvement %               |        47 |        46 |        46 |        45 |        45 |        45 |        44 |        87 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       108 |       106 |       105 |       103 |       102 |       100 |       100 |       105 |
|                  jbird                   |       205 |       195 |       192 |       189 |       187 |       181 |       179 |       192 |
|                    Δ                     |        97 |        89 |        87 |        86 |        85 |        81 |        79 |        87 |
|              Improvement %               |        90 |        84 |        83 |        83 |        83 |        81 |        79 |        87 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       105 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       192 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |        87 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        87 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       192 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        87 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        87 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       105 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       192 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        87 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        87 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       254 |       254 |       254 |       254 |       254 |       254 |       254 |       105 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       192 |
|                    Δ                     |      -119 |      -119 |      -119 |      -119 |      -119 |      -118 |      -118 |        87 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |        87 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       192 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        87 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        87 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       113 |       116 |       120 |       123 |       140 |       191 |      8276 |
|                  jbird                   |        58 |        61 |        63 |        64 |        66 |        81 |       119 |     15072 |
|                    Δ                     |       -52 |       -52 |       -53 |       -56 |       -57 |       -59 |       -72 |      6796 |
|              Improvement %               |        47 |        46 |        46 |        47 |        46 |        42 |        38 |      6796 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       115 |       118 |       122 |       125 |       136 |       203 |      8276 |
|                  jbird                   |        60 |        62 |        64 |        66 |        68 |        80 |       121 |     15072 |
|                    Δ                     |       -51 |       -53 |       -54 |       -56 |       -57 |       -56 |       -82 |      6796 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        41 |        40 |      6796 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9105 |      8831 |      8591 |      8351 |      8135 |      7147 |      5241 |      8276 |
|                  jbird                   |     17241 |     16511 |     15983 |     15615 |     15159 |     12383 |      8400 |     15072 |
|                    Δ                     |      8136 |      7680 |      7392 |      7264 |      7024 |      5236 |      3159 |      6796 |
|              Improvement %               |        89 |        87 |        86 |        87 |        86 |        73 |        60 |      6796 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      8276 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15072 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6796 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6796 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8276 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15072 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6796 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6796 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8276 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15072 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6796 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6796 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8276 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15072 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6796 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6796 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8276 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15072 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6796 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6796 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3114 |      3115 |      3115 |      3115 |      3115 |      3133 |      3163 |      8276 |
|                  jbird                   |      1628 |      1629 |      1632 |      1633 |      1633 |      1651 |      1688 |     15072 |
|                    Δ                     |     -1486 |     -1486 |     -1483 |     -1482 |     -1482 |     -1482 |     -1475 |      6796 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        47 |        47 |      6796 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8276 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15072 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6796 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6796 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       114 |       118 |       120 |       124 |       127 |       146 |       234 |      8008 |
|                  jbird                   |        63 |        66 |        69 |        70 |        73 |        87 |       109 |     13734 |
|                    Δ                     |       -51 |       -52 |       -51 |       -54 |       -54 |       -59 |      -125 |      5726 |
|              Improvement %               |        45 |        44 |        42 |        44 |        43 |        40 |        53 |      5726 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       119 |       122 |       125 |       129 |       143 |       236 |      8008 |
|                  jbird                   |        65 |        68 |        71 |        72 |        75 |        87 |       105 |     13734 |
|                    Δ                     |       -50 |       -51 |       -51 |       -53 |       -54 |       -56 |      -131 |      5726 |
|              Improvement %               |        43 |        43 |        42 |        42 |        42 |        39 |        56 |      5726 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8798 |      8511 |      8335 |      8095 |      7859 |      6835 |      4276 |      8008 |
|                  jbird                   |     15894 |     15079 |     14575 |     14215 |     13639 |     11567 |      9174 |     13734 |
|                    Δ                     |      7096 |      6568 |      6240 |      6120 |      5780 |      4732 |      4898 |      5726 |
|              Improvement %               |        81 |        77 |        75 |        76 |        74 |        69 |       115 |      5726 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      8008 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13734 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5726 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8008 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13734 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5726 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8008 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13734 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5726 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8008 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13734 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5726 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5726 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8008 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13734 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      5726 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      5726 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3171 |      3172 |      3172 |      3172 |      3172 |      3191 |      3219 |      8008 |
|                  jbird                   |      1707 |      1708 |      1711 |      1712 |      1712 |      1730 |      1782 |     13734 |
|                    Δ                     |     -1464 |     -1464 |     -1461 |     -1460 |     -1460 |     -1461 |     -1437 |      5726 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        45 |      5726 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8008 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13734 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5726 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5726 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       391 |       421 |       433 |       446 |       459 |       481 |       578 |      2284 |
|                  jbird                   |        58 |        64 |        68 |        70 |        73 |        85 |       130 |     14010 |
|                    Δ                     |      -333 |      -357 |      -365 |      -376 |      -386 |      -396 |      -448 |     11726 |
|              Improvement %               |        85 |        85 |        84 |        84 |        84 |        82 |        78 |     11726 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       393 |       422 |       435 |       448 |       460 |       481 |       580 |      2284 |
|                  jbird                   |        61 |        66 |        69 |        72 |        75 |        86 |       132 |     14010 |
|                    Δ                     |      -332 |      -356 |      -366 |      -376 |      -385 |      -395 |      -448 |     11726 |
|              Improvement %               |        84 |        84 |        84 |        84 |        84 |        82 |        77 |     11726 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2556 |      2379 |      2311 |      2241 |      2181 |      2081 |      1730 |      2284 |
|                  jbird                   |     17131 |     15535 |     14831 |     14199 |     13703 |     11735 |      7717 |     14010 |
|                    Δ                     |     14575 |     13156 |     12520 |     11958 |     11522 |      9654 |      5987 |     11726 |
|              Improvement %               |       570 |       553 |       542 |       534 |       528 |       464 |       346 |     11726 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2284 |
|                  jbird                   |        30 |        32 |        32 |        32 |        32 |        32 |        32 |     14010 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     11726 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     11726 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2284 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14010 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11726 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2284 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14010 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11726 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11726 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2284 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14010 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11726 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11726 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2284 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14010 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     11726 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     11726 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13322 |     13328 |     13328 |     13328 |     13337 |     13361 |     13447 |      2284 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1955 |      1971 |      2205 |     14010 |
|                    Δ                     |    -11367 |    -11373 |    -11373 |    -11373 |    -11382 |    -11390 |    -11242 |     11726 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        84 |     11726 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2284 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14010 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11726 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     11726 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8928 |      9200 |      9363 |      9642 |      9830 |     10022 |     10022 |       107 |
|                  jbird                   |      3329 |      3535 |      3600 |      3680 |      3758 |      3865 |      3885 |       277 |
|                    Δ                     |     -5599 |     -5665 |     -5763 |     -5962 |     -6072 |     -6157 |     -6137 |       170 |
|              Improvement %               |        63 |        62 |        62 |        62 |        62 |        61 |        61 |       170 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8921 |      9191 |      9363 |      9642 |      9830 |     10019 |     10021 |       107 |
|                  jbird                   |      3331 |      3535 |      3602 |      3682 |      3760 |      3871 |      3887 |       277 |
|                    Δ                     |     -5590 |     -5656 |     -5761 |     -5960 |     -6070 |     -6148 |     -6134 |       170 |
|              Improvement %               |        63 |        62 |        62 |        62 |        62 |        61 |        61 |       170 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       112 |       109 |       107 |       104 |       102 |       100 |       100 |       107 |
|                  jbird                   |       300 |       283 |       278 |       272 |       266 |       259 |       257 |       277 |
|                    Δ                     |       188 |       174 |       171 |       168 |       164 |       159 |       157 |       170 |
|              Improvement %               |       168 |       160 |       160 |       162 |       161 |       159 |       157 |       170 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       107 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       277 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       277 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       277 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       107 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       277 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       170 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       170 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       107 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       277 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       170 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       170 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       280 |       280 |       280 |       280 |       280 |       281 |       107 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       277 |
|                    Δ                     |      -164 |      -164 |      -164 |      -163 |      -163 |      -163 |      -164 |       170 |
|              Improvement %               |        59 |        59 |        59 |        58 |        58 |        58 |        58 |       170 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       107 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       277 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       170 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       170 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        36 |        37 |        39 |        39 |        50 |       126 |     24396 |
|                  jbird                   |        20 |        21 |        21 |        22 |        22 |        29 |        74 |     40162 |
|                    Δ                     |       -15 |       -15 |       -16 |       -17 |       -17 |       -21 |       -52 |     15766 |
|              Improvement %               |        43 |        42 |        43 |        44 |        44 |        42 |        41 |     15766 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        39 |        40 |        41 |        51 |       128 |     24396 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        32 |        76 |     40162 |
|                    Δ                     |       -15 |       -16 |       -16 |       -16 |       -17 |       -19 |       -52 |     15766 |
|              Improvement %               |        41 |        42 |        41 |        40 |        41 |        37 |        41 |     15766 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        28 |        27 |        26 |        26 |        20 |         8 |     24396 |
|                  jbird                   |        50 |        49 |        47 |        46 |        45 |        35 |        13 |     40162 |
|                    Δ                     |        22 |        21 |        20 |        20 |        19 |        15 |         5 |     15766 |
|              Improvement %               |        79 |        75 |        74 |        77 |        73 |        75 |        62 |     15766 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24396 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40162 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15766 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15766 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24396 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40162 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15766 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15766 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24396 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40162 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15766 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15766 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24396 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40162 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     15766 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     15766 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     24396 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40162 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     15766 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     15766 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1177 |      1178 |      1178 |      1178 |      1178 |      1183 |      1219 |     24396 |
|                  jbird                   |       556 |       557 |       557 |       558 |       558 |       567 |       603 |     40162 |
|                    Δ                     |      -621 |      -621 |      -621 |      -620 |      -620 |      -616 |      -616 |     15766 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        52 |        51 |     15766 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24396 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40162 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     15766 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     15766 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       290 |       297 |       308 |       319 |       338 |       363 |      3296 |
|                  jbird                   |        52 |        55 |        56 |        58 |        60 |        70 |       113 |     16597 |
|                    Δ                     |      -228 |      -235 |      -241 |      -250 |      -259 |      -268 |      -250 |     13301 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        79 |        69 |     13301 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       282 |       292 |       299 |       311 |       320 |       336 |       361 |      3296 |
|                  jbird                   |        53 |        57 |        58 |        59 |        61 |        71 |       116 |     16597 |
|                    Δ                     |      -229 |      -235 |      -241 |      -252 |      -259 |      -265 |      -245 |     13301 |
|              Improvement %               |        81 |        80 |        81 |        81 |        81 |        79 |        68 |     13301 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3573 |      3449 |      3365 |      3243 |      3135 |      2963 |      2751 |      3296 |
|                  jbird                   |     19386 |     18063 |     17743 |     17311 |     16815 |     14247 |      8856 |     16597 |
|                    Δ                     |     15813 |     14614 |     14378 |     14068 |     13680 |     11284 |      6105 |     13301 |
|              Improvement %               |       443 |       424 |       427 |       434 |       436 |       381 |       222 |     13301 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      3296 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16597 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13301 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13301 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3296 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16597 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13301 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13301 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3296 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16597 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13301 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13301 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3296 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16597 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13301 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13301 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3296 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16597 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     13301 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     13301 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8337 |      8339 |      8339 |      8339 |      8344 |      8360 |      8420 |      3296 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1755 |     16597 |
|                    Δ                     |     -6775 |     -6776 |     -6776 |     -6776 |     -6781 |     -6782 |     -6665 |     13301 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        79 |     13301 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3296 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16597 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13301 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13301 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       156 |       162 |       166 |       172 |       178 |       196 |       309 |      5835 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        93 |     26604 |
|                    Δ                     |      -124 |      -129 |      -132 |      -137 |      -142 |      -150 |      -216 |     20769 |
|              Improvement %               |        79 |        80 |        80 |        80 |        80 |        77 |        70 |     20769 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       158 |       164 |       168 |       173 |       179 |       193 |       311 |      5835 |
|                  jbird                   |        34 |        35 |        36 |        36 |        38 |        48 |        96 |     26604 |
|                    Δ                     |      -124 |      -129 |      -132 |      -137 |      -141 |      -145 |      -215 |     20769 |
|              Improvement %               |        78 |        79 |        79 |        79 |        79 |        75 |        69 |     20769 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6410 |      6163 |      6019 |      5835 |      5635 |      5107 |      3232 |      5835 |
|                  jbird                   |     31291 |     30159 |     29455 |     28959 |     27919 |     21615 |     10748 |     26604 |
|                    Δ                     |     24881 |     23996 |     23436 |     23124 |     22284 |     16508 |      7516 |     20769 |
|              Improvement %               |       388 |       389 |       389 |       396 |       395 |       323 |       233 |     20769 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      5835 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20769 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20769 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5835 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20769 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20769 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5835 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20769 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20769 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5835 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26604 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20769 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     20769 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5835 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26604 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     20769 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     20769 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4324 |      4325 |      4325 |      4325 |      4325 |      4342 |      4372 |      5835 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       953 |      1018 |     26604 |
|                    Δ                     |     -3377 |     -3378 |     -3377 |     -3377 |     -3377 |     -3389 |     -3354 |     20769 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        77 |     20769 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5835 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26604 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20769 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     20769 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9042 |      9423 |      9583 |     10007 |     10167 |     12751 |     40417 |     76335 |
|                  jbird                   |      7458 |      7711 |      7959 |      8215 |      8423 |     10215 |     42167 |     87837 |
|                    Δ                     |     -1584 |     -1712 |     -1624 |     -1792 |     -1744 |     -2536 |      1750 |     11502 |
|              Improvement %               |        18 |        18 |        17 |        18 |        17 |        20 |        -4 |     11502 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10666 |     11087 |     11255 |     11751 |     11959 |     15383 |     42167 |     76335 |
|                  jbird                   |      9001 |      9335 |      9631 |      9919 |     10167 |     12543 |     43750 |     87837 |
|                    Δ                     |     -1665 |     -1752 |     -1624 |     -1832 |     -1792 |     -2840 |      1583 |     11502 |
|              Improvement %               |        16 |        16 |        14 |        16 |        15 |        18 |        -4 |     11502 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       106 |       104 |       100 |        98 |        78 |        25 |     76335 |
|                  jbird                   |       134 |       130 |       126 |       122 |       119 |        98 |        24 |     87837 |
|                    Δ                     |        23 |        24 |        22 |        22 |        21 |        20 |        -1 |     11502 |
|              Improvement %               |        21 |        23 |        21 |        22 |        21 |        26 |        -4 |     11502 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     76335 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     87837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11502 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11502 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76335 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11502 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11502 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76335 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11502 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11502 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     76335 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87837 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     11502 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     11502 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     76335 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     87837 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     11502 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11502 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       280 |     76335 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       238 |     87837 |
|                    Δ                     |       -48 |       -48 |       -48 |       -48 |       -48 |       -43 |       -42 |     11502 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        17 |        15 |     11502 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     76335 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87837 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     11502 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     11502 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1480 |      1528 |      1555 |      1586 |      1619 |      1706 |      1777 |       639 |
|                  jbird                   |       629 |       651 |       667 |       678 |       694 |       732 |       834 |      1490 |
|                    Δ                     |      -851 |      -877 |      -888 |      -908 |      -925 |      -974 |      -943 |       851 |
|              Improvement %               |        58 |        57 |        57 |        57 |        57 |        57 |        53 |       851 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1482 |      1529 |      1556 |      1588 |      1620 |      1712 |      1781 |       639 |
|                  jbird                   |       631 |       653 |       668 |       680 |       694 |       737 |       832 |      1490 |
|                    Δ                     |      -851 |      -876 |      -888 |      -908 |      -926 |      -975 |      -949 |       851 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        57 |        53 |       851 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       676 |       655 |       643 |       630 |       618 |       586 |       563 |       639 |
|                  jbird                   |      1590 |      1536 |      1501 |      1474 |      1441 |      1366 |      1199 |      1490 |
|                    Δ                     |       914 |       881 |       858 |       844 |       823 |       780 |       636 |       851 |
|              Improvement %               |       135 |       135 |       133 |       134 |       133 |       133 |       113 |       851 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |       639 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1490 |
|                    Δ                     |         2 |         0 |         0 |         1 |         1 |         1 |         1 |       851 |
|              Improvement %               |        -7 |         0 |         0 |        -3 |        -3 |        -3 |        -3 |       851 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       639 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       639 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       851 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       639 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1490 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       851 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       851 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       639 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1490 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       851 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       851 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       639 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1490 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       851 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        55 |        55 |       851 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       639 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1490 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       851 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       851 |

<p>
</details>

