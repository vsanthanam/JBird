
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
|                ikigajson                 |      1823 |      1889 |      1908 |      1927 |      1945 |      2322 |      2867 |       520 |
|                  jbird                   |       125 |       134 |       135 |       137 |       141 |       171 |      4181 |      7088 |
|                    Δ                     |     -1698 |     -1755 |     -1773 |     -1790 |     -1804 |     -2151 |      1314 |      6568 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |       -46 |      6568 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1824 |      1890 |      1908 |      1927 |      1947 |      2333 |      2873 |       520 |
|                  jbird                   |       126 |       136 |       137 |       139 |       143 |       173 |       275 |      7088 |
|                    Δ                     |     -1698 |     -1754 |     -1771 |     -1788 |     -1804 |     -2160 |     -2598 |      6568 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        90 |      6568 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       549 |       529 |       524 |       519 |       514 |       431 |       349 |       520 |
|                  jbird                   |      8019 |      7471 |      7391 |      7287 |      7107 |      5847 |       239 |      7088 |
|                    Δ                     |      7470 |      6942 |      6867 |      6768 |      6593 |      5416 |      -110 |      6568 |
|              Improvement %               |      1361 |      1312 |      1310 |      1304 |      1283 |      1257 |       -32 |      6568 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        32 |        34 |        34 |        34 |        34 |        34 |        34 |       520 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7088 |
|                    Δ                     |        -1 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      6568 |
|              Improvement %               |         3 |         6 |         6 |         6 |         6 |         6 |         6 |      6568 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       520 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6568 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6568 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       520 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6568 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6568 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       520 |
|                  jbird                   |       699 |       699 |       699 |       699 |       699 |       699 |       699 |      7088 |
|                    Δ                     |       688 |       688 |       688 |       688 |       688 |       688 |       688 |      6568 |
|              Improvement %               |     -6255 |     -6255 |     -6255 |     -6255 |     -6255 |     -6255 |     -6255 |      6568 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       520 |
|                  jbird                   |       490 |       490 |       490 |       490 |       490 |       490 |       490 |      7088 |
|                    Δ                     |     -2109 |     -2109 |     -2109 |     -2109 |     -2109 |     -2109 |     -2109 |      6568 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      6568 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     49861 |     49873 |     49873 |     49906 |     49906 |     49906 |     50601 |       520 |
|                  jbird                   |      3020 |      3021 |      3021 |      3021 |      3021 |      3039 |      3255 |      7088 |
|                    Δ                     |    -46841 |    -46852 |    -46852 |    -46885 |    -46885 |    -46867 |    -47346 |      6568 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      6568 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       520 |
|                  jbird                   |       699 |       699 |       699 |       699 |       699 |       699 |       699 |      7088 |
|                    Δ                     |       688 |       688 |       688 |       688 |       688 |       688 |       688 |      6568 |
|              Improvement %               |     -6255 |     -6255 |     -6255 |     -6255 |     -6255 |     -6255 |     -6255 |      6568 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1865 |      1947 |      1962 |      1975 |      1991 |      2034 |      2088 |       509 |
|                  jbird                   |       175 |       185 |       190 |       196 |       201 |       220 |      5999 |      5116 |
|                    Δ                     |     -1690 |     -1762 |     -1772 |     -1779 |     -1790 |     -1814 |      3911 |      4607 |
|              Improvement %               |        91 |        90 |        90 |        90 |        90 |        89 |      -187 |      4607 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1867 |      1948 |      1963 |      1975 |      1991 |      2030 |      2090 |       509 |
|                  jbird                   |       176 |       187 |       191 |       198 |       203 |       215 |       256 |      5116 |
|                    Δ                     |     -1691 |     -1761 |     -1772 |     -1777 |     -1788 |     -1815 |     -1834 |      4607 |
|              Improvement %               |        91 |        90 |        90 |        90 |        90 |        89 |        88 |      4607 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       536 |       514 |       510 |       506 |       502 |       492 |       479 |       509 |
|                  jbird                   |      5725 |      5407 |      5275 |      5091 |      4967 |      4547 |       167 |      5116 |
|                    Δ                     |      5189 |      4893 |      4765 |      4585 |      4465 |      4055 |      -312 |      4607 |
|              Improvement %               |       968 |       952 |       934 |       906 |       889 |       824 |       -65 |      4607 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        32 |        34 |        34 |        34 |        34 |        34 |        34 |       509 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      5116 |
|                    Δ                     |        -1 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      4607 |
|              Improvement %               |         3 |         6 |         6 |         6 |         6 |         6 |         6 |      4607 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       509 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5116 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4607 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4607 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       509 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5116 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4607 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4607 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       509 |
|                  jbird                   |       693 |       693 |       693 |       693 |       693 |       693 |       693 |      5116 |
|                    Δ                     |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      4607 |
|              Improvement %               |     -6200 |     -6200 |     -6200 |     -6200 |     -6200 |     -6200 |     -6200 |      4607 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       509 |
|                  jbird                   |       488 |       488 |       488 |       488 |       488 |       488 |       488 |      5116 |
|                    Δ                     |     -2111 |     -2111 |     -2111 |     -2111 |     -2111 |     -2111 |     -2111 |      4607 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      4607 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     50791 |     50823 |     50823 |     50823 |     50823 |     50856 |     51740 |       509 |
|                  jbird                   |      3370 |      3371 |      3371 |      3373 |      3373 |      3389 |      3502 |      5116 |
|                    Δ                     |    -47421 |    -47452 |    -47452 |    -47450 |    -47450 |    -47467 |    -48238 |      4607 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      4607 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       509 |
|                  jbird                   |       693 |       693 |       693 |       693 |       693 |       693 |       693 |      5116 |
|                    Δ                     |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      4607 |
|              Improvement %               |     -6200 |     -6200 |     -6200 |     -6200 |     -6200 |     -6200 |     -6200 |      4607 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       441 |       473 |       477 |       481 |       487 |       509 |       542 |      2070 |
|                  jbird                   |        73 |        79 |        82 |        84 |        86 |        94 |      6777 |     11706 |
|                    Δ                     |      -368 |      -394 |      -395 |      -397 |      -401 |      -415 |      6235 |      9636 |
|              Improvement %               |        83 |        83 |        83 |        83 |        82 |        82 |     -1150 |      9636 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       442 |       474 |       479 |       483 |       489 |       503 |       544 |      2070 |
|                  jbird                   |        74 |        80 |        83 |        85 |        88 |        96 |       154 |     11706 |
|                    Δ                     |      -368 |      -394 |      -396 |      -398 |      -401 |      -407 |      -390 |      9636 |
|              Improvement %               |        83 |        83 |        83 |        82 |        82 |        81 |        72 |      9636 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2268 |      2117 |      2097 |      2081 |      2055 |      1964 |      1845 |      2070 |
|                  jbird                   |     13714 |     12711 |     12271 |     11935 |     11639 |     10671 |       148 |     11706 |
|                    Δ                     |     11446 |     10594 |     10174 |      9854 |      9584 |      8707 |     -1697 |      9636 |
|              Improvement %               |       505 |       500 |       485 |       474 |       466 |       443 |       -92 |      9636 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2070 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     11706 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9636 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2070 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9636 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2070 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9636 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2070 |
|                  jbird                   |       673 |       673 |       673 |       673 |       673 |       673 |       673 |     11706 |
|                    Δ                     |       664 |       664 |       664 |       664 |       664 |       664 |       664 |      9636 |
|              Improvement %               |     -7378 |     -7378 |     -7378 |     -7378 |     -7378 |     -7378 |     -7378 |      9636 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2070 |
|                  jbird                   |       325 |       325 |       325 |       325 |       325 |       325 |       325 |     11706 |
|                    Δ                     |      -308 |      -308 |      -308 |      -308 |      -308 |      -308 |      -308 |      9636 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |      9636 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12480 |     12485 |     12485 |     12485 |     12485 |     12509 |     12736 |      2070 |
|                  jbird                   |      1849 |      1849 |      1850 |      1850 |      1850 |      1865 |      1931 |     11706 |
|                    Δ                     |    -10631 |    -10636 |    -10635 |    -10635 |    -10635 |    -10644 |    -10805 |      9636 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        85 |      9636 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2070 |
|                  jbird                   |       673 |       673 |       673 |       673 |       673 |       673 |       673 |     11706 |
|                    Δ                     |       664 |       664 |       664 |       664 |       664 |       664 |       664 |      9636 |
|              Improvement %               |     -7378 |     -7378 |     -7378 |     -7378 |     -7378 |     -7378 |     -7378 |      9636 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       456 |       490 |       494 |       501 |       511 |       528 |       562 |      2002 |
|                  jbird                   |        84 |        90 |        91 |        92 |        95 |       104 |       137 |     10549 |
|                    Δ                     |      -372 |      -400 |      -403 |      -409 |      -416 |      -424 |      -425 |      8547 |
|              Improvement %               |        82 |        82 |        82 |        82 |        81 |        80 |        76 |      8547 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       457 |       492 |       496 |       504 |       513 |       525 |       554 |      2002 |
|                  jbird                   |        85 |        92 |        93 |        94 |        97 |       106 |       129 |     10549 |
|                    Δ                     |      -372 |      -400 |      -403 |      -410 |      -416 |      -419 |      -425 |      8547 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        80 |        77 |      8547 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2195 |      2043 |      2024 |      1995 |      1956 |      1893 |      1781 |      2002 |
|                  jbird                   |     11946 |     11127 |     10991 |     10847 |     10487 |      9647 |      7277 |     10549 |
|                    Δ                     |      9751 |      9084 |      8967 |      8852 |      8531 |      7754 |      5496 |      8547 |
|              Improvement %               |       444 |       445 |       443 |       444 |       436 |       410 |       309 |      8547 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2002 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     10549 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8547 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8547 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2002 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10549 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8547 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8547 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2002 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10549 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8547 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8547 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2002 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     10549 |
|                    Δ                     |       661 |       661 |       661 |       661 |       661 |       661 |       661 |      8547 |
|              Improvement %               |     -7344 |     -7344 |     -7344 |     -7344 |     -7344 |     -7344 |     -7344 |      8547 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      2002 |
|                  jbird                   |       324 |       324 |       324 |       324 |       324 |       324 |       324 |     10549 |
|                    Δ                     |      -309 |      -309 |      -309 |      -309 |      -309 |      -309 |      -309 |      8547 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |      8547 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12711 |     12714 |     12714 |     12714 |     12722 |     12739 |     12978 |      2002 |
|                  jbird                   |      1958 |      1959 |      1959 |      1959 |      1960 |      1974 |      2033 |     10549 |
|                    Δ                     |    -10753 |    -10755 |    -10755 |    -10755 |    -10762 |    -10765 |    -10945 |      8547 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        84 |      8547 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2002 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     10549 |
|                    Δ                     |       661 |       661 |       661 |       661 |       661 |       661 |       661 |      8547 |
|              Improvement %               |     -7344 |     -7344 |     -7344 |     -7344 |     -7344 |     -7344 |     -7344 |      8547 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       881 |       946 |       961 |       973 |       982 |      1004 |      1060 |      1039 |
|                  jbird                   |        92 |        98 |        99 |       100 |       101 |       118 |       186 |      9772 |
|                    Δ                     |      -789 |      -848 |      -862 |      -873 |      -881 |      -886 |      -874 |      8733 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        82 |      8733 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       883 |       947 |       963 |       974 |       982 |      1000 |      1063 |      1039 |
|                  jbird                   |        93 |       100 |       101 |       102 |       103 |       114 |       189 |      9772 |
|                    Δ                     |      -790 |      -847 |      -862 |      -872 |      -879 |      -886 |      -874 |      8733 |
|              Improvement %               |        89 |        89 |        90 |        90 |        90 |        89 |        82 |      8733 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1135 |      1058 |      1041 |      1028 |      1019 |       997 |       943 |      1039 |
|                  jbird                   |     10889 |     10167 |     10079 |      9999 |      9903 |      8495 |      5388 |      9772 |
|                    Δ                     |      9754 |      9109 |      9038 |      8971 |      8884 |      7498 |      4445 |      8733 |
|              Improvement %               |       859 |       861 |       868 |       873 |       872 |       752 |       471 |      8733 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1039 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      9772 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      8733 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |      8733 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1039 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8733 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8733 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1039 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8733 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8733 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1039 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      9772 |
|                    Δ                     |       672 |       672 |       672 |       672 |       672 |       672 |       672 |      8733 |
|              Improvement %               |     -6720 |     -6720 |     -6720 |     -6720 |     -6720 |     -6720 |     -6720 |      8733 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1039 |
|                  jbird                   |       445 |       445 |       445 |       445 |       445 |       445 |       445 |      9772 |
|                    Δ                     |      -843 |      -843 |      -843 |      -843 |      -843 |      -843 |      -843 |      8733 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |      8733 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     24942 |     24953 |     24953 |     24953 |     24969 |     24986 |     25384 |      1039 |
|                  jbird                   |      2243 |      2245 |      2245 |      2245 |      2245 |      2261 |      2508 |      9772 |
|                    Δ                     |    -22699 |    -22708 |    -22708 |    -22708 |    -22724 |    -22725 |    -22876 |      8733 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        90 |      8733 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1039 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      9772 |
|                    Δ                     |       672 |       672 |       672 |       672 |       672 |       672 |       672 |      8733 |
|              Improvement %               |     -6720 |     -6720 |     -6720 |     -6720 |     -6720 |     -6720 |     -6720 |      8733 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       920 |       975 |       983 |       992 |      1007 |      1026 |      1051 |      1014 |
|                  jbird                   |       113 |       122 |       123 |       124 |       126 |       146 |       163 |      7907 |
|                    Δ                     |      -807 |      -853 |      -860 |      -868 |      -881 |      -880 |      -888 |      6893 |
|              Improvement %               |        88 |        87 |        87 |        88 |        87 |        86 |        84 |      6893 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       922 |       977 |       985 |       994 |      1005 |      1026 |      1045 |      1014 |
|                  jbird                   |       115 |       123 |       125 |       126 |       128 |       140 |       158 |      7907 |
|                    Δ                     |      -807 |      -854 |      -860 |      -868 |      -877 |      -886 |      -887 |      6893 |
|              Improvement %               |        88 |        87 |        87 |        87 |        87 |        86 |        85 |      6893 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1087 |      1025 |      1018 |      1008 |       993 |       975 |       951 |      1014 |
|                  jbird                   |      8820 |      8223 |      8107 |      8043 |      7947 |      6879 |      6137 |      7907 |
|                    Δ                     |      7733 |      7198 |      7089 |      7035 |      6954 |      5904 |      5186 |      6893 |
|              Improvement %               |       711 |       702 |       696 |       698 |       700 |       606 |       545 |      6893 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1014 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7907 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      6893 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |      6893 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1014 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7907 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6893 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6893 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1014 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7907 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6893 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6893 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1014 |
|                  jbird                   |       679 |       679 |       679 |       679 |       679 |       679 |       679 |      7907 |
|                    Δ                     |       669 |       669 |       669 |       669 |       669 |       669 |       669 |      6893 |
|              Improvement %               |     -6690 |     -6690 |     -6690 |     -6690 |     -6690 |     -6690 |     -6690 |      6893 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1014 |
|                  jbird                   |       444 |       444 |       444 |       444 |       444 |       444 |       444 |      7907 |
|                    Δ                     |      -844 |      -844 |      -844 |      -844 |      -844 |      -844 |      -844 |      6893 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |      6893 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     25405 |     25412 |     25412 |     25412 |     25428 |     25444 |     25904 |      1014 |
|                  jbird                   |      2440 |      2441 |      2441 |      2441 |      2441 |      2458 |      2542 |      7907 |
|                    Δ                     |    -22965 |    -22971 |    -22971 |    -22971 |    -22987 |    -22986 |    -23362 |      6893 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      6893 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      1014 |
|                  jbird                   |       679 |       679 |       679 |       679 |       679 |       679 |       679 |      7907 |
|                    Δ                     |       669 |       669 |       669 |       669 |       669 |       669 |       669 |      6893 |
|              Improvement %               |     -6690 |     -6690 |     -6690 |     -6690 |     -6690 |     -6690 |     -6690 |      6893 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9349 |      9495 |      9568 |      9650 |      9732 |      9986 |     10127 |       105 |
|                  jbird                   |       361 |       383 |       390 |       393 |       398 |       418 |       466 |      2553 |
|                    Δ                     |     -8988 |     -9112 |     -9178 |     -9257 |     -9334 |     -9568 |     -9661 |      2448 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        95 |      2448 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9343 |      9495 |      9560 |      9642 |      9732 |      9978 |     10121 |       105 |
|                  jbird                   |       362 |       385 |       391 |       395 |       400 |       412 |       469 |      2553 |
|                    Δ                     |     -8981 |     -9110 |     -9169 |     -9247 |     -9332 |     -9566 |     -9652 |      2448 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        95 |      2448 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       107 |       105 |       105 |       104 |       103 |       100 |        99 |       105 |
|                  jbird                   |      2772 |      2609 |      2567 |      2543 |      2515 |      2393 |      2148 |      2553 |
|                    Δ                     |      2665 |      2504 |      2462 |      2439 |      2412 |      2293 |      2049 |      2448 |
|              Improvement %               |      2491 |      2385 |      2345 |      2345 |      2342 |      2293 |      2070 |      2448 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       105 |
|                  jbird                   |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      2553 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      2448 |
|              Improvement %               |        21 |        20 |        20 |        20 |        20 |        20 |        20 |      2448 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2553 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2448 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2448 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       105 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2553 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2448 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2448 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |       695 |       695 |       695 |       695 |       695 |       695 |       695 |      2553 |
|                    Δ                     |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      2448 |
|              Improvement %               |     -5246 |     -5246 |     -5246 |     -5246 |     -5246 |     -5246 |     -5246 |      2448 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     14657 |     14657 |     14657 |     14657 |     14657 |     14657 |     14657 |       105 |
|                  jbird                   |      1186 |      1186 |      1186 |      1186 |      1186 |      1186 |      1186 |      2553 |
|                    Δ                     |    -13471 |    -13471 |    -13471 |    -13471 |    -13471 |    -13471 |    -13471 |      2448 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      2448 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |    249050 |    249168 |    249168 |    249168 |    249168 |    249299 |    249791 |       105 |
|                  jbird                   |      8611 |      8618 |      8618 |      8618 |      8618 |      8634 |      9045 |      2553 |
|                    Δ                     |   -240439 |   -240550 |   -240550 |   -240550 |   -240550 |   -240665 |   -240746 |      2448 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |      2448 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       105 |
|                  jbird                   |       695 |       695 |       695 |       695 |       695 |       695 |       695 |      2553 |
|                    Δ                     |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      2448 |
|              Improvement %               |     -5246 |     -5246 |     -5246 |     -5246 |     -5246 |     -5246 |     -5246 |      2448 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9624 |      9765 |      9847 |      9978 |     10084 |     10191 |     10196 |       102 |
|                  jbird                   |       602 |       618 |       637 |       649 |       654 |       675 |       721 |      1567 |
|                    Δ                     |     -9022 |     -9147 |     -9210 |     -9329 |     -9430 |     -9516 |     -9475 |      1465 |
|              Improvement %               |        94 |        94 |        94 |        93 |        94 |        93 |        93 |      1465 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9623 |      9757 |      9847 |      9978 |     10076 |     10191 |     10194 |       102 |
|                  jbird                   |       604 |       620 |       639 |       650 |       655 |       670 |       725 |      1567 |
|                    Δ                     |     -9019 |     -9137 |     -9208 |     -9328 |     -9421 |     -9521 |     -9469 |      1465 |
|              Improvement %               |        94 |        94 |        94 |        93 |        93 |        93 |        93 |      1465 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       104 |       102 |       102 |       100 |        99 |        98 |        98 |       102 |
|                  jbird                   |      1661 |      1618 |      1570 |      1543 |      1529 |      1482 |      1386 |      1567 |
|                    Δ                     |      1557 |      1516 |      1468 |      1443 |      1430 |      1384 |      1288 |      1465 |
|              Improvement %               |      1497 |      1486 |      1439 |      1443 |      1444 |      1412 |      1314 |      1465 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       102 |
|                  jbird                   |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1567 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      1465 |
|              Improvement %               |        21 |        20 |        20 |        20 |        20 |        20 |        20 |      1465 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       102 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1567 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1465 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1465 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       102 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1567 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1465 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1465 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       102 |
|                  jbird                   |       687 |       687 |       687 |       687 |       687 |       687 |       687 |      1567 |
|                    Δ                     |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      1465 |
|              Improvement %               |     -5185 |     -5185 |     -5185 |     -5185 |     -5185 |     -5185 |     -5185 |      1465 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     14657 |     14657 |     14657 |     14657 |     14657 |     14657 |     14657 |       102 |
|                  jbird                   |      1183 |      1183 |      1183 |      1183 |      1183 |      1183 |      1183 |      1567 |
|                    Δ                     |    -13474 |    -13474 |    -13474 |    -13474 |    -13474 |    -13474 |    -13474 |      1465 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1465 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       254 |       254 |       254 |       254 |       254 |       255 |       255 |       102 |
|                  jbird                   |        10 |        10 |        10 |        10 |        10 |        10 |        11 |      1567 |
|                    Δ                     |      -244 |      -244 |      -244 |      -244 |      -244 |      -245 |      -244 |      1465 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      1465 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       102 |
|                  jbird                   |       687 |       687 |       687 |       687 |       687 |       687 |       687 |      1567 |
|                    Δ                     |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      1465 |
|              Improvement %               |     -5185 |     -5185 |     -5185 |     -5185 |     -5185 |     -5185 |     -5185 |      1465 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       111 |       119 |       120 |       121 |       125 |       141 |       156 |      8039 |
|                  jbird                   |        52 |        57 |        58 |        59 |        61 |        67 |        93 |     16314 |
|                    Δ                     |       -59 |       -62 |       -62 |       -62 |       -64 |       -74 |       -63 |      8275 |
|              Improvement %               |        53 |        52 |        52 |        51 |        51 |        52 |        40 |      8275 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       121 |       122 |       123 |       127 |       137 |       158 |      8039 |
|                  jbird                   |        53 |        58 |        59 |        61 |        63 |        70 |        88 |     16314 |
|                    Δ                     |       -60 |       -63 |       -63 |       -62 |       -64 |       -67 |       -70 |      8275 |
|              Improvement %               |        53 |        52 |        52 |        50 |        50 |        49 |        44 |      8275 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8992 |      8383 |      8311 |      8239 |      7983 |      7115 |      6407 |      8039 |
|                  jbird                   |     19277 |     17647 |     17375 |     16911 |     16311 |     14871 |     10806 |     16314 |
|                    Δ                     |     10285 |      9264 |      9064 |      8672 |      8328 |      7756 |      4399 |      8275 |
|              Improvement %               |       114 |       111 |       109 |       105 |       104 |       109 |        69 |      8275 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      8039 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16314 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8275 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8039 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16314 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8275 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8039 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16314 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8275 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8039 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     16314 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      8275 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      8275 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      8039 |
|                  jbird                   |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     16314 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      8275 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      8275 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3114 |      3115 |      3115 |      3115 |      3115 |      3131 |      3164 |      8039 |
|                  jbird                   |      1417 |      1418 |      1418 |      1418 |      1418 |      1427 |      1444 |     16314 |
|                    Δ                     |     -1697 |     -1697 |     -1697 |     -1697 |     -1697 |     -1704 |     -1720 |      8275 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        54 |        54 |      8275 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8039 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     16314 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      8275 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      8275 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       113 |       124 |       125 |       127 |       130 |       150 |       273 |      7698 |
|                  jbird                   |        53 |        58 |        60 |        61 |        62 |        70 |        96 |     15887 |
|                    Δ                     |       -60 |       -66 |       -65 |       -66 |       -68 |       -80 |      -177 |      8189 |
|              Improvement %               |        53 |        53 |        52 |        52 |        52 |        53 |        65 |      8189 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       115 |       125 |       127 |       129 |       132 |       144 |       271 |      7698 |
|                  jbird                   |        55 |        60 |        61 |        62 |        64 |        71 |        88 |     15887 |
|                    Δ                     |       -60 |       -65 |       -66 |       -67 |       -68 |       -73 |      -183 |      8189 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        51 |        68 |      8189 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8817 |      8095 |      7979 |      7863 |      7695 |      6691 |      3665 |      7698 |
|                  jbird                   |     18809 |     17247 |     16703 |     16495 |     16119 |     14383 |     10467 |     15887 |
|                    Δ                     |      9992 |      9152 |      8724 |      8632 |      8424 |      7692 |      6802 |      8189 |
|              Improvement %               |       113 |       113 |       109 |       110 |       109 |       115 |       186 |      8189 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      7698 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15887 |
|                    Δ                     |         0 |         1 |         0 |         0 |         0 |         0 |         0 |      8189 |
|              Improvement %               |         0 |        -3 |         0 |         0 |         0 |         0 |         0 |      8189 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7698 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15887 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8189 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7698 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15887 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8189 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8189 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7698 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15887 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      8189 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      8189 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      7698 |
|                  jbird                   |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     15887 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      8189 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      8189 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3171 |      3172 |      3172 |      3172 |      3172 |      3191 |      3274 |      7698 |
|                  jbird                   |      1475 |      1476 |      1476 |      1476 |      1476 |      1485 |      1502 |     15887 |
|                    Δ                     |     -1696 |     -1696 |     -1696 |     -1696 |     -1696 |     -1706 |     -1772 |      8189 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        54 |      8189 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7698 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15887 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      8189 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      8189 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       401 |       427 |       436 |       446 |       457 |       473 |       513 |      2265 |
|                  jbird                   |        25 |        27 |        31 |        32 |        35 |        37 |        59 |     29504 |
|                    Δ                     |      -376 |      -400 |      -405 |      -414 |      -422 |      -436 |      -454 |     27239 |
|              Improvement %               |        94 |        94 |        93 |        93 |        92 |        92 |        88 |     27239 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       403 |       429 |       438 |       448 |       458 |       471 |       507 |      2265 |
|                  jbird                   |        27 |        29 |        33 |        34 |        37 |        39 |        59 |     29504 |
|                    Δ                     |      -376 |      -400 |      -405 |      -414 |      -421 |      -432 |      -448 |     27239 |
|              Improvement %               |        93 |        93 |        92 |        92 |        92 |        92 |        88 |     27239 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2494 |      2343 |      2295 |      2243 |      2189 |      2115 |      1950 |      2265 |
|                  jbird                   |     39933 |     36671 |     32175 |     31055 |     28479 |     27279 |     16890 |     29504 |
|                    Δ                     |     37439 |     34328 |     29880 |     28812 |     26290 |     25164 |     14940 |     27239 |
|              Improvement %               |      1501 |      1465 |      1302 |      1285 |      1201 |      1190 |       766 |     27239 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2265 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     29504 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27239 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27239 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2265 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29504 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27239 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27239 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2265 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29504 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27239 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27239 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2265 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     29504 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     27239 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     27239 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      2265 |
|                  jbird                   |       252 |       252 |       252 |       252 |       252 |       252 |       252 |     29504 |
|                    Δ                     |      -184 |      -184 |      -184 |      -184 |      -184 |      -184 |      -184 |     27239 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |     27239 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13322 |     13328 |     13328 |     13328 |     13328 |     13345 |     13483 |      2265 |
|                  jbird                   |       788 |       788 |       788 |       788 |       788 |       788 |       896 |     29504 |
|                    Δ                     |    -12534 |    -12540 |    -12540 |    -12540 |    -12540 |    -12557 |    -12587 |     27239 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        93 |     27239 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      2265 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     29504 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     27239 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     27239 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8951 |      9200 |      9413 |      9544 |      9601 |      9658 |      9692 |       107 |
|                  jbird                   |      1727 |      1763 |      1774 |      1785 |      1797 |      1938 |      2065 |       561 |
|                    Δ                     |     -7224 |     -7437 |     -7639 |     -7759 |     -7804 |     -7720 |     -7627 |       454 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        80 |        79 |       454 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8953 |      9200 |      9404 |      9535 |      9601 |      9658 |      9701 |       107 |
|                  jbird                   |      3461 |      3492 |      3506 |      3531 |      3555 |      4008 |      4429 |       561 |
|                    Δ                     |     -5492 |     -5708 |     -5898 |     -6004 |     -6046 |     -5650 |     -5272 |       454 |
|              Improvement %               |        61 |        62 |        63 |        63 |        63 |        59 |        54 |       454 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       112 |       109 |       106 |       105 |       104 |       104 |       103 |       107 |
|                  jbird                   |       579 |       567 |       564 |       561 |       556 |       516 |       484 |       561 |
|                    Δ                     |       467 |       458 |       458 |       456 |       452 |       412 |       381 |       454 |
|              Improvement %               |       417 |       420 |       432 |       434 |       435 |       396 |       370 |       454 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       107 |
|                  jbird                   |        39 |        41 |        41 |        42 |        42 |        42 |        42 |       561 |
|                    Δ                     |         3 |         3 |         3 |         4 |         4 |         4 |         4 |       454 |
|              Improvement %               |        -8 |        -8 |        -8 |       -11 |       -11 |       -11 |       -11 |       454 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       454 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       454 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       454 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       454 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       107 |
|                  jbird                   |     56372 |     56415 |     56415 |     56415 |     56415 |     56415 |     56421 |       561 |
|                    Δ                     |     56359 |     56402 |     56402 |     56402 |     56402 |     56402 |     56408 |       454 |
|              Improvement %               |   -433531 |   -433862 |   -433862 |   -433862 |   -433862 |   -433862 |   -433908 |       454 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |       107 |
|                  jbird                   |      9395 |      9560 |      9560 |      9560 |      9560 |      9568 |      9609 |       561 |
|                    Δ                     |     -1068 |      -903 |      -903 |      -903 |      -903 |      -895 |      -854 |       454 |
|              Improvement %               |        10 |         9 |         9 |         9 |         9 |         9 |         8 |       454 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       280 |       280 |       280 |       280 |       280 |       280 |       281 |       107 |
|                  jbird                   |       107 |       107 |       107 |       107 |       107 |       107 |       108 |       561 |
|                    Δ                     |      -173 |      -173 |      -173 |      -173 |      -173 |      -173 |      -173 |       454 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |       454 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       107 |
|                  jbird                   |     56372 |     56415 |     56415 |     56415 |     56415 |     56415 |     56421 |       561 |
|                    Δ                     |     56359 |     56402 |     56402 |     56402 |     56402 |     56402 |     56408 |       454 |
|              Improvement %               |   -433531 |   -433862 |   -433862 |   -433862 |   -433862 |   -433862 |   -433908 |       454 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        35 |        39 |        48 |        50 |        52 |        56 |        84 |     20386 |
|                  jbird                   |        20 |        22 |        22 |        23 |        23 |        25 |        71 |     38643 |
|                    Δ                     |       -15 |       -17 |       -26 |       -27 |       -29 |       -31 |       -13 |     18257 |
|              Improvement %               |        43 |        44 |        54 |        54 |        56 |        55 |        15 |     18257 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        40 |        50 |        52 |        54 |        58 |        86 |     20386 |
|                  jbird                   |        22 |        24 |        24 |        25 |        25 |        28 |        65 |     38643 |
|                    Δ                     |       -15 |       -16 |       -26 |       -27 |       -29 |       -30 |       -21 |     18257 |
|              Improvement %               |        41 |        40 |        52 |        52 |        54 |        52 |        24 |     18257 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        28 |        26 |        21 |        20 |        19 |        18 |        12 |     20386 |
|                  jbird                   |        49 |        45 |        45 |        43 |        43 |        40 |        14 |     38643 |
|                    Δ                     |        21 |        19 |        24 |        23 |        24 |        22 |         2 |     18257 |
|              Improvement %               |        75 |        73 |       114 |       115 |       126 |       122 |        17 |     18257 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     20386 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     38643 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     18257 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     18257 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20386 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38643 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18257 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20386 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38643 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18257 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20386 |
|                  jbird                   |       178 |       178 |       178 |       178 |       178 |       178 |       178 |     38643 |
|                    Δ                     |       174 |       174 |       174 |       174 |       174 |       174 |       174 |     18257 |
|              Improvement %               |     -4350 |     -4350 |     -4350 |     -4350 |     -4350 |     -4350 |     -4350 |     18257 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     20386 |
|                  jbird                   |        96 |        96 |        96 |        96 |        96 |        96 |        96 |     38643 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |     18257 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |     18257 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1177 |      1178 |      1178 |      1178 |      1178 |      1183 |      1219 |     20386 |
|                  jbird                   |       548 |       548 |       548 |       548 |       548 |       560 |       582 |     38643 |
|                    Δ                     |      -629 |      -630 |      -630 |      -630 |      -630 |      -623 |      -637 |     18257 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        52 |     18257 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     20386 |
|                  jbird                   |       178 |       178 |       178 |       178 |       178 |       178 |       178 |     38643 |
|                    Δ                     |       174 |       174 |       174 |       174 |       174 |       174 |       174 |     18257 |
|              Improvement %               |     -4350 |     -4350 |     -4350 |     -4350 |     -4350 |     -4350 |     -4350 |     18257 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       296 |       318 |       324 |       327 |       332 |       354 |       370 |      3057 |
|                  jbird                   |        23 |        25 |        26 |        27 |        28 |        29 |        64 |     33833 |
|                    Δ                     |      -273 |      -293 |      -298 |      -300 |      -304 |      -325 |      -306 |     30776 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        83 |     30776 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       298 |       320 |       326 |       329 |       334 |       355 |       373 |      3057 |
|                  jbird                   |        24 |        27 |        28 |        29 |        29 |        32 |        65 |     33833 |
|                    Δ                     |      -274 |      -293 |      -298 |      -300 |      -305 |      -323 |      -308 |     30776 |
|              Improvement %               |        92 |        92 |        91 |        91 |        91 |        91 |        83 |     30776 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3377 |      3147 |      3089 |      3063 |      3011 |      2823 |      2701 |      3057 |
|                  jbird                   |     43796 |     39295 |     38303 |     36991 |     36095 |     34303 |     15707 |     33833 |
|                    Δ                     |     40419 |     36148 |     35214 |     33928 |     33084 |     31480 |     13006 |     30776 |
|              Improvement %               |      1197 |      1149 |      1140 |      1108 |      1099 |      1115 |       482 |     30776 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3057 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     33833 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     30776 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |     30776 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3057 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33833 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30776 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30776 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3057 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33833 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30776 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30776 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3057 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33833 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30776 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30776 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      3057 |
|                  jbird                   |       149 |       149 |       149 |       149 |       149 |       149 |       149 |     33833 |
|                    Δ                     |      -156 |      -156 |      -156 |      -156 |      -156 |      -156 |      -156 |     30776 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |     30776 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      8337 |      8339 |      8339 |      8339 |      8339 |      8360 |      8452 |      3057 |
|                  jbird                   |       691 |       691 |       691 |       691 |       691 |       691 |       755 |     33833 |
|                    Δ                     |     -7646 |     -7648 |     -7648 |     -7648 |     -7648 |     -7669 |     -7697 |     30776 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     30776 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      3057 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33833 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30776 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30776 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       157 |       169 |       170 |       172 |       174 |       190 |       207 |      5758 |
|                  jbird                   |        16 |        18 |        18 |        18 |        19 |        19 |        62 |     47141 |
|                    Δ                     |      -141 |      -151 |      -152 |      -154 |      -155 |      -171 |      -145 |     41383 |
|              Improvement %               |        90 |        89 |        89 |        90 |        89 |        90 |        70 |     41383 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       159 |       171 |       172 |       174 |       176 |       187 |       212 |      5758 |
|                  jbird                   |        18 |        19 |        20 |        20 |        20 |        21 |        55 |     47141 |
|                    Δ                     |      -141 |      -152 |      -152 |      -154 |      -156 |      -166 |      -157 |     41383 |
|              Improvement %               |        89 |        89 |        88 |        89 |        89 |        89 |        74 |     41383 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6361 |      5923 |      5875 |      5823 |      5751 |      5255 |      4824 |      5758 |
|                  jbird                   |     61069 |     56767 |     54943 |     54303 |     53823 |     51519 |     16227 |     47141 |
|                    Δ                     |     54708 |     50844 |     49068 |     48480 |     48072 |     46264 |     11403 |     41383 |
|              Improvement %               |       860 |       858 |       835 |       833 |       836 |       880 |       236 |     41383 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      5758 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     47141 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     41383 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |     41383 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5758 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47141 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41383 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41383 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5758 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47141 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41383 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41383 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5758 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     47141 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     41383 |
|              Improvement %               |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |     41383 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5758 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     47141 |
|                    Δ                     |       -62 |       -62 |       -62 |       -62 |       -62 |       -62 |       -62 |     41383 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     41383 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4324 |      4325 |      4325 |      4325 |      4325 |      4342 |      4372 |      5758 |
|                  jbird                   |       538 |       538 |       538 |       538 |       538 |       538 |       574 |     47141 |
|                    Δ                     |     -3786 |     -3787 |     -3787 |     -3787 |     -3787 |     -3804 |     -3798 |     41383 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |     41383 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5758 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     47141 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     41383 |
|              Improvement %               |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |     41383 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      9125 |      9919 |     10007 |     10087 |     10215 |     10711 |     43292 |     74281 |
|                  jbird                   |      7083 |      7711 |      7795 |      7959 |      8167 |      8799 |     92750 |     90147 |
|                    Δ                     |     -2042 |     -2208 |     -2212 |     -2128 |     -2048 |     -1912 |     49458 |     15866 |
|              Improvement %               |        22 |        22 |        22 |        21 |        20 |        18 |      -114 |     15866 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10749 |     11671 |     11799 |     11879 |     12007 |     12839 |     45041 |     74281 |
|                  jbird                   |      8583 |      9335 |      9423 |      9591 |      9879 |     10879 |     63666 |     90147 |
|                    Δ                     |     -2166 |     -2336 |     -2376 |     -2288 |     -2128 |     -1960 |     18625 |     15866 |
|              Improvement %               |        20 |        20 |        20 |        19 |        18 |        15 |       -41 |     15866 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       110 |       101 |       100 |        99 |        98 |        93 |        23 |     74281 |
|                  jbird                   |       141 |       130 |       128 |       126 |       122 |       114 |        11 |     90147 |
|                    Δ                     |        31 |        29 |        28 |        27 |        24 |        21 |       -12 |     15866 |
|              Improvement %               |        28 |        29 |        28 |        27 |        24 |        23 |       -52 |     15866 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     74281 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     90147 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15866 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15866 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74281 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90147 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15866 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15866 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74281 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90147 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15866 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15866 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     74281 |
|                  jbird                   |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     90147 |
|                    Δ                     |        77 |        77 |        77 |        77 |        77 |        77 |        77 |     15866 |
|              Improvement %               |     -1925 |     -1925 |     -1925 |     -1925 |     -1925 |     -1925 |     -1925 |     15866 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     74281 |
|                  jbird                   |        72 |        72 |        72 |        72 |        72 |        72 |        72 |     90147 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     15866 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     15866 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       253 |       253 |       253 |       253 |       253 |       253 |       280 |     74281 |
|                  jbird                   |       193 |       193 |       193 |       193 |       193 |       194 |       252 |     90147 |
|                    Δ                     |       -60 |       -60 |       -60 |       -60 |       -60 |       -59 |       -28 |     15866 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        23 |        10 |     15866 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     74281 |
|                  jbird                   |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     90147 |
|                    Δ                     |        77 |        77 |        77 |        77 |        77 |        77 |        77 |     15866 |
|              Improvement %               |     -1925 |     -1925 |     -1925 |     -1925 |     -1925 |     -1925 |     -1925 |     15866 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1508 |      1599 |      1613 |      1631 |      1659 |      1698 |      1718 |       618 |
|                  jbird                   |       321 |       330 |       336 |       344 |       350 |       375 |       474 |      2925 |
|                    Δ                     |     -1187 |     -1269 |     -1277 |     -1287 |     -1309 |     -1323 |     -1244 |      2307 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        78 |        72 |      2307 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1510 |      1599 |      1615 |      1632 |      1659 |      1694 |      1720 |       618 |
|                  jbird                   |       721 |       746 |       755 |       765 |       776 |       812 |      1037 |      2925 |
|                    Δ                     |      -789 |      -853 |      -860 |      -867 |      -883 |      -882 |      -683 |      2307 |
|              Improvement %               |        52 |        53 |        53 |        53 |        53 |        52 |        40 |      2307 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       663 |       625 |       620 |       613 |       603 |       589 |       582 |       618 |
|                  jbird                   |      3113 |      3033 |      2973 |      2911 |      2861 |      2667 |      2108 |      2925 |
|                    Δ                     |      2450 |      2408 |      2353 |      2298 |      2258 |      2078 |      1526 |      2307 |
|              Improvement %               |       370 |       385 |       380 |       375 |       374 |       353 |       262 |      2307 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       618 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2925 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |      2307 |
|              Improvement %               |        -6 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      2307 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       618 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2925 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       618 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2925 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       618 |
|                  jbird                   |      2705 |      2743 |      2743 |      2743 |      2743 |      2747 |      2770 |      2925 |
|                    Δ                     |      2695 |      2733 |      2733 |      2733 |      2733 |      2737 |      2760 |      2307 |
|              Improvement %               |    -26950 |    -27330 |    -27330 |    -27330 |    -27330 |    -27370 |    -27600 |      2307 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       618 |
|                  jbird                   |      1710 |      1719 |      1719 |      1719 |      1719 |      1720 |      1732 |      2925 |
|                    Δ                     |      -102 |       -93 |       -93 |       -93 |       -93 |       -92 |       -80 |      2307 |
|              Improvement %               |         6 |         5 |         5 |         5 |         5 |         5 |         4 |      2307 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       618 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2925 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -27 |       -27 |      2307 |
|              Improvement %               |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      2307 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       618 |
|                  jbird                   |      2705 |      2743 |      2743 |      2743 |      2743 |      2747 |      2770 |      2925 |
|                    Δ                     |      2695 |      2733 |      2733 |      2733 |      2733 |      2737 |      2760 |      2307 |
|              Improvement %               |    -26950 |    -27330 |    -27330 |    -27330 |    -27330 |    -27370 |    -27600 |      2307 |

<p>
</details>

