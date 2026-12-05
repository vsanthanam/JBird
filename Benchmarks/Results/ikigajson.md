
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
|                ikigajson                 |      1769 |      1849 |      1892 |      1914 |      1942 |      2347 |      2868 |       526 |
|                  jbird                   |       904 |       932 |       945 |       958 |       976 |      1213 |      1444 |      1045 |
|                    Δ                     |      -865 |      -917 |      -947 |      -956 |      -966 |     -1134 |     -1424 |       519 |
|              Improvement %               |        49 |        50 |        50 |        50 |        50 |        48 |        50 |       519 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1771 |      1851 |      1892 |      1915 |      1940 |      2349 |      2863 |       526 |
|                  jbird                   |       906 |       933 |       946 |       959 |       976 |      1215 |      1441 |      1045 |
|                    Δ                     |      -865 |      -918 |      -946 |      -956 |      -964 |     -1134 |     -1422 |       519 |
|              Improvement %               |        49 |        50 |        50 |        50 |        50 |        48 |        50 |       519 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       565 |       541 |       528 |       523 |       515 |       426 |       349 |       526 |
|                  jbird                   |      1106 |      1074 |      1058 |      1043 |      1025 |       825 |       693 |      1045 |
|                    Δ                     |       541 |       533 |       530 |       520 |       510 |       399 |       344 |       519 |
|              Improvement %               |        96 |        99 |       100 |        99 |        99 |        94 |        99 |       519 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       526 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1045 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       519 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       519 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       526 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       519 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       519 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       526 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       519 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       519 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       526 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1045 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       519 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       519 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       526 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1045 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       519 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       519 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       526 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1045 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       519 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       519 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       526 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1045 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       519 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       519 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1814 |      1903 |      1936 |      1979 |      2006 |      2066 |      2196 |       514 |
|                  jbird                   |       976 |      1018 |      1038 |      1059 |      1086 |      1147 |      1198 |       955 |
|                    Δ                     |      -838 |      -885 |      -898 |      -920 |      -920 |      -919 |      -998 |       441 |
|              Improvement %               |        46 |        47 |        46 |        46 |        46 |        44 |        45 |       441 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1815 |      1902 |      1934 |      1979 |      2007 |      2066 |      2198 |       514 |
|                  jbird                   |       978 |      1020 |      1039 |      1061 |      1085 |      1140 |      1185 |       955 |
|                    Δ                     |      -837 |      -882 |      -895 |      -918 |      -922 |      -926 |     -1013 |       441 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        45 |        46 |       441 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       551 |       526 |       517 |       505 |       499 |       484 |       455 |       514 |
|                  jbird                   |      1025 |       982 |       964 |       945 |       921 |       873 |       835 |       955 |
|                    Δ                     |       474 |       456 |       447 |       440 |       422 |       389 |       380 |       441 |
|              Improvement %               |        86 |        87 |        86 |        87 |        85 |        80 |        84 |       441 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       514 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       955 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       441 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |       441 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       514 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       441 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       441 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       514 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       441 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       441 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       514 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       441 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       441 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       514 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       441 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       441 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       514 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       955 |
|                    Δ                     |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -23 |       441 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        45 |       441 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       514 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       441 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       441 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       439 |       457 |       472 |       485 |       497 |       521 |       669 |      2100 |
|                  jbird                   |       229 |       236 |       240 |       248 |       257 |       278 |       557 |      4049 |
|                    Δ                     |      -210 |      -221 |      -232 |      -237 |      -240 |      -243 |      -112 |      1949 |
|              Improvement %               |        48 |        48 |        49 |        49 |        48 |        47 |        17 |      1949 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       441 |       459 |       474 |       486 |       496 |       521 |       671 |      2100 |
|                  jbird                   |       231 |       238 |       242 |       249 |       258 |       275 |       431 |      4049 |
|                    Δ                     |      -210 |      -221 |      -232 |      -237 |      -238 |      -246 |      -240 |      1949 |
|              Improvement %               |        48 |        48 |        49 |        49 |        48 |        47 |        36 |      1949 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2278 |      2187 |      2119 |      2065 |      2014 |      1917 |      1494 |      2100 |
|                  jbird                   |      4368 |      4235 |      4167 |      4041 |      3899 |      3603 |      1797 |      4049 |
|                    Δ                     |      2090 |      2048 |      2048 |      1976 |      1885 |      1686 |       303 |      1949 |
|              Improvement %               |        92 |        94 |        97 |        96 |        94 |        88 |        20 |      1949 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2100 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4049 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1949 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1949 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1949 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1949 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1949 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1949 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2100 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1949 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1949 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2100 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4049 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1949 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1949 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12449 |     12452 |     12452 |     12452 |     12460 |     12476 |     12678 |      2100 |
|                  jbird                   |      6456 |      6459 |      6459 |      6463 |      6472 |      6517 |      6649 |      4049 |
|                    Δ                     |     -5993 |     -5993 |     -5993 |     -5989 |     -5988 |     -5959 |     -6029 |      1949 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      1949 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2100 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1949 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1949 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       452 |       473 |       487 |       498 |       507 |       531 |       582 |      2040 |
|                  jbird                   |       250 |       260 |       264 |       274 |       283 |       306 |       408 |      3682 |
|                    Δ                     |      -202 |      -213 |      -223 |      -224 |      -224 |      -225 |      -174 |      1642 |
|              Improvement %               |        45 |        45 |        46 |        45 |        44 |        42 |        30 |      1642 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       454 |       475 |       488 |       499 |       508 |       525 |       584 |      2040 |
|                  jbird                   |       252 |       261 |       266 |       276 |       284 |       303 |       332 |      3682 |
|                    Δ                     |      -202 |      -214 |      -222 |      -223 |      -224 |      -222 |      -252 |      1642 |
|              Improvement %               |        44 |        45 |        45 |        45 |        44 |        42 |        43 |      1642 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2211 |      2115 |      2057 |      2006 |      1971 |      1885 |      1717 |      2040 |
|                  jbird                   |      3998 |      3851 |      3785 |      3655 |      3533 |      3269 |      2452 |      3682 |
|                    Δ                     |      1787 |      1736 |      1728 |      1649 |      1562 |      1384 |       735 |      1642 |
|              Improvement %               |        81 |        82 |        84 |        82 |        79 |        73 |        43 |      1642 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2040 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3682 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1642 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1642 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2040 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1642 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1642 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2040 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1642 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1642 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2040 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1642 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1642 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2040 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3682 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1642 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1642 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12680 |     12681 |     12681 |     12681 |     12698 |     12706 |     12909 |      2040 |
|                  jbird                   |      6769 |      6771 |      6775 |      6775 |      6787 |      6832 |      6952 |      3682 |
|                    Δ                     |     -5911 |     -5910 |     -5906 |     -5906 |     -5911 |     -5874 |     -5957 |      1642 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |      1642 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2040 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1642 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1642 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       877 |       918 |       941 |       963 |       978 |      1012 |      1096 |      1059 |
|                  jbird                   |       459 |       482 |       498 |       508 |       520 |       667 |      1241 |      1985 |
|                    Δ                     |      -418 |      -436 |      -443 |      -455 |      -458 |      -345 |       145 |       926 |
|              Improvement %               |        48 |        47 |        47 |        47 |        47 |        34 |       -13 |       926 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       878 |       920 |       941 |       963 |       979 |      1010 |      1098 |      1059 |
|                  jbird                   |       460 |       484 |       499 |       509 |       520 |       613 |       792 |      1985 |
|                    Δ                     |      -418 |      -436 |      -442 |      -454 |      -459 |      -397 |      -306 |       926 |
|              Improvement %               |        48 |        47 |        47 |        47 |        47 |        39 |        28 |       926 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1141 |      1090 |      1063 |      1039 |      1023 |       988 |       912 |      1059 |
|                  jbird                   |      2180 |      2075 |      2010 |      1970 |      1924 |      1500 |       806 |      1985 |
|                    Δ                     |      1039 |       985 |       947 |       931 |       901 |       512 |      -106 |       926 |
|              Improvement %               |        91 |        90 |        89 |        90 |        88 |        52 |       -12 |       926 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1059 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1985 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1059 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1059 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1059 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       926 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       926 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1059 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1985 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       926 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       926 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1059 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      1985 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |       926 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       926 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1059 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       926 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       926 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       906 |       947 |       971 |       998 |      1011 |      1038 |      1075 |      1024 |
|                  jbird                   |       507 |       541 |       546 |       553 |       564 |       593 |       725 |      1814 |
|                    Δ                     |      -399 |      -406 |      -425 |      -445 |      -447 |      -445 |      -350 |       790 |
|              Improvement %               |        44 |        43 |        44 |        45 |        44 |        43 |        33 |       790 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       907 |       949 |       971 |       998 |      1012 |      1037 |      1079 |      1024 |
|                  jbird                   |       509 |       542 |       548 |       554 |       563 |       586 |       717 |      1814 |
|                    Δ                     |      -398 |      -407 |      -423 |      -444 |      -449 |      -451 |      -362 |       790 |
|              Improvement %               |        44 |        43 |        44 |        44 |        44 |        43 |        34 |       790 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1104 |      1056 |      1030 |      1002 |       990 |       964 |       930 |      1024 |
|                  jbird                   |      1972 |      1851 |      1833 |      1810 |      1775 |      1686 |      1380 |      1814 |
|                    Δ                     |       868 |       795 |       803 |       808 |       785 |       722 |       450 |       790 |
|              Improvement %               |        79 |        75 |        78 |        81 |        79 |        75 |        48 |       790 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      1024 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1814 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       790 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       790 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1024 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       790 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       790 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1024 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       790 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       790 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1024 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       790 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       790 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1024 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1814 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       790 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       790 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        25 |        25 |        25 |        25 |        25 |        25 |        26 |      1024 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1814 |
|                    Δ                     |       -12 |       -11 |       -11 |       -11 |       -11 |       -11 |       -12 |       790 |
|              Improvement %               |        48 |        44 |        44 |        44 |        44 |        44 |        46 |       790 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1024 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       790 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       790 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9032 |      9306 |      9437 |      9609 |      9716 |      9896 |      9929 |       106 |
|                  jbird                   |      4766 |      4948 |      5001 |      5063 |      5124 |      5779 |      6194 |       199 |
|                    Δ                     |     -4266 |     -4358 |     -4436 |     -4546 |     -4592 |     -4117 |     -3735 |        93 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        42 |        38 |        93 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9040 |      9306 |      9429 |      9601 |      9708 |      9888 |      9924 |       106 |
|                  jbird                   |      4768 |      4944 |      4997 |      5063 |      5116 |      5788 |      6188 |       199 |
|                    Δ                     |     -4272 |     -4362 |     -4432 |     -4538 |     -4592 |     -4100 |     -3736 |        93 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        41 |        38 |        93 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       107 |       106 |       104 |       103 |       101 |       101 |       106 |
|                  jbird                   |       210 |       202 |       200 |       198 |       195 |       173 |       161 |       199 |
|                    Δ                     |        99 |        95 |        94 |        94 |        92 |        72 |        60 |        93 |
|              Improvement %               |        89 |        89 |        89 |        90 |        89 |        71 |        59 |        93 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       106 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       199 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |        93 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        93 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        93 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        93 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       106 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        93 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        93 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       106 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       199 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        93 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        93 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       106 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       199 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        93 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        93 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       248 |       249 |       249 |       249 |       249 |       249 |       249 |       106 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       132 |       199 |
|                    Δ                     |      -119 |      -120 |      -120 |      -120 |      -120 |      -119 |      -117 |        93 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        47 |        93 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       106 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       199 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        93 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        93 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9256 |      9478 |      9568 |      9658 |      9748 |      9830 |      9927 |       105 |
|                  jbird                   |      5170 |      5427 |      5472 |      5497 |      5538 |      5685 |      5735 |       183 |
|                    Δ                     |     -4086 |     -4051 |     -4096 |     -4161 |     -4210 |     -4145 |     -4192 |        78 |
|              Improvement %               |        44 |        43 |        43 |        43 |        43 |        42 |        42 |        78 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9253 |      9470 |      9560 |      9658 |      9732 |      9814 |      9918 |       105 |
|                  jbird                   |      5176 |      5427 |      5472 |      5493 |      5538 |      5652 |      5660 |       183 |
|                    Δ                     |     -4077 |     -4043 |     -4088 |     -4165 |     -4194 |     -4162 |     -4258 |        78 |
|              Improvement %               |        44 |        43 |        43 |        43 |        43 |        42 |        43 |        78 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       108 |       106 |       105 |       104 |       103 |       102 |       101 |       105 |
|                  jbird                   |       193 |       184 |       183 |       182 |       181 |       176 |       174 |       183 |
|                    Δ                     |        85 |        78 |        78 |        78 |        78 |        74 |        73 |        78 |
|              Improvement %               |        79 |        74 |        74 |        75 |        76 |        73 |        72 |        78 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |       105 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       183 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |        78 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        78 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        78 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        78 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        78 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        78 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       183 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        78 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        78 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       105 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       183 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        78 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        78 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       254 |       105 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       183 |
|                    Δ                     |      -118 |      -118 |      -118 |      -118 |      -118 |      -117 |      -118 |        78 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        46 |        46 |        78 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       183 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        78 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        78 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       114 |       117 |       121 |       125 |       142 |       177 |      8194 |
|                  jbird                   |        59 |        64 |        65 |        66 |        67 |        80 |       137 |     14535 |
|                    Δ                     |       -52 |       -50 |       -52 |       -55 |       -58 |       -62 |       -40 |      6341 |
|              Improvement %               |        47 |        44 |        44 |        45 |        46 |        44 |        23 |      6341 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       112 |       116 |       119 |       123 |       127 |       138 |       179 |      8194 |
|                  jbird                   |        61 |        66 |        67 |        67 |        69 |        80 |       134 |     14535 |
|                    Δ                     |       -51 |       -50 |       -52 |       -56 |       -58 |       -58 |       -45 |      6341 |
|              Improvement %               |        46 |        43 |        44 |        46 |        46 |        42 |        25 |      6341 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9026 |      8775 |      8527 |      8239 |      8007 |      7043 |      5639 |      8194 |
|                  jbird                   |     16830 |     15639 |     15439 |     15231 |     14895 |     12567 |      7306 |     14535 |
|                    Δ                     |      7804 |      6864 |      6912 |      6992 |      6888 |      5524 |      1667 |      6341 |
|              Improvement %               |        86 |        78 |        81 |        85 |        86 |        78 |        30 |      6341 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      8194 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6341 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6341 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8194 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6341 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6341 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8194 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6341 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6341 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8194 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6341 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6341 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8194 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14535 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6341 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6341 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3107 |      3107 |      3107 |      3107 |      3107 |      3125 |      3155 |      8194 |
|                  jbird                   |      1633 |      1634 |      1636 |      1637 |      1638 |      1655 |      1771 |     14535 |
|                    Δ                     |     -1474 |     -1473 |     -1471 |     -1470 |     -1469 |     -1470 |     -1384 |      6341 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        44 |      6341 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8194 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6341 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6341 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       114 |       117 |       121 |       125 |       129 |       146 |       174 |      7974 |
|                  jbird                   |        65 |        70 |        70 |        71 |        73 |        86 |       153 |     13397 |
|                    Δ                     |       -49 |       -47 |       -51 |       -54 |       -56 |       -60 |       -21 |      5423 |
|              Improvement %               |        43 |        40 |        42 |        43 |        43 |        41 |        12 |      5423 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       119 |       122 |       127 |       130 |       143 |       175 |      7974 |
|                  jbird                   |        66 |        71 |        72 |        73 |        75 |        86 |       154 |     13397 |
|                    Δ                     |       -49 |       -48 |       -50 |       -54 |       -55 |       -57 |       -21 |      5423 |
|              Improvement %               |        43 |        40 |        41 |        43 |        42 |        40 |        12 |      5423 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8804 |      8519 |      8287 |      7995 |      7787 |      6847 |      5761 |      7974 |
|                  jbird                   |     15414 |     14383 |     14207 |     14023 |     13671 |     11575 |      6554 |     13397 |
|                    Δ                     |      6610 |      5864 |      5920 |      6028 |      5884 |      4728 |       793 |      5423 |
|              Improvement %               |        75 |        69 |        71 |        75 |        76 |        69 |        14 |      5423 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      7974 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5423 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5423 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7974 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5423 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5423 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7974 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5423 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5423 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7974 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5423 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5423 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7974 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13397 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      5423 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      5423 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3163 |      3164 |      3164 |      3164 |      3164 |      3183 |      3223 |      7974 |
|                  jbird                   |      1711 |      1712 |      1714 |      1715 |      1717 |      1735 |      1770 |     13397 |
|                    Δ                     |     -1452 |     -1452 |     -1450 |     -1449 |     -1447 |     -1448 |     -1453 |      5423 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        45 |        45 |      5423 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7974 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5423 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5423 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       410 |       432 |       444 |       455 |       467 |       493 |       630 |      2230 |
|                  jbird                   |        63 |        71 |        74 |        76 |        78 |        89 |       142 |     12914 |
|                    Δ                     |      -347 |      -361 |      -370 |      -379 |      -389 |      -404 |      -488 |     10684 |
|              Improvement %               |        85 |        84 |        83 |        83 |        83 |        82 |        77 |     10684 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       412 |       434 |       445 |       457 |       468 |       489 |       632 |      2230 |
|                  jbird                   |        64 |        73 |        76 |        77 |        80 |        89 |       125 |     12914 |
|                    Δ                     |      -348 |      -361 |      -369 |      -380 |      -388 |      -400 |      -507 |     10684 |
|              Improvement %               |        84 |        83 |        83 |        83 |        83 |        82 |        80 |     10684 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2439 |      2315 |      2255 |      2199 |      2141 |      2027 |      1588 |      2230 |
|                  jbird                   |     15936 |     14015 |     13519 |     13223 |     12807 |     11271 |      7067 |     12914 |
|                    Δ                     |     13497 |     11700 |     11264 |     11024 |     10666 |      9244 |      5479 |     10684 |
|              Improvement %               |       553 |       505 |       500 |       501 |       498 |       456 |       345 |     10684 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      2230 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10684 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10684 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2230 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10684 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10684 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2230 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10684 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10684 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2230 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10684 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     10684 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2230 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12914 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |     10684 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |     10684 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13312 |     13320 |     13320 |     13320 |     13328 |     13345 |     13480 |      2230 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1972 |      2204 |     12914 |
|                    Δ                     |    -11358 |    -11365 |    -11365 |    -11365 |    -11373 |    -11373 |    -11276 |     10684 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        84 |     10684 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2230 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10684 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |     10684 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8801 |      8987 |      9085 |      9265 |      9404 |      9634 |      9747 |       110 |
|                  jbird                   |      3510 |      3615 |      3662 |      3736 |      3789 |      3871 |      4162 |       272 |
|                    Δ                     |     -5291 |     -5372 |     -5423 |     -5529 |     -5615 |     -5763 |     -5585 |       162 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        57 |       162 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8803 |      8987 |      9077 |      9257 |      9404 |      9634 |      9747 |       110 |
|                  jbird                   |      3500 |      3611 |      3660 |      3736 |      3779 |      3860 |      4150 |       272 |
|                    Δ                     |     -5303 |     -5376 |     -5417 |     -5521 |     -5625 |     -5774 |     -5597 |       162 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        57 |       162 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       114 |       111 |       110 |       108 |       106 |       104 |       103 |       110 |
|                  jbird                   |       285 |       277 |       273 |       268 |       264 |       258 |       240 |       272 |
|                    Δ                     |       171 |       166 |       163 |       160 |       158 |       154 |       137 |       162 |
|              Improvement %               |       150 |       150 |       148 |       148 |       149 |       148 |       133 |       162 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        37 |        37 |        37 |        37 |        37 |        37 |       110 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       272 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       162 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       162 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       162 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       110 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       272 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       162 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       162 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       110 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       272 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       162 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       162 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       278 |       278 |       278 |       278 |       278 |       278 |       278 |       110 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       118 |       272 |
|                    Δ                     |      -161 |      -161 |      -161 |      -161 |      -161 |      -161 |      -160 |       162 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |       162 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       110 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       272 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       162 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       162 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        36 |        37 |        38 |        39 |        52 |       116 |     24403 |
|                  jbird                   |        21 |        22 |        22 |        22 |        23 |        32 |       157 |     38518 |
|                    Δ                     |       -14 |       -14 |       -15 |       -16 |       -16 |       -20 |        41 |     14115 |
|              Improvement %               |        40 |        39 |        41 |        42 |        41 |        38 |       -35 |     14115 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        38 |        40 |        41 |        52 |       117 |     24403 |
|                  jbird                   |        22 |        24 |        24 |        24 |        24 |        34 |       140 |     38518 |
|                    Δ                     |       -15 |       -14 |       -14 |       -16 |       -17 |       -18 |        23 |     14115 |
|              Improvement %               |        41 |        37 |        37 |        40 |        41 |        35 |       -20 |     14115 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        29 |        28 |        27 |        26 |        26 |        19 |         9 |     24403 |
|                  jbird                   |        48 |        46 |        45 |        45 |        44 |        31 |         6 |     38518 |
|                    Δ                     |        19 |        18 |        18 |        19 |        18 |        12 |        -3 |     14115 |
|              Improvement %               |        66 |        64 |        67 |        73 |        69 |        63 |       -33 |     14115 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24403 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14115 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24403 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14115 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24403 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14115 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24403 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     14115 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     14115 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     24403 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     38518 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     14115 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     14115 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1171 |      1171 |      1172 |      1172 |      1172 |      1178 |      1222 |     24403 |
|                  jbird                   |       557 |       558 |       558 |       558 |       558 |       568 |       606 |     38518 |
|                    Δ                     |      -614 |      -613 |      -614 |      -614 |      -614 |      -610 |      -616 |     14115 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        50 |     14115 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     24403 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     14115 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     14115 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       285 |       302 |       311 |       321 |       328 |       347 |       476 |      3171 |
|                  jbird                   |        51 |        56 |        58 |        60 |        63 |        73 |       510 |     16236 |
|                    Δ                     |      -234 |      -246 |      -253 |      -261 |      -265 |      -274 |        34 |     13065 |
|              Improvement %               |        82 |        81 |        81 |        81 |        81 |        79 |        -7 |     13065 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       287 |       304 |       313 |       322 |       329 |       343 |       477 |      3171 |
|                  jbird                   |        52 |        57 |        59 |        61 |        64 |        72 |       237 |     16236 |
|                    Δ                     |      -235 |      -247 |      -254 |      -261 |      -265 |      -271 |      -240 |     13065 |
|              Improvement %               |        82 |        81 |        81 |        81 |        81 |        79 |        50 |     13065 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3510 |      3313 |      3213 |      3121 |      3049 |      2887 |      2101 |      3171 |
|                  jbird                   |     19721 |     17951 |     17375 |     16799 |     15959 |     13679 |      1960 |     16236 |
|                    Δ                     |     16211 |     14638 |     14162 |     13678 |     12910 |     10792 |      -141 |     13065 |
|              Improvement %               |       462 |       442 |       441 |       438 |       423 |       374 |        -7 |     13065 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      3171 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13065 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13065 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3171 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13065 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13065 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3171 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13065 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13065 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3171 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13065 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13065 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3171 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16236 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     13065 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     13065 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8331 |      8331 |      8331 |      8331 |      8339 |      8356 |      8413 |      3171 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1798 |     16236 |
|                    Δ                     |     -6769 |     -6768 |     -6768 |     -6768 |     -6776 |     -6778 |     -6615 |     13065 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        79 |     13065 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3171 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     13065 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     13065 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       157 |       161 |       165 |       170 |       175 |       192 |       317 |      5887 |
|                  jbird                   |        33 |        35 |        36 |        37 |        40 |        54 |       886 |     24521 |
|                    Δ                     |      -124 |      -126 |      -129 |      -133 |      -135 |      -138 |       569 |     18634 |
|              Improvement %               |        79 |        78 |        78 |        78 |        77 |        72 |      -179 |     18634 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       158 |       162 |       167 |       172 |       177 |       190 |       319 |      5887 |
|                  jbird                   |        34 |        37 |        38 |        39 |        42 |        54 |       141 |     24521 |
|                    Δ                     |      -124 |      -125 |      -129 |      -133 |      -135 |      -136 |      -178 |     18634 |
|              Improvement %               |        78 |        77 |        77 |        77 |        76 |        72 |        56 |     18634 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6380 |      6231 |      6071 |      5879 |      5707 |      5199 |      3152 |      5887 |
|                  jbird                   |     30730 |     28207 |     27759 |     26911 |     24959 |     18447 |      1129 |     24521 |
|                    Δ                     |     24350 |     21976 |     21688 |     21032 |     19252 |     13248 |     -2023 |     18634 |
|              Improvement %               |       382 |       353 |       357 |       358 |       337 |       255 |       -64 |     18634 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      5887 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18634 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18634 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5887 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18634 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18634 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5887 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18634 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18634 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5887 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     18634 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     18634 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5887 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24521 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     18634 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     18634 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4321 |      4321 |      4321 |      4321 |      4321 |      4342 |      4369 |      5887 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       959 |      1070 |     24521 |
|                    Δ                     |     -3374 |     -3374 |     -3373 |     -3373 |     -3373 |     -3383 |     -3299 |     18634 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        76 |     18634 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5887 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     18634 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     18634 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9042 |      9375 |      9503 |     10007 |     10167 |     12503 |     46708 |     76590 |
|                  jbird                   |      7708 |      8295 |      8335 |      8423 |      8543 |     12167 |    109042 |     84022 |
|                    Δ                     |     -1334 |     -1080 |     -1168 |     -1584 |     -1624 |      -336 |     62334 |      7432 |
|              Improvement %               |        15 |        12 |        12 |        16 |        16 |         3 |      -133 |      7432 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        12 |        12 |        15 |        49 |     76590 |
|                  jbird                   |         9 |        10 |        10 |        10 |        10 |        15 |        79 |     84022 |
|                    Δ                     |        -2 |        -1 |        -1 |        -2 |        -2 |         0 |        30 |      7432 |
|              Improvement %               |        18 |         9 |         9 |        17 |        17 |         0 |       -61 |      7432 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       107 |       105 |       100 |        98 |        80 |        21 |     76590 |
|                  jbird                   |       130 |       121 |       120 |       119 |       117 |        82 |         9 |     84022 |
|                    Δ                     |        19 |        14 |        15 |        19 |        19 |         2 |       -12 |      7432 |
|              Improvement %               |        17 |        13 |        14 |        19 |        19 |         2 |       -57 |      7432 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     76590 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7432 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7432 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76590 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7432 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7432 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76590 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7432 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7432 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     76590 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |      7432 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |      7432 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     76590 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84022 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      7432 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |      7432 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       308 |     76590 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       258 |     84022 |
|                    Δ                     |       -48 |       -48 |       -48 |       -48 |       -48 |       -43 |       -50 |      7432 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        17 |        16 |      7432 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     76590 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |      7432 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |      7432 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1473 |      1528 |      1583 |      1634 |      1678 |      1725 |      1778 |       629 |
|                  jbird                   |       633 |       682 |       696 |       718 |       835 |      1364 |      2357 |      1345 |
|                    Δ                     |      -840 |      -846 |      -887 |      -916 |      -843 |      -361 |       579 |       716 |
|              Improvement %               |        57 |        55 |        56 |        56 |        50 |        21 |       -33 |       716 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1475 |      1529 |      1584 |      1633 |      1679 |      1724 |      1772 |       629 |
|                  jbird                   |       634 |       684 |       698 |       718 |       803 |      1177 |      1317 |      1345 |
|                    Δ                     |      -841 |      -845 |      -886 |      -915 |      -876 |      -547 |      -455 |       716 |
|              Improvement %               |        57 |        55 |        56 |        56 |        52 |        32 |        26 |       716 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       679 |       655 |       632 |       612 |       596 |       580 |       563 |       629 |
|                  jbird                   |      1580 |      1466 |      1437 |      1393 |      1199 |       734 |       424 |      1345 |
|                    Δ                     |       901 |       811 |       805 |       781 |       603 |       154 |      -139 |       716 |
|              Improvement %               |       133 |       124 |       127 |       128 |       101 |        27 |       -25 |       716 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        32 |        32 |        32 |        32 |        32 |        32 |       629 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1345 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       716 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |       716 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       629 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       716 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       716 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       629 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       716 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       716 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       629 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       716 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       716 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       629 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1345 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       716 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       716 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       629 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1345 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -22 |       -21 |       -21 |       716 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        55 |        55 |       716 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       629 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       716 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       716 |

<p>
</details>

