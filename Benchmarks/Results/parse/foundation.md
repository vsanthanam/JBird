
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
|                foundation                |      2361 |      2410 |      2435 |      2474 |      2535 |      2931 |      3414 |       406 |
|                  jbird                   |       885 |       911 |       930 |       956 |       996 |      1312 |      1527 |      1052 |
|                    Δ                     |     -1476 |     -1499 |     -1505 |     -1518 |     -1539 |     -1619 |     -1887 |       646 |
|              Improvement %               |        63 |        62 |        62 |        61 |        61 |        55 |        55 |       646 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2362 |      2410 |      2433 |      2476 |      2540 |      2933 |      3418 |       406 |
|                  jbird                   |       887 |       913 |       932 |       957 |       997 |      1315 |      1532 |      1052 |
|                    Δ                     |     -1475 |     -1497 |     -1501 |     -1519 |     -1543 |     -1618 |     -1886 |       646 |
|              Improvement %               |        62 |        62 |        62 |        61 |        61 |        55 |        55 |       646 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       424 |       415 |       411 |       404 |       395 |       341 |       293 |       406 |
|                  jbird                   |      1130 |      1097 |      1075 |      1046 |      1004 |       763 |       655 |      1052 |
|                    Δ                     |       706 |       682 |       664 |       642 |       609 |       422 |       362 |       646 |
|              Improvement %               |       167 |       164 |       162 |       159 |       154 |       124 |       124 |       646 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       203 |       381 |       560 |       667 |       730 |       730 |       406 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1052 |
|                    Δ                     |         1 |      -170 |      -348 |      -527 |      -634 |      -697 |      -697 |       646 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |       646 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       406 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       646 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       646 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       406 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       646 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       646 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       406 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1052 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       646 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       646 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       406 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1052 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       646 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       646 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        65 |        66 |       406 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1052 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       646 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        61 |       646 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       406 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1052 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       646 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       646 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2421 |      2470 |      2494 |      2529 |      2568 |      2718 |      2795 |       399 |
|                  jbird                   |       967 |       987 |      1001 |      1025 |      1055 |      1118 |      1146 |       985 |
|                    Δ                     |     -1454 |     -1483 |     -1493 |     -1504 |     -1513 |     -1600 |     -1649 |       586 |
|              Improvement %               |        60 |        60 |        60 |        59 |        59 |        59 |        59 |       586 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2423 |      2472 |      2494 |      2529 |      2568 |      2712 |      2797 |       399 |
|                  jbird                   |       969 |       989 |      1004 |      1024 |      1057 |      1123 |      1148 |       985 |
|                    Δ                     |     -1454 |     -1483 |     -1490 |     -1505 |     -1511 |     -1589 |     -1649 |       586 |
|              Improvement %               |        60 |        60 |        60 |        60 |        59 |        59 |        59 |       586 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       413 |       405 |       401 |       396 |       390 |       368 |       358 |       399 |
|                  jbird                   |      1034 |      1013 |       999 |       976 |       949 |       894 |       872 |       985 |
|                    Δ                     |       621 |       608 |       598 |       580 |       559 |       526 |       514 |       586 |
|              Improvement %               |       150 |       150 |       149 |       146 |       143 |       143 |       144 |       586 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       206 |       379 |       553 |       657 |       718 |       726 |       399 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       985 |
|                    Δ                     |         1 |      -173 |      -346 |      -520 |      -624 |      -685 |      -693 |       586 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |       586 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       399 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       586 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       399 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       586 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       399 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       985 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       586 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       586 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       399 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       985 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       586 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       586 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        67 |       399 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       985 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -39 |       586 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        58 |       586 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       399 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       985 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       586 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       586 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       590 |       606 |       613 |       626 |       644 |       680 |       777 |      1607 |
|                  jbird                   |       229 |       233 |       235 |       238 |       246 |       268 |       411 |      4127 |
|                    Δ                     |      -361 |      -373 |      -378 |      -388 |      -398 |      -412 |      -366 |      2520 |
|              Improvement %               |        61 |        62 |        62 |        62 |        62 |        61 |        47 |      2520 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       591 |       608 |       615 |       628 |       644 |       681 |       779 |      1607 |
|                  jbird                   |       230 |       235 |       237 |       240 |       248 |       265 |       413 |      4127 |
|                    Δ                     |      -361 |      -373 |      -378 |      -388 |      -396 |      -416 |      -366 |      2520 |
|              Improvement %               |        61 |        61 |        61 |        62 |        61 |        61 |        47 |      2520 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1695 |      1651 |      1632 |      1597 |      1554 |      1471 |      1287 |      1607 |
|                  jbird                   |      4372 |      4291 |      4259 |      4199 |      4071 |      3735 |      2434 |      4127 |
|                    Δ                     |      2677 |      2640 |      2627 |      2602 |      2517 |      2264 |      1147 |      2520 |
|              Improvement %               |       158 |       160 |       161 |       163 |       162 |       154 |        89 |      2520 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       202 |       379 |       557 |       665 |       728 |       736 |      1607 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4127 |
|                    Δ                     |         0 |      -171 |      -348 |      -526 |      -634 |      -697 |      -705 |      2520 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      2520 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1607 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4127 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2520 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2520 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1607 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4127 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2520 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2520 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1607 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4127 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2520 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2520 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1607 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4127 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2520 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2520 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16174 |     16220 |     16237 |     16253 |     16278 |     16540 |     16730 |      1607 |
|                  jbird                   |      6443 |      6443 |      6447 |      6447 |      6455 |      6500 |      6627 |      4127 |
|                    Δ                     |     -9731 |     -9777 |     -9790 |     -9806 |     -9823 |    -10040 |    -10103 |      2520 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |      2520 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1607 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4127 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2520 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2520 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       604 |       620 |       627 |       639 |       655 |       699 |       755 |      1571 |
|                  jbird                   |       245 |       252 |       255 |       261 |       268 |       287 |       312 |      3828 |
|                    Δ                     |      -359 |      -368 |      -372 |      -378 |      -387 |      -412 |      -443 |      2257 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2257 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       606 |       622 |       629 |       641 |       656 |       699 |       757 |      1571 |
|                  jbird                   |       247 |       254 |       257 |       263 |       270 |       285 |       315 |      3828 |
|                    Δ                     |      -359 |      -368 |      -372 |      -378 |      -386 |      -414 |      -442 |      2257 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      2257 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1655 |      1614 |      1597 |      1564 |      1527 |      1430 |      1325 |      1571 |
|                  jbird                   |      4077 |      3965 |      3921 |      3833 |      3741 |      3481 |      3207 |      3828 |
|                    Δ                     |      2422 |      2351 |      2324 |      2269 |      2214 |      2051 |      1882 |      2257 |
|              Improvement %               |       146 |       146 |       146 |       145 |       145 |       143 |       142 |      2257 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       196 |       374 |       548 |       653 |       715 |       723 |      1571 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3828 |
|                    Δ                     |         0 |      -165 |      -343 |      -517 |      -622 |      -684 |      -692 |      2257 |
|              Improvement %               |         0 |        84 |        92 |        94 |        95 |        96 |        96 |      2257 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1571 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3828 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2257 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1571 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3828 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2257 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1571 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3828 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2257 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2257 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1571 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3828 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2257 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2257 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16429 |     16474 |     16482 |     16507 |     16531 |     16892 |     16970 |      1571 |
|                  jbird                   |      6756 |      6758 |      6758 |      6762 |      6775 |      6820 |      6939 |      3828 |
|                    Δ                     |     -9673 |     -9716 |     -9724 |     -9745 |     -9756 |    -10072 |    -10031 |      2257 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      2257 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1571 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3828 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2257 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2257 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1179 |      1212 |      1227 |      1249 |      1274 |      1349 |      1459 |       807 |
|                  jbird                   |       451 |       462 |       469 |       478 |       493 |       521 |       584 |      2097 |
|                    Δ                     |      -728 |      -750 |      -758 |      -771 |      -781 |      -828 |      -875 |      1290 |
|              Improvement %               |        62 |        62 |        62 |        62 |        61 |        61 |        60 |      1290 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1180 |      1214 |      1229 |      1250 |      1275 |      1346 |      1452 |       807 |
|                  jbird                   |       453 |       464 |       471 |       481 |       493 |       522 |       581 |      2097 |
|                    Δ                     |      -727 |      -750 |      -758 |      -769 |      -782 |      -824 |      -871 |      1290 |
|              Improvement %               |        62 |        62 |        62 |        62 |        61 |        61 |        60 |      1290 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       848 |       825 |       815 |       801 |       785 |       742 |       685 |       807 |
|                  jbird                   |      2215 |      2165 |      2133 |      2091 |      2029 |      1919 |      1711 |      2097 |
|                    Δ                     |      1367 |      1340 |      1318 |      1290 |      1244 |      1177 |      1026 |      1290 |
|              Improvement %               |       161 |       162 |       162 |       161 |       158 |       159 |       150 |      1290 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       206 |       383 |       561 |       666 |       727 |       735 |       807 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2097 |
|                    Δ                     |         1 |      -174 |      -351 |      -529 |      -634 |      -695 |      -703 |      1290 |
|              Improvement %               |        -3 |        84 |        92 |        94 |        95 |        96 |        96 |      1290 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       807 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1290 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1290 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       807 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1290 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1290 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       807 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2097 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1290 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1290 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       807 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2097 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1290 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1290 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        33 |        33 |       807 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2097 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1290 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        61 |        61 |      1290 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       807 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2097 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1290 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1290 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1200 |      1238 |      1252 |      1274 |      1298 |      1409 |      1480 |       790 |
|                  jbird                   |       490 |       503 |       509 |       519 |       538 |       573 |       686 |      1930 |
|                    Δ                     |      -710 |      -735 |      -743 |      -755 |      -760 |      -836 |      -794 |      1140 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        54 |      1140 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1202 |      1240 |      1254 |      1274 |      1298 |      1409 |      1473 |       790 |
|                  jbird                   |       492 |       505 |       511 |       521 |       538 |       575 |       688 |      1930 |
|                    Δ                     |      -710 |      -735 |      -743 |      -753 |      -760 |      -834 |      -785 |      1140 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        53 |      1140 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       833 |       808 |       798 |       786 |       770 |       710 |       676 |       790 |
|                  jbird                   |      2039 |      1989 |      1964 |      1928 |      1859 |      1745 |      1458 |      1930 |
|                    Δ                     |      1206 |      1181 |      1166 |      1142 |      1089 |      1035 |       782 |      1140 |
|              Improvement %               |       145 |       146 |       146 |       145 |       141 |       146 |       116 |      1140 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       198 |       372 |       543 |       653 |       715 |       715 |       790 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1930 |
|                    Δ                     |         1 |      -166 |      -340 |      -511 |      -621 |      -683 |      -683 |      1140 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        96 |        96 |      1140 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       790 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1930 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1140 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1140 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       790 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1930 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1140 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1140 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       790 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1930 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1140 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1140 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       790 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1930 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1140 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1140 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       790 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1930 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -19 |       -20 |       -20 |      1140 |
|              Improvement %               |        61 |        61 |        61 |        61 |        58 |        59 |        59 |      1140 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       790 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1930 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1140 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1140 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12012 |     12141 |     12222 |     12345 |     12485 |     12978 |     12978 |        82 |
|                  jbird                   |      4509 |      4657 |      4702 |      4760 |      4854 |      5001 |      5598 |       212 |
|                    Δ                     |     -7503 |     -7484 |     -7520 |     -7585 |     -7631 |     -7977 |     -7380 |       130 |
|              Improvement %               |        62 |        62 |        62 |        61 |        61 |        61 |        57 |       130 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12010 |     12141 |     12222 |     12345 |     12485 |     12973 |     12973 |        82 |
|                  jbird                   |      4510 |      4657 |      4702 |      4764 |      4850 |      5009 |      5590 |       212 |
|                    Δ                     |     -7500 |     -7484 |     -7520 |     -7581 |     -7635 |     -7964 |     -7383 |       130 |
|              Improvement %               |        62 |        62 |        62 |        61 |        61 |        61 |        57 |       130 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        83 |        82 |        82 |        81 |        80 |        77 |        77 |        82 |
|                  jbird                   |       222 |       215 |       213 |       210 |       206 |       200 |       179 |       212 |
|                    Δ                     |       139 |       133 |       131 |       129 |       126 |       123 |       102 |       130 |
|              Improvement %               |       167 |       162 |       160 |       159 |       158 |       160 |       132 |       130 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       212 |       390 |       576 |       680 |       749 |       749 |        82 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       212 |
|                    Δ                     |         5 |      -167 |      -345 |      -531 |      -635 |      -704 |      -704 |       130 |
|              Improvement %               |       -13 |        79 |        88 |        92 |        93 |        94 |        94 |       130 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        82 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       130 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       130 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        82 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       130 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       130 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        82 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       130 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       130 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        82 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       212 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       130 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       130 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       322 |       323 |       323 |       323 |       323 |       325 |       325 |        82 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       212 |
|                    Δ                     |      -194 |      -195 |      -195 |      -195 |      -195 |      -196 |      -195 |       130 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       130 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        82 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       212 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       130 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       130 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12208 |     12403 |     12485 |     12624 |     12894 |     13246 |     13246 |        80 |
|                  jbird                   |      4885 |      4997 |      5054 |      5112 |      5235 |      5415 |      5491 |       197 |
|                    Δ                     |     -7323 |     -7406 |     -7431 |     -7512 |     -7659 |     -7831 |     -7755 |       117 |
|              Improvement %               |        60 |        60 |        60 |        60 |        59 |        59 |        59 |       117 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12209 |     12403 |     12485 |     12624 |     12886 |     13250 |     13250 |        80 |
|                  jbird                   |      4892 |      4993 |      5054 |      5112 |      5235 |      5427 |      5494 |       197 |
|                    Δ                     |     -7317 |     -7410 |     -7431 |     -7512 |     -7651 |     -7823 |     -7756 |       117 |
|              Improvement %               |        60 |        60 |        60 |        60 |        59 |        59 |        59 |       117 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        82 |        81 |        80 |        79 |        78 |        75 |        75 |        80 |
|                  jbird                   |       205 |       200 |       198 |       196 |       191 |       185 |       182 |       197 |
|                    Δ                     |       123 |       119 |       118 |       117 |       113 |       110 |       107 |       117 |
|              Improvement %               |       150 |       147 |       148 |       148 |       145 |       147 |       143 |       117 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        48 |       211 |       381 |       559 |       662 |       731 |       731 |        80 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       197 |
|                    Δ                     |        -4 |      -166 |      -336 |      -514 |      -617 |      -686 |      -686 |       117 |
|              Improvement %               |         8 |        79 |        88 |        92 |        93 |        94 |        94 |       117 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       117 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       117 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       117 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       117 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        80 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       197 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       117 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       117 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        80 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       197 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       117 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       117 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       328 |       328 |       328 |       331 |       331 |        80 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       197 |
|                    Δ                     |      -193 |      -193 |      -193 |      -193 |      -193 |      -195 |      -195 |       117 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       117 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        80 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       197 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       117 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       117 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       149 |       154 |       157 |       161 |       169 |       189 |       306 |      6140 |
|                  jbird                   |        59 |        60 |        61 |        61 |        65 |        79 |       632 |     15303 |
|                    Δ                     |       -90 |       -94 |       -96 |      -100 |      -104 |      -110 |       326 |      9163 |
|              Improvement %               |        60 |        61 |        61 |        62 |        62 |        58 |      -107 |      9163 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       150 |       156 |       158 |       163 |       171 |       188 |       308 |      6140 |
|                  jbird                   |        61 |        62 |        62 |        63 |        67 |        79 |       178 |     15303 |
|                    Δ                     |       -89 |       -94 |       -96 |      -100 |      -104 |      -109 |      -130 |      9163 |
|              Improvement %               |        59 |        60 |        61 |        61 |        61 |        58 |        42 |      9163 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6726 |      6491 |      6391 |      6215 |      5919 |      5291 |      3269 |      6140 |
|                  jbird                   |     16997 |     16639 |     16511 |     16311 |     15431 |     12607 |      1582 |     15303 |
|                    Δ                     |     10271 |     10148 |     10120 |     10096 |      9512 |      7316 |     -1687 |      9163 |
|              Improvement %               |       153 |       156 |       158 |       162 |       161 |       138 |       -52 |      9163 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       207 |       389 |       565 |       672 |       735 |       744 |      6140 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15303 |
|                    Δ                     |         0 |      -176 |      -358 |      -534 |      -641 |      -704 |      -713 |      9163 |
|              Improvement %               |         0 |        85 |        92 |        95 |        95 |        96 |        96 |      9163 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6140 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15303 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9163 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9163 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6140 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15303 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      9163 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9163 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6140 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15303 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      9163 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      9163 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6140 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15303 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      9163 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      9163 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4070 |      4102 |      4116 |      4125 |      4135 |      4211 |      4285 |      6140 |
|                  jbird                   |      1633 |      1634 |      1634 |      1635 |      1635 |      1653 |      1699 |     15303 |
|                    Δ                     |     -2437 |     -2468 |     -2482 |     -2490 |     -2500 |     -2558 |     -2586 |      9163 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |      9163 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6140 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15303 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      9163 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      9163 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       157 |       160 |       164 |       171 |       191 |       232 |      6036 |
|                  jbird                   |        63 |        64 |        65 |        66 |        70 |        84 |       169 |     14317 |
|                    Δ                     |       -89 |       -93 |       -95 |       -98 |      -101 |      -107 |       -63 |      8281 |
|              Improvement %               |        59 |        59 |        59 |        60 |        59 |        56 |        27 |      8281 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       159 |       161 |       166 |       173 |       190 |       234 |      6036 |
|                  jbird                   |        64 |        66 |        67 |        68 |        72 |        85 |       171 |     14317 |
|                    Δ                     |       -90 |       -93 |       -94 |       -98 |      -101 |      -105 |       -63 |      8281 |
|              Improvement %               |        58 |        58 |        58 |        59 |        58 |        55 |        27 |      8281 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6563 |      6355 |      6267 |      6111 |      5855 |      5243 |      4306 |      6036 |
|                  jbird                   |     15958 |     15527 |     15407 |     15143 |     14255 |     11863 |      5917 |     14317 |
|                    Δ                     |      9395 |      9172 |      9140 |      9032 |      8400 |      6620 |      1611 |      8281 |
|              Improvement %               |       143 |       144 |       146 |       148 |       143 |       126 |        37 |      8281 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       199 |       376 |       557 |       663 |       726 |       734 |      6036 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14317 |
|                    Δ                     |         0 |      -168 |      -345 |      -526 |      -632 |      -695 |      -703 |      8281 |
|              Improvement %               |         0 |        84 |        92 |        94 |        95 |        96 |        96 |      8281 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6036 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14317 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8281 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6036 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14317 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8281 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6036 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14317 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      8281 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8281 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6036 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14317 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      8281 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      8281 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4132 |      4166 |      4178 |      4188 |      4202 |      4280 |      4337 |      6036 |
|                  jbird                   |      1710 |      1712 |      1712 |      1713 |      1715 |      1731 |      1763 |     14317 |
|                    Δ                     |     -2422 |     -2454 |     -2466 |     -2475 |     -2487 |     -2549 |     -2574 |      8281 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      8281 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6036 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14317 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      8281 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      8281 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       245 |       253 |       259 |       265 |       275 |       297 |       406 |      3783 |
|                  jbird                   |        62 |        70 |        71 |        75 |        78 |        92 |       134 |     13152 |
|                    Δ                     |      -183 |      -183 |      -188 |      -190 |      -197 |      -205 |      -272 |      9369 |
|              Improvement %               |        75 |        72 |        73 |        72 |        72 |        69 |        67 |      9369 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       247 |       255 |       260 |       267 |       276 |       297 |       407 |      3783 |
|                  jbird                   |        64 |        72 |        73 |        77 |        80 |        91 |       137 |     13152 |
|                    Δ                     |      -183 |      -183 |      -187 |      -190 |      -196 |      -206 |      -270 |      9369 |
|              Improvement %               |        74 |        72 |        72 |        71 |        71 |        69 |        66 |      9369 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4079 |      3951 |      3869 |      3771 |      3639 |      3371 |      2466 |      3783 |
|                  jbird                   |     16129 |     14271 |     14135 |     13367 |     12775 |     10879 |      7470 |     13152 |
|                    Δ                     |     12050 |     10320 |     10266 |      9596 |      9136 |      7508 |      5004 |      9369 |
|              Improvement %               |       295 |       261 |       265 |       254 |       251 |       223 |       203 |      9369 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       106 |       186 |       263 |       310 |       338 |       342 |      3783 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13152 |
|                    Δ                     |         0 |       -75 |      -155 |      -232 |      -279 |      -307 |      -311 |      9369 |
|              Improvement %               |         0 |        71 |        83 |        88 |        90 |        91 |        91 |      9369 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3783 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13152 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |      9369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9369 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3783 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13152 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |      9369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9369 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3783 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |      9369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |      9369 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3783 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13152 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |      9369 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |      9369 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8546 |      8577 |      8577 |      8577 |      8593 |      8618 |      8674 |      3783 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1955 |      1971 |      2236 |     13152 |
|                    Δ                     |     -6591 |     -6622 |     -6622 |     -6622 |     -6638 |     -6647 |     -6438 |      9369 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        74 |      9369 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3783 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13152 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      9369 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      9369 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10114 |     10314 |     10428 |     10568 |     10732 |     11362 |     11362 |        96 |
|                  jbird                   |      3270 |      3371 |      3412 |      3459 |      3535 |      3828 |      3943 |       291 |
|                    Δ                     |     -6844 |     -6943 |     -7016 |     -7109 |     -7197 |     -7534 |     -7419 |       195 |
|              Improvement %               |        68 |        67 |        67 |        67 |        67 |        66 |        65 |       195 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10108 |     10314 |     10428 |     10568 |     10732 |     11355 |     11355 |        96 |
|                  jbird                   |      3272 |      3373 |      3412 |      3457 |      3533 |      3836 |      3936 |       291 |
|                    Δ                     |     -6836 |     -6941 |     -7016 |     -7111 |     -7199 |     -7519 |     -7419 |       195 |
|              Improvement %               |        68 |        67 |        67 |        67 |        67 |        66 |        65 |       195 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        99 |        97 |        96 |        95 |        93 |        88 |        88 |        96 |
|                  jbird                   |       306 |       297 |       293 |       289 |       283 |       261 |       254 |       291 |
|                    Δ                     |       207 |       200 |       197 |       194 |       190 |       173 |       166 |       195 |
|              Improvement %               |       209 |       206 |       205 |       204 |       204 |       197 |       189 |       195 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       244 |       447 |       655 |       778 |       861 |       861 |        96 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       291 |
|                    Δ                     |        -3 |      -206 |      -409 |      -617 |      -740 |      -823 |      -823 |       195 |
|              Improvement %               |         8 |        84 |        91 |        94 |        95 |        96 |        96 |       195 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        96 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       195 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        96 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       195 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        96 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       195 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       195 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        96 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       291 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       195 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       195 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       317 |       317 |       317 |       317 |       317 |       321 |       321 |        96 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       291 |
|                    Δ                     |      -201 |      -201 |      -201 |      -200 |      -200 |      -204 |      -204 |       195 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        64 |        64 |       195 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        96 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       291 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       195 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       195 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        72 |        72 |        73 |        74 |        76 |        93 |       181 |     12956 |
|                  jbird                   |        20 |        20 |        20 |        21 |        21 |        28 |        53 |     41218 |
|                    Δ                     |       -52 |       -52 |       -53 |       -53 |       -55 |       -65 |      -128 |     28262 |
|              Improvement %               |        72 |        72 |        73 |        72 |        72 |        70 |        71 |     28262 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        74 |        74 |        75 |        78 |        92 |       182 |     12956 |
|                  jbird                   |        22 |        22 |        22 |        22 |        23 |        30 |        55 |     41218 |
|                    Δ                     |       -51 |       -52 |       -52 |       -53 |       -55 |       -62 |      -127 |     28262 |
|              Improvement %               |        70 |        70 |        70 |        71 |        71 |        67 |        70 |     28262 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        13 |        11 |         6 |     12956 |
|                  jbird                   |        50 |        49 |        49 |        49 |        47 |        36 |        19 |     41218 |
|                    Δ                     |        36 |        35 |        35 |        35 |        34 |        25 |        13 |     28262 |
|              Improvement %               |       257 |       250 |       250 |       250 |       262 |       227 |       217 |     28262 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        53 |        77 |       101 |       115 |       125 |       126 |     12956 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     41218 |
|                    Δ                     |         0 |       -22 |       -46 |       -70 |       -84 |       -94 |       -95 |     28262 |
|              Improvement %               |         0 |        42 |        60 |        69 |        73 |        75 |        75 |     28262 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12956 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41218 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     28262 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28262 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12956 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41218 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     28262 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28262 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12956 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     41218 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     28262 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     28262 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12956 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     41218 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     28262 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     28262 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1139 |      1140 |      1141 |      1148 |      1149 |      1162 |      1182 |     12956 |
|                  jbird                   |       556 |       557 |       557 |       557 |       557 |       567 |       593 |     41218 |
|                    Δ                     |      -583 |      -583 |      -584 |      -591 |      -592 |      -595 |      -589 |     28262 |
|              Improvement %               |        51 |        51 |        51 |        51 |        52 |        51 |        50 |     28262 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12956 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     41218 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     28262 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     28262 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       216 |       222 |       225 |       230 |       238 |       260 |       391 |      4329 |
|                  jbird                   |        54 |        56 |        57 |        58 |        60 |        73 |       184 |     16251 |
|                    Δ                     |      -162 |      -166 |      -168 |      -172 |      -178 |      -187 |      -207 |     11922 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        72 |        53 |     11922 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       223 |       226 |       231 |       240 |       258 |       392 |      4329 |
|                  jbird                   |        56 |        58 |        59 |        60 |        62 |        74 |       178 |     16251 |
|                    Δ                     |      -162 |      -165 |      -167 |      -171 |      -178 |      -184 |      -214 |     11922 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        71 |        55 |     11922 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4627 |      4519 |      4455 |      4359 |      4199 |      3851 |      2559 |      4329 |
|                  jbird                   |     18519 |     17791 |     17439 |     17151 |     16735 |     13679 |      5436 |     16251 |
|                    Δ                     |     13892 |     13272 |     12984 |     12792 |     12536 |      9828 |      2877 |     11922 |
|              Improvement %               |       300 |       294 |       291 |       293 |       299 |       255 |       112 |     11922 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       124 |       220 |       312 |       373 |       407 |       407 |      4329 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16251 |
|                    Δ                     |         0 |       -93 |      -189 |      -281 |      -342 |      -376 |      -376 |     11922 |
|              Improvement %               |         0 |        75 |        86 |        90 |        92 |        92 |        92 |     11922 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4329 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16251 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     11922 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11922 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4329 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16251 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     11922 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11922 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4329 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16251 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     11922 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     11922 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4329 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16251 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     11922 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     11922 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7022 |      7037 |      7037 |      7045 |      7053 |      7082 |      7177 |      4329 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1777 |     16251 |
|                    Δ                     |     -5460 |     -5474 |     -5474 |     -5482 |     -5490 |     -5504 |     -5400 |     11922 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        75 |     11922 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4329 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16251 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     11922 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     11922 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       327 |       335 |       338 |       344 |       357 |       385 |       440 |      2893 |
|                  jbird                   |        32 |        33 |        33 |        34 |        35 |        46 |        94 |     26856 |
|                    Δ                     |      -295 |      -302 |      -305 |      -310 |      -322 |      -339 |      -346 |     23963 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        79 |     23963 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       329 |       336 |       340 |       346 |       358 |       386 |       443 |      2893 |
|                  jbird                   |        34 |        35 |        35 |        35 |        37 |        48 |        98 |     26856 |
|                    Δ                     |      -295 |      -301 |      -305 |      -311 |      -321 |      -338 |      -345 |     23963 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        78 |     23963 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3056 |      2991 |      2955 |      2905 |      2803 |      2597 |      2275 |      2893 |
|                  jbird                   |     31579 |     30431 |     30191 |     29855 |     28335 |     21983 |     10619 |     26856 |
|                    Δ                     |     28523 |     27440 |     27236 |     26950 |     25532 |     19386 |      8344 |     23963 |
|              Improvement %               |       933 |       917 |       922 |       928 |       911 |       746 |       367 |     23963 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       122 |       214 |       306 |       361 |       394 |       394 |      2893 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26856 |
|                    Δ                     |         0 |       -91 |      -183 |      -275 |      -330 |      -363 |      -363 |     23963 |
|              Improvement %               |         0 |        75 |        86 |        90 |        91 |        92 |        92 |     23963 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2893 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26856 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     23963 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23963 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2893 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26856 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     23963 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23963 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2893 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26856 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     23963 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23963 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2893 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26856 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     23963 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     23963 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8687 |      8700 |      8708 |      8716 |      8733 |      8856 |      9105 |      2893 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       953 |      1017 |     26856 |
|                    Δ                     |     -7740 |     -7753 |     -7761 |     -7769 |     -7786 |     -7903 |     -8088 |     23963 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     23963 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2893 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26856 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     23963 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     23963 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67208 |     69375 |     70463 |     71871 |     74559 |     87551 |    115584 |     13358 |
|                  jbird                   |      7459 |      7667 |      7751 |      7795 |      7959 |     10423 |     42375 |     88576 |
|                    Δ                     |    -59749 |    -61708 |    -62712 |    -64076 |    -66600 |    -77128 |    -73209 |     75218 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        63 |     75218 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     68958 |     71103 |     72191 |     73599 |     76415 |     87615 |    113583 |     13358 |
|                  jbird                   |      9166 |      9423 |      9503 |      9583 |      9751 |     13007 |     44333 |     88576 |
|                    Δ                     |    -59792 |    -61680 |    -62688 |    -64016 |    -66664 |    -74608 |    -69250 |     75218 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        85 |        61 |     75218 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        14 |        13 |        11 |         9 |     13358 |
|                  jbird                   |       134 |       130 |       129 |       128 |       126 |        96 |        24 |     88576 |
|                    Δ                     |       119 |       116 |       115 |       114 |       113 |        85 |        15 |     75218 |
|              Improvement %               |       793 |       829 |       821 |       814 |       869 |       773 |       167 |     75218 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       245 |       460 |       678 |       807 |       882 |       894 |     13358 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     88576 |
|                    Δ                     |         0 |      -214 |      -429 |      -647 |      -776 |      -851 |      -863 |     75218 |
|              Improvement %               |         0 |        87 |        93 |        95 |        96 |        96 |        97 |     75218 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     13358 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88576 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     75218 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     75218 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     13358 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88576 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     75218 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     75218 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     13358 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     88576 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     75218 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     75218 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     13358 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     88576 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     75218 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     75218 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1855 |      1872 |      1880 |      1888 |      1897 |      1921 |      2077 |     13358 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       230 |     88576 |
|                    Δ                     |     -1650 |     -1667 |     -1675 |     -1683 |     -1692 |     -1711 |     -1847 |     75218 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     75218 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     13358 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     88576 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     75218 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     75218 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1749 |      1786 |      1800 |      1822 |      1852 |      1976 |      2087 |       551 |
|                  jbird                   |       624 |       633 |       642 |       656 |       674 |       733 |       830 |      1533 |
|                    Δ                     |     -1125 |     -1153 |     -1158 |     -1166 |     -1178 |     -1243 |     -1257 |       982 |
|              Improvement %               |        64 |        65 |        64 |        64 |        64 |        63 |        60 |       982 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1750 |      1788 |      1802 |      1822 |      1853 |      1968 |      2079 |       551 |
|                  jbird                   |       626 |       635 |       644 |       657 |       675 |       734 |       834 |      1533 |
|                    Δ                     |     -1124 |     -1153 |     -1158 |     -1165 |     -1178 |     -1234 |     -1245 |       982 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        63 |        60 |       982 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       572 |       560 |       556 |       549 |       540 |       506 |       479 |       551 |
|                  jbird                   |      1603 |      1580 |      1558 |      1524 |      1483 |      1365 |      1205 |      1533 |
|                    Δ                     |      1031 |      1020 |      1002 |       975 |       943 |       859 |       726 |       982 |
|              Improvement %               |       180 |       182 |       180 |       178 |       175 |       170 |       152 |       982 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       145 |       257 |       374 |       438 |       484 |       484 |       551 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1533 |
|                    Δ                     |         1 |      -113 |      -225 |      -341 |      -405 |      -451 |      -451 |       982 |
|              Improvement %               |        -3 |        78 |        88 |        91 |        92 |        93 |        93 |       982 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       551 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       982 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       982 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       551 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       982 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       982 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       551 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       982 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       982 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       551 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1533 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       982 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       982 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       551 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1533 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       982 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        62 |        62 |       982 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       551 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       982 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       982 |

<p>
</details>

