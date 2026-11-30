
## Comparing results between 'foundation' and 'jbird'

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
|                foundation                |      2384 |      2472 |      2513 |      2552 |      2583 |      3334 |      3824 |       395 |
|                  jbird                   |       901 |       952 |       975 |       992 |      1013 |      1117 |      1296 |      1019 |
|                    Δ                     |     -1483 |     -1520 |     -1538 |     -1560 |     -1570 |     -2217 |     -2528 |       624 |
|              Improvement %               |        62 |        61 |        61 |        61 |        61 |        66 |        66 |       624 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2472 |      2513 |      2552 |      2585 |      3336 |      3821 |       395 |
|                  jbird                   |       902 |       954 |       976 |       993 |      1012 |      1104 |      1292 |      1019 |
|                    Δ                     |     -1484 |     -1518 |     -1537 |     -1559 |     -1573 |     -2232 |     -2529 |       624 |
|              Improvement %               |        62 |        61 |        61 |        61 |        61 |        67 |        66 |       624 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       420 |       405 |       398 |       392 |       387 |       300 |       261 |       395 |
|                  jbird                   |      1110 |      1050 |      1026 |      1008 |       988 |       895 |       772 |      1019 |
|                    Δ                     |       690 |       645 |       628 |       616 |       601 |       595 |       511 |       624 |
|              Improvement %               |       164 |       159 |       158 |       157 |       155 |       198 |       196 |       624 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       200 |       372 |       542 |       644 |       713 |       713 |       395 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1019 |
|                    Δ                     |         1 |      -167 |      -339 |      -509 |      -611 |      -680 |      -680 |       624 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |       624 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       624 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       624 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       624 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       624 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       395 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1019 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       624 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       624 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       395 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1019 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       624 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       624 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        66 |        67 |       395 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1019 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -41 |       624 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       624 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       395 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1019 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       624 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       624 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2446 |      2540 |      2580 |      2630 |      2656 |      2763 |      2812 |       386 |
|                  jbird                   |       993 |      1054 |      1074 |      1091 |      1106 |      1141 |      1191 |       929 |
|                    Δ                     |     -1453 |     -1486 |     -1506 |     -1539 |     -1550 |     -1622 |     -1621 |       543 |
|              Improvement %               |        59 |        59 |        58 |        59 |        58 |        59 |        58 |       543 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2448 |      2535 |      2583 |      2630 |      2656 |      2765 |      2805 |       386 |
|                  jbird                   |       995 |      1055 |      1076 |      1092 |      1106 |      1137 |      1171 |       929 |
|                    Δ                     |     -1453 |     -1480 |     -1507 |     -1538 |     -1550 |     -1628 |     -1634 |       543 |
|              Improvement %               |        59 |        58 |        58 |        58 |        58 |        59 |        58 |       543 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       409 |       394 |       388 |       380 |       377 |       362 |       356 |       386 |
|                  jbird                   |      1007 |       949 |       931 |       917 |       904 |       877 |       839 |       929 |
|                    Δ                     |       598 |       555 |       543 |       537 |       527 |       515 |       483 |       543 |
|              Improvement %               |       146 |       141 |       140 |       141 |       140 |       142 |       136 |       543 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       194 |       363 |       537 |       634 |       691 |       700 |       386 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       929 |
|                    Δ                     |         1 |      -161 |      -330 |      -504 |      -601 |      -658 |      -667 |       543 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       543 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       386 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       543 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       543 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       386 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       543 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       543 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       386 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       929 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       543 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       543 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       386 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       929 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       543 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       543 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        68 |       386 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       929 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       543 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |       543 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       386 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       929 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       543 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       543 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       587 |       621 |       634 |       646 |       660 |       696 |       806 |      1564 |
|                  jbird                   |       229 |       243 |       251 |       256 |       264 |       283 |       343 |      3929 |
|                    Δ                     |      -358 |      -378 |      -383 |      -390 |      -396 |      -413 |      -463 |      2365 |
|              Improvement %               |        61 |        61 |        60 |        60 |        60 |        59 |        57 |      2365 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       623 |       636 |       647 |       660 |       696 |       800 |      1564 |
|                  jbird                   |       231 |       245 |       253 |       258 |       265 |       282 |       322 |      3929 |
|                    Δ                     |      -358 |      -378 |      -383 |      -389 |      -395 |      -414 |      -478 |      2365 |
|              Improvement %               |        61 |        61 |        60 |        60 |        60 |        59 |        60 |      2365 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1703 |      1611 |      1577 |      1549 |      1516 |      1436 |      1241 |      1564 |
|                  jbird                   |      4364 |      4111 |      3989 |      3903 |      3789 |      3531 |      2912 |      3929 |
|                    Δ                     |      2661 |      2500 |      2412 |      2354 |      2273 |      2095 |      1671 |      2365 |
|              Improvement %               |       156 |       155 |       153 |       152 |       150 |       146 |       135 |      2365 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       198 |       376 |       546 |       649 |       714 |       714 |      1564 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3929 |
|                    Δ                     |         0 |      -167 |      -345 |      -515 |      -618 |      -683 |      -683 |      2365 |
|              Improvement %               |         0 |        84 |        92 |        94 |        95 |        96 |        96 |      2365 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1564 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3929 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2365 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2365 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1564 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3929 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2365 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2365 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1564 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3929 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2365 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2365 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1564 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3929 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2365 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2365 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16209 |     16253 |     16269 |     16286 |     16327 |     16572 |     16744 |      1564 |
|                  jbird                   |      6463 |      6463 |      6468 |      6468 |      6480 |      6525 |      6642 |      3929 |
|                    Δ                     |     -9746 |     -9790 |     -9801 |     -9818 |     -9847 |    -10047 |    -10102 |      2365 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |      2365 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1564 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3929 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2365 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2365 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       602 |       631 |       644 |       656 |       668 |       695 |       868 |      1541 |
|                  jbird                   |       250 |       266 |       275 |       281 |       289 |       306 |       450 |      3588 |
|                    Δ                     |      -352 |      -365 |      -369 |      -375 |      -379 |      -389 |      -418 |      2047 |
|              Improvement %               |        58 |        58 |        57 |        57 |        57 |        56 |        48 |      2047 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       603 |       633 |       646 |       657 |       668 |       696 |       870 |      1541 |
|                  jbird                   |       252 |       268 |       277 |       283 |       290 |       306 |       452 |      3588 |
|                    Δ                     |      -351 |      -365 |      -369 |      -374 |      -378 |      -390 |      -418 |      2047 |
|              Improvement %               |        58 |        58 |        57 |        57 |        57 |        56 |        48 |      2047 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1662 |      1586 |      1554 |      1526 |      1498 |      1438 |      1152 |      1541 |
|                  jbird                   |      4003 |      3759 |      3639 |      3561 |      3463 |      3267 |      2221 |      3588 |
|                    Δ                     |      2341 |      2173 |      2085 |      2035 |      1965 |      1829 |      1069 |      2047 |
|              Improvement %               |       141 |       137 |       134 |       133 |       131 |       127 |        93 |      2047 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       201 |       365 |       535 |       637 |       704 |       704 |      1541 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3588 |
|                    Δ                     |         0 |      -170 |      -334 |      -504 |      -606 |      -673 |      -673 |      2047 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      2047 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1541 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3588 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2047 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2047 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1541 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3588 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2047 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2047 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1541 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3588 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2047 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2047 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1541 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3588 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2047 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2047 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16455 |     16507 |     16523 |     16540 |     16589 |     16728 |     17005 |      1541 |
|                  jbird                   |      6775 |      6779 |      6779 |      6783 |      6795 |      6840 |      6947 |      3588 |
|                    Δ                     |     -9680 |     -9728 |     -9744 |     -9757 |     -9794 |     -9888 |    -10058 |      2047 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2047 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1541 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3588 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2047 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2047 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1176 |      1225 |      1250 |      1276 |      1290 |      1332 |      1469 |       797 |
|                  jbird                   |       447 |       481 |       491 |       503 |       517 |       540 |       707 |      2012 |
|                    Δ                     |      -729 |      -744 |      -759 |      -773 |      -773 |      -792 |      -762 |      1215 |
|              Improvement %               |        62 |        61 |        61 |        61 |        60 |        59 |        52 |      1215 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1178 |      1227 |      1251 |      1276 |      1291 |      1331 |      1471 |       797 |
|                  jbird                   |       449 |       483 |       493 |       504 |       517 |       541 |       689 |      2012 |
|                    Δ                     |      -729 |      -744 |      -758 |      -772 |      -774 |      -790 |      -782 |      1215 |
|              Improvement %               |        62 |        61 |        61 |        61 |        60 |        59 |        53 |      1215 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       850 |       817 |       800 |       784 |       775 |       751 |       681 |       797 |
|                  jbird                   |      2235 |      2079 |      2036 |      1988 |      1937 |      1852 |      1414 |      2012 |
|                    Δ                     |      1385 |      1262 |      1236 |      1204 |      1162 |      1101 |       733 |      1215 |
|              Improvement %               |       163 |       154 |       154 |       154 |       150 |       147 |       108 |      1215 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       203 |       375 |       551 |       657 |       717 |       725 |       797 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2012 |
|                    Δ                     |         1 |      -171 |      -343 |      -519 |      -625 |      -685 |      -693 |      1215 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        96 |        96 |      1215 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       797 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2012 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1215 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1215 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       797 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2012 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1215 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1215 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       797 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2012 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1215 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1215 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       797 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2012 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1215 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1215 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        33 |        33 |        33 |       797 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2012 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       -20 |      1215 |
|              Improvement %               |        59 |        59 |        59 |        59 |        61 |        61 |        61 |      1215 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       797 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2012 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1215 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1215 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1209 |      1265 |      1288 |      1316 |      1335 |      1374 |      1474 |       772 |
|                  jbird                   |       491 |       521 |       533 |       545 |       557 |       584 |       666 |      1860 |
|                    Δ                     |      -718 |      -744 |      -755 |      -771 |      -778 |      -790 |      -808 |      1088 |
|              Improvement %               |        59 |        59 |        59 |        59 |        58 |        57 |        55 |      1088 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1211 |      1266 |      1290 |      1316 |      1335 |      1374 |      1476 |       772 |
|                  jbird                   |       493 |       523 |       535 |       546 |       557 |       584 |       668 |      1860 |
|                    Δ                     |      -718 |      -743 |      -755 |      -770 |      -778 |      -790 |      -808 |      1088 |
|              Improvement %               |        59 |        59 |        59 |        59 |        58 |        57 |        55 |      1088 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       827 |       791 |       776 |       760 |       749 |       728 |       678 |       772 |
|                  jbird                   |      2035 |      1920 |      1877 |      1836 |      1795 |      1713 |      1502 |      1860 |
|                    Δ                     |      1208 |      1129 |      1101 |      1076 |      1046 |       985 |       824 |      1088 |
|              Improvement %               |       146 |       143 |       142 |       142 |       140 |       135 |       122 |      1088 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       197 |       363 |       537 |       635 |       697 |       705 |       772 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1860 |
|                    Δ                     |         1 |      -165 |      -331 |      -505 |      -603 |      -665 |      -673 |      1088 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |      1088 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       772 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1860 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1088 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1088 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       772 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1860 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1088 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1088 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       772 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1860 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1088 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1088 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       772 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1860 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1088 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1088 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       772 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1860 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1088 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        59 |        59 |      1088 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       772 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1860 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1088 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1088 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12188 |     12427 |     12534 |     12673 |     12788 |     13865 |     13865 |        80 |
|                  jbird                   |      4664 |      4796 |      4858 |      4919 |      4956 |      5054 |      5125 |       206 |
|                    Δ                     |     -7524 |     -7631 |     -7676 |     -7754 |     -7832 |     -8811 |     -8740 |       126 |
|              Improvement %               |        62 |        61 |        61 |        61 |        61 |        64 |        63 |       126 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12186 |     12419 |     12534 |     12673 |     12771 |     13851 |     13851 |        80 |
|                  jbird                   |      4661 |      4796 |      4854 |      4911 |      4956 |      5050 |      5086 |       206 |
|                    Δ                     |     -7525 |     -7623 |     -7680 |     -7762 |     -7815 |     -8801 |     -8765 |       126 |
|              Improvement %               |        62 |        61 |        61 |        61 |        61 |        64 |        63 |       126 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        82 |        80 |        80 |        79 |        78 |        72 |        72 |        80 |
|                  jbird                   |       214 |       209 |       206 |       203 |       202 |       198 |       195 |       206 |
|                    Δ                     |       132 |       129 |       126 |       124 |       124 |       126 |       123 |       126 |
|              Improvement %               |       161 |       161 |       158 |       157 |       159 |       175 |       171 |       126 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |       207 |       384 |       552 |       657 |       727 |       727 |        80 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       206 |
|                    Δ                     |        -2 |      -162 |      -339 |      -507 |      -612 |      -682 |      -682 |       126 |
|              Improvement %               |         4 |        78 |        88 |        92 |        93 |        94 |        94 |       126 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       126 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       126 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       126 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       126 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        80 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       206 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       126 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       126 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        80 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       206 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       126 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       126 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       323 |       323 |       323 |       324 |       324 |       325 |       325 |        80 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       130 |       206 |
|                    Δ                     |      -194 |      -194 |      -194 |      -195 |      -195 |      -195 |      -195 |       126 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       126 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        80 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       206 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       126 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       126 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12504 |     12763 |     12853 |     12960 |     13476 |     14307 |     14307 |        78 |
|                  jbird                   |      5135 |      5415 |      5599 |      5865 |      6210 |      6717 |      6776 |       176 |
|                    Δ                     |     -7369 |     -7348 |     -7254 |     -7095 |     -7266 |     -7590 |     -7531 |        98 |
|              Improvement %               |        59 |        58 |        56 |        55 |        54 |        53 |        53 |        98 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12502 |     12755 |     12845 |     12943 |     13443 |     14295 |     14295 |        78 |
|                  jbird                   |      5137 |      5407 |      5591 |      5857 |      6201 |      6726 |      6759 |       176 |
|                    Δ                     |     -7365 |     -7348 |     -7254 |     -7086 |     -7242 |     -7569 |     -7536 |        98 |
|              Improvement %               |        59 |        58 |        56 |        55 |        54 |        53 |        53 |        98 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        78 |        78 |        77 |        74 |        70 |        70 |        78 |
|                  jbird                   |       195 |       185 |       178 |       170 |       161 |       149 |       148 |       176 |
|                    Δ                     |       115 |       107 |       100 |        93 |        87 |        79 |        78 |        98 |
|              Improvement %               |       144 |       137 |       128 |       121 |       118 |       113 |       111 |        98 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |       210 |       372 |       545 |       647 |       712 |       712 |        78 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       176 |
|                    Δ                     |        -4 |      -165 |      -327 |      -500 |      -602 |      -667 |      -667 |        98 |
|              Improvement %               |         9 |        79 |        88 |        92 |        93 |        94 |        94 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        78 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        78 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        78 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       176 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        98 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |        98 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        78 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       176 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |        98 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |        98 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       328 |       329 |       329 |       330 |       330 |        78 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       176 |
|                    Δ                     |      -193 |      -193 |      -193 |      -194 |      -194 |      -194 |      -194 |        98 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |        98 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        78 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       176 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |        98 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |        98 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       150 |       161 |       167 |       174 |       185 |       270 |      1003 |      5706 |
|                  jbird                   |        58 |        61 |        63 |        64 |        67 |        81 |       157 |     14950 |
|                    Δ                     |       -92 |      -100 |      -104 |      -110 |      -118 |      -189 |      -846 |      9244 |
|              Improvement %               |        61 |        62 |        62 |        63 |        64 |        70 |        84 |      9244 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       163 |       169 |       176 |       186 |       249 |       510 |      5706 |
|                  jbird                   |        60 |        62 |        65 |        66 |        69 |        79 |       134 |     14950 |
|                    Δ                     |       -92 |      -101 |      -104 |      -110 |      -117 |      -170 |      -376 |      9244 |
|              Improvement %               |        61 |        62 |        62 |        62 |        63 |        68 |        74 |      9244 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6663 |      6203 |      5995 |      5767 |      5419 |      3713 |       997 |      5706 |
|                  jbird                   |     17217 |     16495 |     15895 |     15607 |     14911 |     12431 |      6376 |     14950 |
|                    Δ                     |     10554 |     10292 |      9900 |      9840 |      9492 |      8718 |      5379 |      9244 |
|              Improvement %               |       158 |       166 |       165 |       171 |       175 |       235 |       540 |      9244 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       196 |       362 |       527 |       622 |       688 |       688 |      5706 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14950 |
|                    Δ                     |         0 |      -165 |      -331 |      -496 |      -591 |      -657 |      -657 |      9244 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        95 |      9244 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5706 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14950 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9244 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9244 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5706 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14950 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      9244 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9244 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5706 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14950 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      9244 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      9244 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5706 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14950 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      9244 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      9244 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4085 |      4116 |      4125 |      4135 |      4149 |      4280 |      4370 |      5706 |
|                  jbird                   |      1637 |      1638 |      1639 |      1639 |      1642 |      1658 |      1690 |     14950 |
|                    Δ                     |     -2448 |     -2478 |     -2486 |     -2496 |     -2507 |     -2622 |     -2680 |      9244 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |      9244 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5706 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14950 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      9244 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      9244 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       153 |       161 |       167 |       172 |       178 |       197 |       341 |      5825 |
|                  jbird                   |        64 |        67 |        69 |        71 |        74 |        87 |       160 |     13613 |
|                    Δ                     |       -89 |       -94 |       -98 |      -101 |      -104 |      -110 |      -181 |      7788 |
|              Improvement %               |        58 |        58 |        59 |        59 |        58 |        56 |        53 |      7788 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       155 |       163 |       169 |       174 |       180 |       196 |       343 |      5825 |
|                  jbird                   |        65 |        69 |        71 |        72 |        76 |        87 |       162 |     13613 |
|                    Δ                     |       -90 |       -94 |       -98 |      -102 |      -104 |      -109 |      -181 |      7788 |
|              Improvement %               |        58 |        58 |        58 |        59 |        58 |        56 |        53 |      7788 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6541 |      6207 |      5999 |      5831 |      5615 |      5075 |      2933 |      5825 |
|                  jbird                   |     15727 |     14967 |     14423 |     14191 |     13503 |     11455 |      6250 |     13613 |
|                    Δ                     |      9186 |      8760 |      8424 |      8360 |      7888 |      6380 |      3317 |      7788 |
|              Improvement %               |       140 |       141 |       140 |       143 |       140 |       126 |       113 |      7788 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       201 |       370 |       532 |       639 |       697 |       707 |      5825 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13613 |
|                    Δ                     |         0 |      -170 |      -339 |      -501 |      -608 |      -666 |      -676 |      7788 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      7788 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5825 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13613 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      7788 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7788 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5825 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13613 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      7788 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7788 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5825 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13613 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      7788 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      7788 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5825 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13613 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      7788 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      7788 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4148 |      4176 |      4188 |      4198 |      4211 |      4334 |      4376 |      5825 |
|                  jbird                   |      1716 |      1716 |      1716 |      1717 |      1721 |      1738 |      1775 |     13613 |
|                    Δ                     |     -2432 |     -2460 |     -2472 |     -2481 |     -2490 |     -2596 |     -2601 |      7788 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      7788 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5825 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13613 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      7788 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      7788 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       245 |       267 |       275 |       285 |       298 |       335 |       382 |      3549 |
|                  jbird                   |        60 |        65 |        69 |        72 |        76 |        88 |       173 |     13674 |
|                    Δ                     |      -185 |      -202 |      -206 |      -213 |      -222 |      -247 |      -209 |     10125 |
|              Improvement %               |        76 |        76 |        75 |        75 |        74 |        74 |        55 |     10125 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       247 |       269 |       277 |       286 |       298 |       336 |       369 |      3549 |
|                  jbird                   |        61 |        67 |        71 |        74 |        78 |        88 |       175 |     13674 |
|                    Δ                     |      -186 |      -202 |      -206 |      -212 |      -220 |      -248 |      -194 |     10125 |
|              Improvement %               |        75 |        75 |        74 |        74 |        74 |        74 |        53 |     10125 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4083 |      3745 |      3637 |      3515 |      3361 |      2989 |      2621 |      3549 |
|                  jbird                   |     16795 |     15359 |     14511 |     13895 |     13207 |     11431 |      5787 |     13674 |
|                    Δ                     |     12712 |     11614 |     10874 |     10380 |      9846 |      8442 |      3166 |     10125 |
|              Improvement %               |       311 |       310 |       299 |       295 |       293 |       282 |       121 |     10125 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       102 |       174 |       248 |       293 |       320 |       320 |      3549 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13674 |
|                    Δ                     |         0 |       -71 |      -143 |      -217 |      -262 |      -289 |      -289 |     10125 |
|              Improvement %               |         0 |        70 |        82 |        88 |        89 |        90 |        90 |     10125 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3549 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13674 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     10125 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10125 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3549 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13674 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |     10125 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10125 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3549 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |     10125 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |     10125 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3549 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13674 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |     10125 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |     10125 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8544 |      8577 |      8577 |      8585 |      8602 |      8643 |      8775 |      3549 |
|                  jbird                   |      1984 |      1985 |      1985 |      1985 |      1985 |      2000 |      2246 |     13674 |
|                    Δ                     |     -6560 |     -6592 |     -6592 |     -6600 |     -6617 |     -6643 |     -6529 |     10125 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        74 |     10125 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3549 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13674 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     10125 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |     10125 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10628 |     10854 |     10969 |     11092 |     11215 |     11710 |     11710 |        91 |
|                  jbird                   |      3673 |      3871 |      3940 |      4008 |      4069 |      4143 |      4168 |       254 |
|                    Δ                     |     -6955 |     -6983 |     -7029 |     -7084 |     -7146 |     -7567 |     -7542 |       163 |
|              Improvement %               |        65 |        64 |        64 |        64 |        64 |        65 |        64 |       163 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10624 |     10846 |     10961 |     11092 |     11207 |     11718 |     11718 |        91 |
|                  jbird                   |      3669 |      3869 |      3942 |      4008 |      4063 |      4145 |      4174 |       254 |
|                    Δ                     |     -6955 |     -6977 |     -7019 |     -7084 |     -7144 |     -7573 |     -7544 |       163 |
|              Improvement %               |        65 |        64 |        64 |        64 |        64 |        65 |        64 |       163 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        94 |        92 |        91 |        90 |        89 |        85 |        85 |        91 |
|                  jbird                   |       272 |       258 |       254 |       250 |       246 |       241 |       240 |       254 |
|                    Δ                     |       178 |       166 |       163 |       160 |       157 |       156 |       155 |       163 |
|              Improvement %               |       189 |       180 |       179 |       178 |       176 |       184 |       182 |       163 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       234 |       428 |       624 |       732 |       809 |       809 |        91 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       254 |
|                    Δ                     |        -3 |      -196 |      -390 |      -586 |      -694 |      -771 |      -771 |       163 |
|              Improvement %               |         8 |        84 |        91 |        94 |        95 |        95 |        95 |       163 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        91 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       163 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       163 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        91 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       163 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       163 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        91 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       254 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       163 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       163 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        91 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       254 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       163 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       163 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       318 |       318 |       318 |       318 |       318 |       322 |       322 |        91 |
|                  jbird                   |       132 |       132 |       132 |       132 |       132 |       132 |       133 |       254 |
|                    Δ                     |      -186 |      -186 |      -186 |      -186 |      -186 |      -190 |      -189 |       163 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        59 |        59 |       163 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        91 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       254 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       163 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       163 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        72 |        73 |        73 |        76 |        82 |        95 |       153 |     12679 |
|                  jbird                   |        20 |        21 |        22 |        22 |        22 |        31 |        71 |     39664 |
|                    Δ                     |       -52 |       -52 |       -51 |       -54 |       -60 |       -64 |       -82 |     26985 |
|              Improvement %               |        72 |        71 |        70 |        71 |        73 |        67 |        54 |     26985 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        75 |        78 |        84 |        94 |       129 |     12679 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        33 |        63 |     39664 |
|                    Δ                     |       -52 |       -52 |       -52 |       -54 |       -60 |       -61 |       -66 |     26985 |
|              Improvement %               |        70 |        70 |        69 |        69 |        71 |        65 |        51 |     26985 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        13 |        12 |        11 |         7 |     12679 |
|                  jbird                   |        50 |        49 |        46 |        45 |        45 |        32 |        14 |     39664 |
|                    Δ                     |        36 |        35 |        32 |        32 |        33 |        21 |         7 |     26985 |
|              Improvement %               |       257 |       250 |       229 |       246 |       275 |       191 |       100 |     26985 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        53 |        77 |       100 |       113 |       122 |       123 |     12679 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     39664 |
|                    Δ                     |         0 |       -22 |       -46 |       -69 |       -82 |       -91 |       -92 |     26985 |
|              Improvement %               |         0 |        42 |        60 |        69 |        73 |        75 |        75 |     26985 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12679 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39664 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     26985 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26985 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12679 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39664 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     26985 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26985 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12679 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39664 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     26985 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     26985 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12679 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     39664 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     26985 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     26985 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1140 |      1141 |      1143 |      1149 |      1150 |      1164 |      1190 |     12679 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       595 |     39664 |
|                    Δ                     |      -583 |      -583 |      -585 |      -590 |      -591 |      -596 |      -595 |     26985 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        50 |     26985 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12679 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39664 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     26985 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     26985 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       213 |       231 |       238 |       244 |       252 |       270 |       337 |      4127 |
|                  jbird                   |        52 |        55 |        57 |        58 |        61 |        73 |       153 |     16467 |
|                    Δ                     |      -161 |      -176 |      -181 |      -186 |      -191 |      -197 |      -184 |     12340 |
|              Improvement %               |        76 |        76 |        76 |        76 |        76 |        73 |        55 |     12340 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       215 |       233 |       240 |       246 |       253 |       270 |       320 |      4127 |
|                  jbird                   |        53 |        56 |        58 |        60 |        63 |        73 |       137 |     16467 |
|                    Δ                     |      -162 |      -177 |      -182 |      -186 |      -190 |      -197 |      -183 |     12340 |
|              Improvement %               |        75 |        76 |        76 |        76 |        75 |        73 |        57 |     12340 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4688 |      4335 |      4211 |      4103 |      3977 |      3703 |      2970 |      4127 |
|                  jbird                   |     19339 |     18335 |     17679 |     17343 |     16495 |     13671 |      6532 |     16467 |
|                    Δ                     |     14651 |     14000 |     13468 |     13240 |     12518 |      9968 |      3562 |     12340 |
|              Improvement %               |       313 |       323 |       320 |       323 |       315 |       269 |       120 |     12340 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       120 |       212 |       302 |       357 |       387 |       392 |      4127 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16467 |
|                    Δ                     |         0 |       -89 |      -181 |      -271 |      -326 |      -356 |      -361 |     12340 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     12340 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4127 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16467 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     12340 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12340 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4127 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16467 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     12340 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12340 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4127 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16467 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     12340 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     12340 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4127 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16467 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     12340 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     12340 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7026 |      7041 |      7045 |      7049 |      7062 |      7201 |      7224 |      4127 |
|                  jbird                   |      1626 |      1626 |      1626 |      1626 |      1626 |      1642 |      1815 |     16467 |
|                    Δ                     |     -5400 |     -5415 |     -5419 |     -5423 |     -5436 |     -5559 |     -5409 |     12340 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        75 |     12340 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4127 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16467 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12340 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     12340 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       324 |       343 |       354 |       365 |       376 |       403 |       468 |      2781 |
|                  jbird                   |        34 |        35 |        37 |        38 |        40 |        50 |       112 |     24618 |
|                    Δ                     |      -290 |      -308 |      -317 |      -327 |      -336 |      -353 |      -356 |     21837 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        88 |        76 |     21837 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       326 |       345 |       356 |       366 |       376 |       403 |       468 |      2781 |
|                  jbird                   |        36 |        37 |        39 |        39 |        42 |        51 |        93 |     24618 |
|                    Δ                     |      -290 |      -308 |      -317 |      -327 |      -334 |      -352 |      -375 |     21837 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        87 |        80 |     21837 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3082 |      2915 |      2827 |      2745 |      2663 |      2479 |      2138 |      2781 |
|                  jbird                   |     29197 |     28207 |     27103 |     26639 |     25135 |     20047 |      8925 |     24618 |
|                    Δ                     |     26115 |     25292 |     24276 |     23894 |     22472 |     17568 |      6787 |     21837 |
|              Improvement %               |       847 |       868 |       859 |       870 |       844 |       709 |       317 |     21837 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       115 |       206 |       295 |       348 |       377 |       381 |      2781 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24618 |
|                    Δ                     |         0 |       -84 |      -175 |      -264 |      -317 |      -346 |      -350 |     21837 |
|              Improvement %               |         0 |        73 |        85 |        89 |        91 |        92 |        92 |     21837 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2781 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24618 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     21837 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21837 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2781 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24618 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     21837 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21837 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2781 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24618 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     21837 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     21837 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2781 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24618 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     21837 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     21837 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8700 |      8716 |      8724 |      8733 |      8749 |      8897 |      9118 |      2781 |
|                  jbird                   |      1135 |      1135 |      1136 |      1136 |      1136 |      1145 |      1205 |     24618 |
|                    Δ                     |     -7565 |     -7581 |     -7588 |     -7597 |     -7613 |     -7752 |     -7913 |     21837 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |     21837 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2781 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24618 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     21837 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     21837 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67250 |     69887 |     71423 |     74559 |     79295 |     95039 |    163625 |     13055 |
|                  jbird                   |      7375 |      7711 |      8003 |      8215 |      8335 |     10671 |     59583 |     85560 |
|                    Δ                     |    -59875 |    -62176 |    -63420 |    -66344 |    -70960 |    -84368 |   -104042 |     72505 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        64 |     72505 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     68875 |     71551 |     73087 |     76351 |     81215 |     93439 |    160000 |     13055 |
|                  jbird                   |      9041 |      9463 |      9839 |     10047 |     10255 |     14215 |     64001 |     85560 |
|                    Δ                     |    -59834 |    -62088 |    -63248 |    -66304 |    -70960 |    -79224 |    -95999 |     72505 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        85 |        60 |     72505 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        13 |        13 |        11 |         6 |     13055 |
|                  jbird                   |       136 |       130 |       125 |       122 |       120 |        94 |        17 |     85560 |
|                    Δ                     |       121 |       116 |       111 |       109 |       107 |        83 |        11 |     72505 |
|              Improvement %               |       807 |       829 |       793 |       838 |       823 |       755 |       183 |     72505 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       233 |       452 |       656 |       787 |       859 |       870 |     13055 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     85560 |
|                    Δ                     |         0 |      -202 |      -421 |      -625 |      -756 |      -828 |      -839 |     72505 |
|              Improvement %               |         0 |        87 |        93 |        95 |        96 |        96 |        96 |     72505 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     13055 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85560 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     72505 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     72505 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     13055 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85560 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     72505 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     72505 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     13055 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     85560 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     72505 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     72505 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     13055 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     85560 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     72505 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     72505 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1856 |      1872 |      1880 |      1888 |      1898 |      2032 |      2077 |     13055 |
|                  jbird                   |       204 |       205 |       205 |       205 |       205 |       209 |       236 |     85560 |
|                    Δ                     |     -1652 |     -1667 |     -1675 |     -1683 |     -1693 |     -1823 |     -1841 |     72505 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |     72505 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     13055 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     85560 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     72505 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     72505 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1741 |      1826 |      1858 |      1898 |      1929 |      1979 |      2008 |       536 |
|                  jbird                   |       637 |       674 |       688 |       700 |       713 |       741 |       893 |      1445 |
|                    Δ                     |     -1104 |     -1152 |     -1170 |     -1198 |     -1216 |     -1238 |     -1115 |       909 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        56 |       909 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1743 |      1827 |      1860 |      1901 |      1927 |      1980 |      1992 |       536 |
|                  jbird                   |       639 |       676 |       690 |       701 |       713 |       742 |       895 |      1445 |
|                    Δ                     |     -1104 |     -1151 |     -1170 |     -1200 |     -1214 |     -1238 |     -1097 |       909 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        55 |       909 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       574 |       547 |       538 |       527 |       519 |       505 |       498 |       536 |
|                  jbird                   |      1570 |      1484 |      1453 |      1430 |      1404 |      1349 |      1120 |      1445 |
|                    Δ                     |       996 |       937 |       915 |       903 |       885 |       844 |       622 |       909 |
|              Improvement %               |       174 |       171 |       170 |       171 |       171 |       167 |       125 |       909 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       143 |       252 |       363 |       431 |       471 |       471 |       536 |
|                  jbird                   |        32 |        32 |        33 |        33 |        33 |        33 |        33 |      1445 |
|                    Δ                     |         1 |      -111 |      -219 |      -330 |      -398 |      -438 |      -438 |       909 |
|              Improvement %               |        -3 |        78 |        87 |        91 |        92 |        93 |        93 |       909 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       536 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1445 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       909 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       909 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       536 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1445 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       909 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       909 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       536 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1445 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       909 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       909 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       536 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1445 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       909 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       909 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       536 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1445 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       909 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        62 |        62 |       909 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       536 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1445 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       909 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       909 |

<p>
</details>

