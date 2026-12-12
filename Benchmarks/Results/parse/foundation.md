
## Comparing results between 'foundation' and 'jbird'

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
|                foundation                |      2397 |      2464 |      2501 |      2542 |      2576 |      2687 |      2763 |       398 |
|                  jbird                   |       922 |       965 |       987 |      1009 |      1034 |      1286 |      7604 |       987 |
|                    Δ                     |     -1475 |     -1499 |     -1514 |     -1533 |     -1542 |     -1401 |      4841 |       589 |
|              Improvement %               |        62 |        61 |        61 |        60 |        60 |        52 |      -175 |       589 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2399 |      2466 |      2503 |      2542 |      2574 |      2689 |      2773 |       398 |
|                  jbird                   |       923 |       967 |       989 |      1010 |      1034 |      1281 |      1428 |       987 |
|                    Δ                     |     -1476 |     -1499 |     -1514 |     -1532 |     -1540 |     -1408 |     -1345 |       589 |
|              Improvement %               |        62 |        61 |        60 |        60 |        60 |        52 |        49 |       589 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       417 |       406 |       400 |       394 |       388 |       372 |       362 |       398 |
|                  jbird                   |      1085 |      1037 |      1013 |       991 |       968 |       778 |       132 |       987 |
|                    Δ                     |       668 |       631 |       613 |       597 |       580 |       406 |      -230 |       589 |
|              Improvement %               |       160 |       155 |       153 |       152 |       149 |       109 |       -64 |       589 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       201 |       375 |       546 |       657 |       717 |       717 |       398 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       987 |
|                    Δ                     |         1 |      -168 |      -342 |      -513 |      -624 |      -684 |      -684 |       589 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |       589 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       398 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       987 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       589 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       589 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       398 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       987 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       589 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       589 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       398 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       987 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       589 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       589 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       398 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       987 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       589 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       589 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       398 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       987 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       589 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       589 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       398 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       987 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       589 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       589 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2421 |      2519 |      2558 |      2605 |      2646 |      2777 |      2870 |       389 |
|                  jbird                   |       977 |      1038 |      1064 |      1086 |      1103 |      1162 |      1201 |       931 |
|                    Δ                     |     -1444 |     -1481 |     -1494 |     -1519 |     -1543 |     -1615 |     -1669 |       542 |
|              Improvement %               |        60 |        59 |        58 |        58 |        58 |        58 |        58 |       542 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2422 |      2519 |      2558 |      2603 |      2644 |      2779 |      2876 |       389 |
|                  jbird                   |       979 |      1040 |      1065 |      1089 |      1105 |      1163 |      1203 |       931 |
|                    Δ                     |     -1443 |     -1479 |     -1493 |     -1514 |     -1539 |     -1616 |     -1673 |       542 |
|              Improvement %               |        60 |        59 |        58 |        58 |        58 |        58 |        58 |       542 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       413 |       397 |       391 |       384 |       378 |       360 |       348 |       389 |
|                  jbird                   |      1023 |       964 |       940 |       921 |       907 |       861 |       832 |       931 |
|                    Δ                     |       610 |       567 |       549 |       537 |       529 |       501 |       484 |       542 |
|              Improvement %               |       148 |       143 |       140 |       140 |       140 |       139 |       139 |       542 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       198 |       365 |       541 |       642 |       702 |       702 |       389 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       931 |
|                    Δ                     |         1 |      -165 |      -332 |      -508 |      -609 |      -669 |      -669 |       542 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       542 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       389 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       931 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       542 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       542 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       389 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       931 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       542 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       542 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       389 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       931 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       542 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       542 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       389 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       931 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       542 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       542 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        67 |       389 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       931 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -39 |       542 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        58 |       542 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       389 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       931 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       542 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       542 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       596 |       618 |       630 |       644 |       658 |       698 |       735 |      1570 |
|                  jbird                   |       228 |       241 |       247 |       253 |       262 |       283 |       495 |      3939 |
|                    Δ                     |      -368 |      -377 |      -383 |      -391 |      -396 |      -415 |      -240 |      2369 |
|              Improvement %               |        62 |        61 |        61 |        61 |        60 |        59 |        33 |      2369 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       598 |       621 |       632 |       645 |       659 |       696 |       737 |      1570 |
|                  jbird                   |       230 |       242 |       249 |       255 |       264 |       284 |       497 |      3939 |
|                    Δ                     |      -368 |      -379 |      -383 |      -390 |      -395 |      -412 |      -240 |      2369 |
|              Improvement %               |        62 |        61 |        61 |        60 |        60 |        59 |        33 |      2369 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1677 |      1617 |      1587 |      1554 |      1519 |      1434 |      1361 |      1570 |
|                  jbird                   |      4386 |      4159 |      4053 |      3949 |      3815 |      3537 |      2022 |      3939 |
|                    Δ                     |      2709 |      2542 |      2466 |      2395 |      2296 |      2103 |       661 |      2369 |
|              Improvement %               |       162 |       157 |       155 |       154 |       151 |       147 |        49 |      2369 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       202 |       374 |       543 |       650 |       711 |       719 |      1570 |
|                  jbird                   |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      3939 |
|                    Δ                     |         0 |      -171 |      -342 |      -511 |      -618 |      -679 |      -687 |      2369 |
|              Improvement %               |         0 |        85 |        91 |        94 |        95 |        95 |        96 |      2369 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1570 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3939 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2369 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1570 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3939 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2369 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1570 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3939 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2369 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2369 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1570 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3939 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2369 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2369 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16169 |     16220 |     16237 |     16261 |     16368 |     16646 |     16727 |      1570 |
|                  jbird                   |      6437 |      6443 |      6443 |      6447 |      6455 |      6500 |      6644 |      3939 |
|                    Δ                     |     -9732 |     -9777 |     -9794 |     -9814 |     -9913 |    -10146 |    -10083 |      2369 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        60 |      2369 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1570 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3939 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2369 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2369 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       601 |       629 |       642 |       654 |       669 |       700 |       741 |      1544 |
|                  jbird                   |       248 |       264 |       270 |       276 |       281 |       305 |       434 |      3644 |
|                    Δ                     |      -353 |      -365 |      -372 |      -378 |      -388 |      -395 |      -307 |      2100 |
|              Improvement %               |        59 |        58 |        58 |        58 |        58 |        56 |        41 |      2100 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       602 |       631 |       644 |       656 |       668 |       702 |       735 |      1544 |
|                  jbird                   |       250 |       265 |       272 |       278 |       283 |       302 |       436 |      3644 |
|                    Δ                     |      -352 |      -366 |      -372 |      -378 |      -385 |      -400 |      -299 |      2100 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        57 |        41 |      2100 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1664 |      1590 |      1559 |      1528 |      1495 |      1429 |      1349 |      1544 |
|                  jbird                   |      4030 |      3795 |      3705 |      3629 |      3557 |      3277 |      2304 |      3644 |
|                    Δ                     |      2366 |      2205 |      2146 |      2101 |      2062 |      1848 |       955 |      2100 |
|              Improvement %               |       142 |       139 |       138 |       138 |       138 |       129 |        71 |      2100 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       195 |       367 |       539 |       642 |       701 |       710 |      1544 |
|                  jbird                   |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      3644 |
|                    Δ                     |         0 |      -164 |      -335 |      -507 |      -610 |      -669 |      -678 |      2100 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        95 |      2100 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1544 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3644 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2100 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2100 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1544 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3644 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2100 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2100 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1544 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3644 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2100 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2100 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1544 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3644 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2100 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2100 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16436 |     16474 |     16490 |     16515 |     16622 |     16908 |     16963 |      1544 |
|                  jbird                   |      6751 |      6754 |      6758 |      6758 |      6771 |      6816 |      6949 |      3644 |
|                    Δ                     |     -9685 |     -9720 |     -9732 |     -9757 |     -9851 |    -10092 |    -10014 |      2100 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      2100 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1544 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3644 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2100 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2100 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1192 |      1239 |      1261 |      1284 |      1309 |      1380 |      1441 |       788 |
|                  jbird                   |       450 |       475 |       486 |       498 |       508 |       534 |       625 |      2038 |
|                    Δ                     |      -742 |      -764 |      -775 |      -786 |      -801 |      -846 |      -816 |      1250 |
|              Improvement %               |        62 |        62 |        61 |        61 |        61 |        61 |        57 |      1250 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1194 |      1241 |      1263 |      1283 |      1310 |      1388 |      1441 |       788 |
|                  jbird                   |       451 |       477 |       488 |       499 |       509 |       532 |       627 |      2038 |
|                    Δ                     |      -743 |      -764 |      -775 |      -784 |      -801 |      -856 |      -814 |      1250 |
|              Improvement %               |        62 |        62 |        61 |        61 |        61 |        62 |        56 |      1250 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       839 |       807 |       794 |       779 |       765 |       725 |       694 |       788 |
|                  jbird                   |      2225 |      2107 |      2059 |      2010 |      1969 |      1873 |      1600 |      2038 |
|                    Δ                     |      1386 |      1300 |      1265 |      1231 |      1204 |      1148 |       906 |      1250 |
|              Improvement %               |       165 |       161 |       159 |       158 |       157 |       158 |       131 |      1250 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       196 |       370 |       542 |       645 |       714 |       714 |       788 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2038 |
|                    Δ                     |         1 |      -164 |      -338 |      -510 |      -613 |      -682 |      -682 |      1250 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        96 |        96 |      1250 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       788 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1250 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1250 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       788 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1250 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1250 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       788 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2038 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1250 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1250 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       788 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2038 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1250 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1250 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        33 |        33 |        33 |       788 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2038 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       -20 |      1250 |
|              Improvement %               |        59 |        59 |        59 |        59 |        61 |        61 |        61 |      1250 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       788 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2038 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1250 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1250 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1213 |      1262 |      1287 |      1313 |      1336 |      1394 |      1448 |       773 |
|                  jbird                   |       497 |       519 |       532 |       542 |       554 |       579 |       683 |      1866 |
|                    Δ                     |      -716 |      -743 |      -755 |      -771 |      -782 |      -815 |      -765 |      1093 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        58 |        53 |      1093 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1214 |      1264 |      1288 |      1314 |      1338 |      1396 |      1455 |       773 |
|                  jbird                   |       498 |       521 |       535 |       544 |       554 |       580 |       685 |      1866 |
|                    Δ                     |      -716 |      -743 |      -753 |      -770 |      -784 |      -816 |      -770 |      1093 |
|              Improvement %               |        59 |        59 |        58 |        59 |        59 |        58 |        53 |      1093 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       825 |       793 |       777 |       762 |       748 |       718 |       691 |       773 |
|                  jbird                   |      2013 |      1926 |      1878 |      1845 |      1806 |      1729 |      1464 |      1866 |
|                    Δ                     |      1188 |      1133 |      1101 |      1083 |      1058 |      1011 |       773 |      1093 |
|              Improvement %               |       144 |       143 |       142 |       142 |       141 |       141 |       112 |      1093 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       196 |       362 |       533 |       632 |       700 |       700 |       773 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1866 |
|                    Δ                     |         1 |      -164 |      -330 |      -501 |      -600 |      -668 |      -668 |      1093 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |      1093 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       773 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1866 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1093 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1093 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       773 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1866 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1093 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1093 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       773 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1866 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1093 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1093 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       773 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1866 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1093 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1093 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       773 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1866 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -19 |       -20 |       -20 |      1093 |
|              Improvement %               |        61 |        61 |        61 |        61 |        58 |        59 |        59 |      1093 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       773 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1866 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1093 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1093 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12158 |     12345 |     12427 |     12493 |     12607 |     12933 |     12933 |        81 |
|                  jbird                   |      4583 |      4780 |      4850 |      4932 |      4985 |      5095 |      5175 |       206 |
|                    Δ                     |     -7575 |     -7565 |     -7577 |     -7561 |     -7622 |     -7838 |     -7758 |       125 |
|              Improvement %               |        62 |        61 |        61 |        61 |        60 |        61 |        60 |       125 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12157 |     12345 |     12419 |     12493 |     12607 |     12930 |     12930 |        81 |
|                  jbird                   |      4580 |      4788 |      4850 |      4932 |      4989 |      5087 |      5181 |       206 |
|                    Δ                     |     -7577 |     -7557 |     -7569 |     -7561 |     -7618 |     -7843 |     -7749 |       125 |
|              Improvement %               |        62 |        61 |        61 |        61 |        60 |        61 |        60 |       125 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        82 |        81 |        81 |        80 |        79 |        77 |        77 |        81 |
|                  jbird                   |       218 |       209 |       206 |       203 |       201 |       196 |       193 |       206 |
|                    Δ                     |       136 |       128 |       125 |       123 |       122 |       119 |       116 |       125 |
|              Improvement %               |       166 |       158 |       154 |       154 |       154 |       155 |       151 |       125 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |       216 |       387 |       567 |       664 |       734 |       734 |        81 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       206 |
|                    Δ                     |        -3 |      -171 |      -342 |      -522 |      -619 |      -689 |      -689 |       125 |
|              Improvement %               |         6 |        79 |        88 |        92 |        93 |        94 |        94 |       125 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        81 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       125 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       125 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        81 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       125 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       125 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        81 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       206 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       125 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       125 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        81 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       206 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       125 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       125 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       323 |       323 |       323 |       323 |       324 |       326 |       326 |        81 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       206 |
|                    Δ                     |      -195 |      -195 |      -195 |      -195 |      -196 |      -197 |      -196 |       125 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       125 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        81 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       206 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       125 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       125 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12498 |     12607 |     12689 |     12763 |     12861 |     13131 |     13131 |        79 |
|                  jbird                   |      4870 |      5128 |      5202 |      5284 |      5349 |      5538 |      5598 |       192 |
|                    Δ                     |     -7628 |     -7479 |     -7487 |     -7479 |     -7512 |     -7593 |     -7533 |       113 |
|              Improvement %               |        61 |        59 |        59 |        59 |        58 |        58 |        57 |       113 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12497 |     12599 |     12689 |     12763 |     12861 |     13129 |     13129 |        79 |
|                  jbird                   |      4872 |      5128 |      5206 |      5284 |      5349 |      5530 |      5593 |       192 |
|                    Δ                     |     -7625 |     -7471 |     -7483 |     -7479 |     -7512 |     -7599 |     -7536 |       113 |
|              Improvement %               |        61 |        59 |        59 |        59 |        58 |        58 |        57 |       113 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        79 |        79 |        78 |        78 |        76 |        76 |        79 |
|                  jbird                   |       205 |       195 |       192 |       189 |       187 |       181 |       179 |       192 |
|                    Δ                     |       125 |       116 |       113 |       111 |       109 |       105 |       103 |       113 |
|              Improvement %               |       156 |       147 |       143 |       142 |       140 |       138 |       136 |       113 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        48 |       211 |       384 |       556 |       662 |       722 |       722 |        79 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       192 |
|                    Δ                     |        -4 |      -166 |      -339 |      -511 |      -617 |      -677 |      -677 |       113 |
|              Improvement %               |         8 |        79 |        88 |        92 |        93 |        94 |        94 |       113 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       113 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       113 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       113 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       113 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        79 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       192 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       113 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       113 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        79 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       192 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       113 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       113 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       328 |       328 |       329 |       332 |       332 |        79 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       192 |
|                    Δ                     |      -193 |      -193 |      -193 |      -193 |      -194 |      -196 |      -196 |       113 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       113 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        79 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       192 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       113 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       113 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       149 |       157 |       161 |       165 |       171 |       190 |       283 |      6036 |
|                  jbird                   |        58 |        61 |        63 |        64 |        66 |        81 |       119 |     15072 |
|                    Δ                     |       -91 |       -96 |       -98 |      -101 |      -105 |      -109 |      -164 |      9036 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        57 |        58 |      9036 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       151 |       158 |       163 |       167 |       173 |       187 |       285 |      6036 |
|                  jbird                   |        60 |        62 |        64 |        66 |        68 |        80 |       121 |     15072 |
|                    Δ                     |       -91 |       -96 |       -99 |      -101 |      -105 |      -107 |      -164 |      9036 |
|              Improvement %               |        60 |        61 |        61 |        60 |        61 |        57 |        58 |      9036 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6708 |      6379 |      6219 |      6051 |      5863 |      5263 |      3528 |      6036 |
|                  jbird                   |     17241 |     16511 |     15983 |     15615 |     15159 |     12383 |      8400 |     15072 |
|                    Δ                     |     10533 |     10132 |      9764 |      9564 |      9296 |      7120 |      4872 |      9036 |
|              Improvement %               |       157 |       159 |       157 |       158 |       159 |       135 |       138 |      9036 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       204 |       376 |       558 |       664 |       726 |       734 |      6036 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15072 |
|                    Δ                     |         0 |      -173 |      -345 |      -527 |      -633 |      -695 |      -703 |      9036 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      9036 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6036 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15072 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9036 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9036 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6036 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15072 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      9036 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9036 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6036 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15072 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      9036 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      9036 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6036 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15072 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      9036 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      9036 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4076 |      4104 |      4114 |      4125 |      4139 |      4276 |      4323 |      6036 |
|                  jbird                   |      1628 |      1629 |      1632 |      1633 |      1633 |      1651 |      1688 |     15072 |
|                    Δ                     |     -2448 |     -2475 |     -2482 |     -2492 |     -2506 |     -2625 |     -2635 |      9036 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        61 |      9036 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6036 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15072 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      9036 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      9036 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       153 |       160 |       164 |       168 |       174 |       195 |       315 |      5921 |
|                  jbird                   |        63 |        66 |        69 |        70 |        73 |        87 |       109 |     13734 |
|                    Δ                     |       -90 |       -94 |       -95 |       -98 |      -101 |      -108 |      -206 |      7813 |
|              Improvement %               |        59 |        59 |        58 |        58 |        58 |        55 |        65 |      7813 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       162 |       165 |       170 |       176 |       192 |       317 |      5921 |
|                  jbird                   |        65 |        68 |        71 |        72 |        75 |        87 |       105 |     13734 |
|                    Δ                     |       -89 |       -94 |       -94 |       -98 |      -101 |      -105 |      -212 |      7813 |
|              Improvement %               |        58 |        58 |        57 |        58 |        57 |        55 |        67 |      7813 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6541 |      6263 |      6115 |      5939 |      5739 |      5131 |      3175 |      5921 |
|                  jbird                   |     15894 |     15079 |     14575 |     14215 |     13639 |     11567 |      9174 |     13734 |
|                    Δ                     |      9353 |      8816 |      8460 |      8276 |      7900 |      6436 |      5999 |      7813 |
|              Improvement %               |       143 |       141 |       138 |       139 |       138 |       125 |       189 |      7813 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       203 |       369 |       548 |       646 |       707 |       715 |      5921 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13734 |
|                    Δ                     |         0 |      -172 |      -338 |      -517 |      -615 |      -676 |      -684 |      7813 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      7813 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5921 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13734 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      7813 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7813 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5921 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13734 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      7813 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7813 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5921 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13734 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      7813 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      7813 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5921 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13734 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      7813 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      7813 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4139 |      4166 |      4178 |      4188 |      4207 |      4342 |      4392 |      5921 |
|                  jbird                   |      1707 |      1708 |      1711 |      1712 |      1712 |      1730 |      1782 |     13734 |
|                    Δ                     |     -2432 |     -2458 |     -2467 |     -2476 |     -2495 |     -2612 |     -2610 |      7813 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      7813 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5921 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13734 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      7813 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      7813 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       243 |       263 |       271 |       285 |       299 |       321 |       389 |      3594 |
|                  jbird                   |        58 |        64 |        68 |        70 |        73 |        85 |       130 |     14010 |
|                    Δ                     |      -185 |      -199 |      -203 |      -215 |      -226 |      -236 |      -259 |     10416 |
|              Improvement %               |        76 |        76 |        75 |        75 |        76 |        74 |        67 |     10416 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       245 |       265 |       273 |       286 |       300 |       322 |       393 |      3594 |
|                  jbird                   |        61 |        66 |        69 |        72 |        75 |        86 |       132 |     14010 |
|                    Δ                     |      -184 |      -199 |      -204 |      -214 |      -225 |      -236 |      -261 |     10416 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        73 |        66 |     10416 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4109 |      3803 |      3689 |      3509 |      3349 |      3117 |      2572 |      3594 |
|                  jbird                   |     17131 |     15535 |     14831 |     14199 |     13703 |     11735 |      7717 |     14010 |
|                    Δ                     |     13022 |     11732 |     11142 |     10690 |     10354 |      8618 |      5145 |     10416 |
|              Improvement %               |       317 |       308 |       302 |       305 |       309 |       276 |       200 |     10416 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       103 |       178 |       253 |       295 |       321 |       325 |      3594 |
|                  jbird                   |        30 |        32 |        32 |        32 |        32 |        32 |        32 |     14010 |
|                    Δ                     |         0 |       -71 |      -146 |      -221 |      -263 |      -289 |      -293 |     10416 |
|              Improvement %               |         0 |        69 |        82 |        87 |        89 |        90 |        90 |     10416 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3594 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14010 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     10416 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10416 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3594 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14010 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |     10416 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10416 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3594 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14010 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |     10416 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |     10416 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3594 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14010 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |     10416 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |     10416 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8550 |      8577 |      8577 |      8577 |      8593 |      8741 |      8771 |      3594 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1955 |      1971 |      2205 |     14010 |
|                    Δ                     |     -6595 |     -6622 |     -6622 |     -6622 |     -6638 |     -6770 |     -6566 |     10416 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        75 |     10416 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3594 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14010 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     10416 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |     10416 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10381 |     10600 |     10682 |     10953 |     11141 |     13548 |     13548 |        93 |
|                  jbird                   |      3329 |      3535 |      3600 |      3680 |      3758 |      3865 |      3885 |       277 |
|                    Δ                     |     -7052 |     -7065 |     -7082 |     -7273 |     -7383 |     -9683 |     -9663 |       184 |
|              Improvement %               |        68 |        67 |        66 |        66 |        66 |        71 |        71 |       184 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10379 |     10592 |     10682 |     10945 |     11133 |     13547 |     13547 |        93 |
|                  jbird                   |      3331 |      3535 |      3602 |      3682 |      3760 |      3871 |      3887 |       277 |
|                    Δ                     |     -7048 |     -7057 |     -7080 |     -7263 |     -7373 |     -9676 |     -9660 |       184 |
|              Improvement %               |        68 |        67 |        66 |        66 |        66 |        71 |        71 |       184 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        96 |        94 |        94 |        91 |        90 |        74 |        74 |        93 |
|                  jbird                   |       300 |       283 |       278 |       272 |       266 |       259 |       257 |       277 |
|                    Δ                     |       204 |       189 |       184 |       181 |       176 |       185 |       183 |       184 |
|              Improvement %               |       212 |       201 |       196 |       199 |       196 |       250 |       247 |       184 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       242 |       434 |       639 |       750 |       829 |       829 |        93 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       277 |
|                    Δ                     |        -3 |      -204 |      -396 |      -601 |      -712 |      -791 |      -791 |       184 |
|              Improvement %               |         8 |        84 |        91 |        94 |        95 |        95 |        95 |       184 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        93 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       277 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        93 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       277 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        93 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       277 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       184 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       184 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        93 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       277 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       184 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       184 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       317 |       317 |       317 |       317 |       317 |       321 |       321 |        93 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       277 |
|                    Δ                     |      -201 |      -201 |      -201 |      -200 |      -200 |      -204 |      -204 |       184 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        64 |        64 |       184 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        93 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       277 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       184 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       184 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        72 |        72 |        73 |        73 |        74 |        88 |       109 |     13029 |
|                  jbird                   |        20 |        21 |        21 |        22 |        22 |        29 |        74 |     40162 |
|                    Δ                     |       -52 |       -51 |       -52 |       -51 |       -52 |       -59 |       -35 |     27133 |
|              Improvement %               |        72 |        71 |        71 |        70 |        70 |        67 |        32 |     27133 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        74 |        75 |        75 |        76 |        88 |       111 |     13029 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        32 |        76 |     40162 |
|                    Δ                     |       -51 |       -52 |       -52 |       -51 |       -52 |       -56 |       -35 |     27133 |
|              Improvement %               |        70 |        70 |        69 |        68 |        68 |        64 |        32 |     27133 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        13 |        11 |         9 |     13029 |
|                  jbird                   |        50 |        49 |        47 |        46 |        45 |        35 |        13 |     40162 |
|                    Δ                     |        36 |        35 |        33 |        32 |        32 |        24 |         4 |     27133 |
|              Improvement %               |       257 |       250 |       236 |       229 |       246 |       218 |        44 |     27133 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        54 |        78 |       102 |       117 |       125 |       126 |     13029 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40162 |
|                    Δ                     |         0 |       -23 |       -47 |       -71 |       -86 |       -94 |       -95 |     27133 |
|              Improvement %               |         0 |        43 |        60 |        70 |        74 |        75 |        75 |     27133 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     13029 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40162 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     27133 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27133 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     13029 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40162 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     27133 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27133 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     13029 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40162 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     27133 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     27133 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     13029 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40162 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     27133 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     27133 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1139 |      1140 |      1141 |      1148 |      1148 |      1163 |      1308 |     13029 |
|                  jbird                   |       556 |       557 |       557 |       558 |       558 |       567 |       603 |     40162 |
|                    Δ                     |      -583 |      -583 |      -584 |      -590 |      -590 |      -596 |      -705 |     27133 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        54 |     27133 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     13029 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40162 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     27133 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     27133 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       216 |       228 |       234 |       243 |       254 |       270 |       296 |      4162 |
|                  jbird                   |        52 |        55 |        56 |        58 |        60 |        70 |       113 |     16597 |
|                    Δ                     |      -164 |      -173 |      -178 |      -185 |      -194 |      -200 |      -183 |     12435 |
|              Improvement %               |        76 |        76 |        76 |        76 |        76 |        74 |        62 |     12435 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       230 |       236 |       245 |       255 |       269 |       291 |      4162 |
|                  jbird                   |        53 |        57 |        58 |        59 |        61 |        71 |       116 |     16597 |
|                    Δ                     |      -165 |      -173 |      -178 |      -186 |      -194 |      -198 |      -175 |     12435 |
|              Improvement %               |        76 |        75 |        75 |        76 |        76 |        74 |        60 |     12435 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4633 |      4387 |      4271 |      4119 |      3931 |      3705 |      3375 |      4162 |
|                  jbird                   |     19386 |     18063 |     17743 |     17311 |     16815 |     14247 |      8856 |     16597 |
|                    Δ                     |     14753 |     13676 |     13472 |     13192 |     12884 |     10542 |      5481 |     12435 |
|              Improvement %               |       318 |       312 |       315 |       320 |       328 |       285 |       162 |     12435 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       121 |       210 |       302 |       357 |       389 |       394 |      4162 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16597 |
|                    Δ                     |         0 |       -90 |      -179 |      -271 |      -326 |      -358 |      -363 |     12435 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     12435 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4162 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16597 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     12435 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12435 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4162 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16597 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     12435 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12435 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4162 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16597 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     12435 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     12435 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4162 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16597 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     12435 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     12435 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7022 |      7037 |      7037 |      7045 |      7057 |      7197 |      7272 |      4162 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1755 |     16597 |
|                    Δ                     |     -5460 |     -5474 |     -5474 |     -5482 |     -5494 |     -5619 |     -5517 |     12435 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        76 |     12435 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4162 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16597 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12435 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     12435 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       325 |       341 |       349 |       359 |       371 |       396 |       538 |      2815 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        93 |     26604 |
|                    Δ                     |      -293 |      -308 |      -315 |      -324 |      -335 |      -350 |      -445 |     23789 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        83 |     23789 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       326 |       343 |       351 |       360 |       371 |       397 |       539 |      2815 |
|                  jbird                   |        34 |        35 |        36 |        36 |        38 |        48 |        96 |     26604 |
|                    Δ                     |      -292 |      -308 |      -315 |      -324 |      -333 |      -349 |      -443 |     23789 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        82 |     23789 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3078 |      2935 |      2867 |      2789 |      2699 |      2531 |      1859 |      2815 |
|                  jbird                   |     31291 |     30159 |     29455 |     28959 |     27919 |     21615 |     10748 |     26604 |
|                    Δ                     |     28213 |     27224 |     26588 |     26170 |     25220 |     19084 |      8889 |     23789 |
|              Improvement %               |       917 |       928 |       927 |       938 |       934 |       754 |       478 |     23789 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       118 |       208 |       298 |       349 |       381 |       386 |      2815 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26604 |
|                    Δ                     |         0 |       -87 |      -177 |      -267 |      -318 |      -350 |      -355 |     23789 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     23789 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2815 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26604 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     23789 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23789 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2815 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26604 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     23789 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23789 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2815 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26604 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     23789 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23789 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2815 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26604 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     23789 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     23789 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8687 |      8700 |      8708 |      8716 |      8741 |      8905 |      9133 |      2815 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       953 |      1018 |     26604 |
|                    Δ                     |     -7740 |     -7753 |     -7760 |     -7768 |     -7793 |     -7952 |     -8115 |     23789 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     23789 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2815 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26604 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     23789 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     23789 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67417 |     70335 |     71423 |     73215 |     76543 |     94911 |    133333 |     13138 |
|                  jbird                   |      7458 |      7711 |      7959 |      8215 |      8423 |     10215 |     42167 |     87837 |
|                    Δ                     |    -59959 |    -62624 |    -63464 |    -65000 |    -68120 |    -84696 |    -91166 |     74699 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        68 |     74699 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     69125 |     71999 |     73151 |     74879 |     78399 |     93183 |    135042 |     13138 |
|                  jbird                   |      9001 |      9335 |      9631 |      9919 |     10167 |     12543 |     43750 |     87837 |
|                    Δ                     |    -60124 |    -62664 |    -63520 |    -64960 |    -68232 |    -80640 |    -91292 |     74699 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        68 |     74699 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        14 |        13 |        11 |         8 |     13138 |
|                  jbird                   |       134 |       130 |       126 |       122 |       119 |        98 |        24 |     87837 |
|                    Δ                     |       119 |       116 |       112 |       108 |       106 |        87 |        16 |     74699 |
|              Improvement %               |       793 |       829 |       800 |       771 |       815 |       791 |       200 |     74699 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       237 |       449 |       667 |       786 |       862 |       874 |     13138 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     87837 |
|                    Δ                     |         0 |      -206 |      -418 |      -636 |      -755 |      -831 |      -843 |     74699 |
|              Improvement %               |         0 |        87 |        93 |        95 |        96 |        96 |        96 |     74699 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     13138 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87837 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     74699 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74699 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     13138 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87837 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     74699 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74699 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     13138 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87837 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     74699 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     74699 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     13138 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     87837 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     74699 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     74699 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1855 |      1872 |      1880 |      1888 |      1895 |      2040 |      2092 |     13138 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       238 |     87837 |
|                    Δ                     |     -1650 |     -1667 |     -1675 |     -1683 |     -1690 |     -1830 |     -1854 |     74699 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |     74699 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     13138 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87837 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     74699 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     74699 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1758 |      1819 |      1850 |      1877 |      1907 |      1982 |      2104 |       539 |
|                  jbird                   |       629 |       651 |       667 |       678 |       694 |       732 |       834 |      1490 |
|                    Δ                     |     -1129 |     -1168 |     -1183 |     -1199 |     -1213 |     -1250 |     -1270 |       951 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        63 |        60 |       951 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1759 |      1821 |      1850 |      1877 |      1903 |      1983 |      2110 |       539 |
|                  jbird                   |       631 |       653 |       668 |       680 |       694 |       737 |       832 |      1490 |
|                    Δ                     |     -1128 |     -1168 |     -1182 |     -1197 |     -1209 |     -1246 |     -1278 |       951 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        63 |        61 |       951 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       569 |       550 |       541 |       533 |       525 |       505 |       475 |       539 |
|                  jbird                   |      1590 |      1536 |      1501 |      1474 |      1441 |      1366 |      1199 |      1490 |
|                    Δ                     |      1021 |       986 |       960 |       941 |       916 |       861 |       724 |       951 |
|              Improvement %               |       179 |       179 |       177 |       177 |       174 |       170 |       152 |       951 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       141 |       252 |       363 |       435 |       474 |       474 |       539 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1490 |
|                    Δ                     |         1 |      -109 |      -220 |      -330 |      -402 |      -441 |      -441 |       951 |
|              Improvement %               |        -3 |        77 |        87 |        91 |        92 |        93 |        93 |       951 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       539 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1490 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       951 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       951 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       539 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1490 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       951 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       951 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       539 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1490 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       951 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       951 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       539 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1490 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       951 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       951 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       539 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1490 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       951 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        62 |        62 |       951 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       539 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1490 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       951 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       951 |

<p>
</details>

