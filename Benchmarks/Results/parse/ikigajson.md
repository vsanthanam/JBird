
## Comparing results between 'ikigajson' and 'jbird'

```
Host 'vsanthanam-HK4PYT74LG' with 16 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 25.6.0: Mon Oct 12 00:39:48 PDT 2026; root:xnu-12377.161.15.701.48~2/RELEASE_ARM64_T6041
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2467 |      2621 |      2652 |      2693 |      2761 |      3260 |      3746 |       373 |
|                  jbird                   |      1030 |      1140 |      1150 |      1162 |      1174 |      1306 |      1489 |       861 |
|                    Δ                     |     -1437 |     -1481 |     -1502 |     -1531 |     -1587 |     -1954 |     -2257 |       488 |
|              Improvement %               |        58 |        57 |        57 |        57 |        57 |        60 |        60 |       488 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2474 |      2626 |      2658 |      2697 |      2767 |      3265 |      3757 |       373 |
|                  jbird                   |      1034 |      1145 |      1155 |      1166 |      1179 |      1311 |      1503 |       861 |
|                    Δ                     |     -1440 |     -1481 |     -1503 |     -1531 |     -1588 |     -1954 |     -2254 |       488 |
|              Improvement %               |        58 |        56 |        57 |        57 |        57 |        60 |        60 |       488 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       405 |       382 |       377 |       372 |       362 |       307 |       267 |       373 |
|                  jbird                   |       971 |       878 |       870 |       861 |       852 |       766 |       672 |       861 |
|                    Δ                     |       566 |       496 |       493 |       489 |       490 |       459 |       405 |       488 |
|              Improvement %               |       140 |       130 |       131 |       131 |       135 |       150 |       152 |       488 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        32 |        34 |        34 |        34 |        34 |        34 |        34 |       373 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       861 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       488 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       488 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       373 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       488 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       488 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       373 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       488 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       488 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       373 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       861 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       488 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       488 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       373 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       861 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       488 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       488 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        62 |        62 |        63 |        63 |        63 |        63 |        63 |       373 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        27 |       861 |
|                    Δ                     |       -36 |       -36 |       -37 |       -37 |       -37 |       -37 |       -36 |       488 |
|              Improvement %               |        58 |        58 |        59 |        59 |        59 |        59 |        57 |       488 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       373 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       861 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       488 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       488 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2452 |      2685 |      2722 |      2775 |      2828 |      2900 |      9077 |       363 |
|                  jbird                   |      1110 |      1239 |      1248 |      1256 |      1270 |      1331 |      1377 |       796 |
|                    Δ                     |     -1342 |     -1446 |     -1474 |     -1519 |     -1558 |     -1569 |     -7700 |       433 |
|              Improvement %               |        55 |        54 |        54 |        55 |        55 |        54 |        85 |       433 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2456 |      2689 |      2728 |      2781 |      2832 |      2898 |      2930 |       363 |
|                  jbird                   |      1114 |      1244 |      1252 |      1262 |      1275 |      1335 |      1381 |       796 |
|                    Δ                     |     -1342 |     -1445 |     -1476 |     -1519 |     -1557 |     -1563 |     -1549 |       433 |
|              Improvement %               |        55 |        54 |        54 |        55 |        55 |        54 |        53 |       433 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       408 |       373 |       368 |       360 |       354 |       345 |       110 |       363 |
|                  jbird                   |       901 |       807 |       802 |       796 |       788 |       751 |       726 |       796 |
|                    Δ                     |       493 |       434 |       434 |       436 |       434 |       406 |       616 |       433 |
|              Improvement %               |       121 |       116 |       118 |       121 |       123 |       118 |       560 |       433 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       363 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       796 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       433 |
|              Improvement %               |        -6 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       433 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       363 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       363 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       433 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       363 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       796 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       433 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       433 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |      2599 |       363 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       796 |
|                    Δ                     |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       -49 |       433 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       433 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        63 |        63 |        63 |        63 |        64 |        64 |        64 |       363 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       796 |
|                    Δ                     |       -36 |       -36 |       -36 |       -36 |       -37 |       -37 |       -36 |       433 |
|              Improvement %               |        57 |        57 |        57 |        57 |        58 |        58 |        56 |       433 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       363 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       796 |
|                    Δ                     |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |     10521 |       433 |
|              Improvement %               |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |    -95645 |       433 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       590 |       647 |       656 |       664 |       689 |       769 |      6930 |      1489 |
|                  jbird                   |       261 |       288 |       291 |       295 |       299 |       315 |       396 |      3345 |
|                    Δ                     |      -329 |      -359 |      -365 |      -369 |      -390 |      -454 |     -6534 |      1856 |
|              Improvement %               |        56 |        55 |        56 |        56 |        57 |        59 |        94 |      1856 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       594 |       650 |       659 |       668 |       693 |       777 |       808 |      1489 |
|                  jbird                   |       264 |       292 |       295 |       299 |       304 |       319 |       386 |      3345 |
|                    Δ                     |      -330 |      -358 |      -364 |      -369 |      -389 |      -458 |      -422 |      1856 |
|              Improvement %               |        56 |        55 |        55 |        55 |        56 |        59 |        52 |      1856 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1695 |      1547 |      1526 |      1507 |      1452 |      1301 |       144 |      1489 |
|                  jbird                   |      3834 |      3479 |      3437 |      3395 |      3345 |      3181 |      2523 |      3345 |
|                    Δ                     |      2139 |      1932 |      1911 |      1888 |      1893 |      1880 |      2379 |      1856 |
|              Improvement %               |       126 |       125 |       125 |       125 |       130 |       145 |      1652 |      1856 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      1489 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3345 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1856 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      1856 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1489 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1856 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1856 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1489 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1856 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1856 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1489 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3345 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1856 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1856 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      1489 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3345 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1856 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1856 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     15637 |     15639 |     15639 |     15647 |     15671 |     15712 |     16302 |      1489 |
|                  jbird                   |      6531 |      6537 |      6537 |      6537 |      6545 |      6590 |      6849 |      3345 |
|                    Δ                     |     -9106 |     -9102 |     -9102 |     -9110 |     -9126 |     -9122 |     -9453 |      1856 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1856 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1489 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3345 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1856 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1856 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       608 |       671 |       678 |       690 |       701 |       732 |       775 |      1453 |
|                  jbird                   |       279 |       309 |       313 |       317 |       321 |       337 |       381 |      3119 |
|                    Δ                     |      -329 |      -362 |      -365 |      -373 |      -380 |      -395 |      -394 |      1666 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        54 |        51 |      1666 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       611 |       675 |       682 |       695 |       706 |       736 |       779 |      1453 |
|                  jbird                   |       282 |       313 |       317 |       321 |       326 |       342 |       376 |      3119 |
|                    Δ                     |      -329 |      -362 |      -365 |      -374 |      -380 |      -394 |      -403 |      1666 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        54 |        52 |      1666 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1645 |      1491 |      1476 |      1449 |      1427 |      1367 |      1291 |      1453 |
|                  jbird                   |      3590 |      3237 |      3199 |      3161 |      3115 |      2969 |      2626 |      3119 |
|                    Δ                     |      1945 |      1746 |      1723 |      1712 |      1688 |      1602 |      1335 |      1666 |
|              Improvement %               |       118 |       117 |       117 |       118 |       118 |       117 |       103 |      1666 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      1453 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3119 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      1666 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      1666 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1453 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3119 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1666 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1453 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3119 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1666 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1453 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3119 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1666 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1666 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       633 |       633 |       633 |       633 |       633 |       633 |       633 |      1453 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3119 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1666 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1666 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     15865 |     15868 |     15868 |     15868 |     15876 |     15909 |     16598 |      1453 |
|                  jbird                   |      6846 |      6849 |      6853 |      6853 |      6861 |      6902 |      7163 |      3119 |
|                    Δ                     |     -9019 |     -9019 |     -9015 |     -9015 |     -9015 |     -9007 |     -9435 |      1666 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        57 |        57 |      1666 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1453 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3119 |
|                    Δ                     |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      2637 |      1666 |
|              Improvement %               |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |    -29300 |      1666 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1182 |      1312 |      1320 |      1329 |      1342 |      1390 |      1462 |       753 |
|                  jbird                   |       521 |       578 |       585 |       595 |       616 |       665 |       743 |      1674 |
|                    Δ                     |      -661 |      -734 |      -735 |      -734 |      -726 |      -725 |      -719 |       921 |
|              Improvement %               |        56 |        56 |        56 |        55 |        54 |        52 |        49 |       921 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1185 |      1316 |      1324 |      1334 |      1348 |      1394 |      1471 |       753 |
|                  jbird                   |       524 |       582 |       589 |       599 |       621 |       668 |       747 |      1674 |
|                    Δ                     |      -661 |      -734 |      -735 |      -735 |      -727 |      -726 |      -724 |       921 |
|              Improvement %               |        56 |        56 |        56 |        55 |        54 |        52 |        49 |       921 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       846 |       762 |       758 |       753 |       745 |       720 |       684 |       753 |
|                  jbird                   |      1920 |      1731 |      1710 |      1682 |      1624 |      1504 |      1346 |      1674 |
|                    Δ                     |      1074 |       969 |       952 |       929 |       879 |       784 |       662 |       921 |
|              Improvement %               |       127 |       127 |       126 |       123 |       118 |       109 |        97 |       921 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |       753 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1674 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       921 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       921 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       753 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       921 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       921 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       753 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       921 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       921 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       753 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1674 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       921 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       921 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |       753 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1674 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       921 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       921 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        31 |        31 |        31 |        32 |       753 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      1674 |
|                    Δ                     |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       921 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        56 |       921 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       753 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1674 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       921 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       921 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1210 |      1341 |      1352 |      1362 |      1375 |      1420 |      1487 |       736 |
|                  jbird                   |       568 |       627 |       632 |       638 |       646 |       671 |       749 |      1562 |
|                    Δ                     |      -642 |      -714 |      -720 |      -724 |      -729 |      -749 |      -738 |       826 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        50 |       826 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1215 |      1346 |      1356 |      1367 |      1379 |      1423 |      1490 |       736 |
|                  jbird                   |       571 |       631 |       635 |       642 |       651 |       677 |       744 |      1562 |
|                    Δ                     |      -644 |      -715 |      -721 |      -725 |      -728 |      -746 |      -746 |       826 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        52 |        50 |       826 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       826 |       746 |       740 |       734 |       728 |       704 |       673 |       736 |
|                  jbird                   |      1762 |      1596 |      1584 |      1569 |      1549 |      1490 |      1335 |      1562 |
|                    Δ                     |       936 |       850 |       844 |       835 |       821 |       786 |       662 |       826 |
|              Improvement %               |       113 |       114 |       114 |       114 |       113 |       112 |        98 |       826 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |       736 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1562 |
|                    Δ                     |         1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       826 |
|              Improvement %               |        -3 |         3 |         3 |         3 |         3 |         3 |         3 |       826 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1562 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       826 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       826 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1562 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       826 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       826 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       736 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1562 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       826 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       826 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |      1288 |       736 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1562 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       826 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       826 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       736 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1562 |
|                    Δ                     |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       826 |
|              Improvement %               |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       826 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       736 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1562 |
|                    Δ                     |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |      5265 |       826 |
|              Improvement %               |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |    -52650 |       826 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12555 |     13042 |     13115 |     13214 |     13287 |     13446 |     13446 |        77 |
|                  jbird                   |      5364 |      5743 |      5788 |      5833 |      5874 |      6009 |      6027 |       173 |
|                    Δ                     |     -7191 |     -7299 |     -7327 |     -7381 |     -7413 |     -7437 |     -7419 |        96 |
|              Improvement %               |        57 |        56 |        56 |        56 |        56 |        55 |        55 |        96 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12556 |     13050 |     13132 |     13230 |     13296 |     13460 |     13460 |        77 |
|                  jbird                   |      5368 |      5751 |      5796 |      5837 |      5878 |      6021 |      6031 |       173 |
|                    Δ                     |     -7188 |     -7299 |     -7336 |     -7393 |     -7418 |     -7439 |     -7429 |        96 |
|              Improvement %               |        57 |        56 |        56 |        56 |        56 |        55 |        55 |        96 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        80 |        77 |        76 |        76 |        75 |        74 |        74 |        77 |
|                  jbird                   |       186 |       174 |       173 |       172 |       170 |       166 |       166 |       173 |
|                    Δ                     |       106 |        97 |        97 |        96 |        95 |        92 |        92 |        96 |
|              Improvement %               |       132 |       126 |       128 |       126 |       127 |       124 |       124 |        96 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        38 |        40 |        40 |        40 |        40 |        40 |        40 |        77 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       173 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         5 |         5 |        96 |
|              Improvement %               |       -16 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |        96 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        96 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        96 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        77 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        96 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        96 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        77 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       173 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        96 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        96 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |        77 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       173 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        96 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        96 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       312 |       312 |       312 |       312 |       312 |       313 |       313 |        77 |
|                  jbird                   |       130 |       130 |       130 |       130 |       130 |       131 |       132 |       173 |
|                    Δ                     |      -182 |      -182 |      -182 |      -182 |      -182 |      -182 |      -181 |        96 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |        96 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        77 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       173 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        96 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        96 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12956 |     13484 |     13550 |     13672 |     13771 |     14235 |     14235 |        74 |
|                  jbird                   |      5888 |      6181 |      6218 |      6263 |      6312 |      6443 |      6489 |       161 |
|                    Δ                     |     -7068 |     -7303 |     -7332 |     -7409 |     -7459 |     -7792 |     -7746 |        87 |
|              Improvement %               |        55 |        54 |        54 |        54 |        54 |        55 |        54 |        87 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     12959 |     13500 |     13566 |     13689 |     13787 |     14267 |     14267 |        74 |
|                  jbird                   |      5893 |      6185 |      6226 |      6271 |      6316 |      6451 |      6504 |       161 |
|                    Δ                     |     -7066 |     -7315 |     -7340 |     -7418 |     -7471 |     -7816 |     -7763 |        87 |
|              Improvement %               |        55 |        54 |        54 |        54 |        54 |        55 |        54 |        87 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        77 |        74 |        74 |        73 |        73 |        70 |        70 |        74 |
|                  jbird                   |       170 |       162 |       161 |       160 |       158 |       155 |       154 |       161 |
|                    Δ                     |        93 |        88 |        87 |        87 |        85 |        85 |        84 |        87 |
|              Improvement %               |       121 |       119 |       118 |       119 |       116 |       121 |       120 |        87 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        40 |        41 |        41 |        41 |        41 |        41 |        41 |        74 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       161 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |        87 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        87 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        74 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        74 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        74 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       161 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        87 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        87 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        15 |        15 |        15 |        15 |        15 |        15 |        74 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       161 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        87 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        87 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       317 |       317 |       317 |       317 |       317 |       318 |       318 |        74 |
|                  jbird                   |       136 |       136 |       136 |       136 |       136 |       137 |       137 |       161 |
|                    Δ                     |      -181 |      -181 |      -181 |      -181 |      -181 |      -181 |      -181 |        87 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        57 |        57 |        87 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        74 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       161 |
|                    Δ                     |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |     52569 |        87 |
|              Improvement %               |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |   -404377 |        87 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       150 |       163 |       168 |       169 |       173 |       185 |       210 |      5752 |
|                  jbird                   |        66 |        74 |        75 |        76 |        78 |        88 |       131 |     12126 |
|                    Δ                     |       -84 |       -89 |       -93 |       -93 |       -95 |       -97 |       -79 |      6374 |
|              Improvement %               |        56 |        55 |        55 |        55 |        55 |        52 |        38 |      6374 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       153 |       166 |       171 |       173 |       177 |       190 |       215 |      5752 |
|                  jbird                   |        70 |        78 |        79 |        80 |        82 |        93 |       136 |     12126 |
|                    Δ                     |       -83 |       -88 |       -92 |       -93 |       -95 |       -97 |       -79 |      6374 |
|              Improvement %               |        54 |        53 |        54 |        54 |        54 |        51 |        37 |      6374 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6689 |      6147 |      5971 |      5915 |      5779 |      5411 |      4759 |      5752 |
|                  jbird                   |     15038 |     13471 |     13311 |     13143 |     12807 |     11327 |      7641 |     12126 |
|                    Δ                     |      8349 |      7324 |      7340 |      7228 |      7028 |      5916 |      2882 |      6374 |
|              Improvement %               |       125 |       119 |       123 |       122 |       122 |       109 |        61 |      6374 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      5752 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     12126 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      6374 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      6374 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5752 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12126 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6374 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6374 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5752 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12126 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6374 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6374 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5752 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     12126 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6374 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6374 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5752 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     12126 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      6374 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      6374 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3900 |      3901 |      3901 |      3901 |      3901 |      3932 |      4111 |      5752 |
|                  jbird                   |      1653 |      1660 |      1661 |      1661 |      1661 |      1691 |      1779 |     12126 |
|                    Δ                     |     -2247 |     -2241 |     -2240 |     -2240 |     -2240 |     -2241 |     -2332 |      6374 |
|              Improvement %               |        58 |        57 |        57 |        57 |        57 |        57 |        57 |      6374 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5752 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     12126 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      6374 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      6374 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       153 |       166 |       171 |       173 |       177 |       193 |       211 |      5633 |
|                  jbird                   |        72 |        81 |        82 |        82 |        84 |        94 |       115 |     11267 |
|                    Δ                     |       -81 |       -85 |       -89 |       -91 |       -93 |       -99 |       -96 |      5634 |
|              Improvement %               |        53 |        51 |        52 |        53 |        53 |        51 |        45 |      5634 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       157 |       169 |       175 |       177 |       181 |       198 |       215 |      5633 |
|                  jbird                   |        76 |        85 |        86 |        86 |        88 |        98 |       120 |     11267 |
|                    Δ                     |       -81 |       -84 |       -89 |       -91 |       -93 |      -100 |       -95 |      5634 |
|              Improvement %               |        52 |        50 |        51 |        51 |        51 |        51 |        44 |      5634 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      6522 |      6043 |      5859 |      5779 |      5659 |      5175 |      4736 |      5633 |
|                  jbird                   |     13817 |     12343 |     12239 |     12159 |     11887 |     10639 |      8708 |     11267 |
|                    Δ                     |      7295 |      6300 |      6380 |      6380 |      6228 |      5464 |      3972 |      5634 |
|              Improvement %               |       112 |       104 |       109 |       110 |       110 |       106 |        84 |      5634 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      5633 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     11267 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      5634 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      5634 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5633 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11267 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5634 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5634 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5633 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11267 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5634 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5634 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5633 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     11267 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5634 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5634 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      5633 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     11267 |
|                    Δ                     |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      5634 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      5634 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      3957 |      3959 |      3959 |      3959 |      3959 |      3987 |      4002 |      5633 |
|                  jbird                   |      1737 |      1738 |      1739 |      1739 |      1741 |      1768 |      1843 |     11267 |
|                    Δ                     |     -2220 |     -2221 |     -2220 |     -2220 |     -2218 |     -2219 |     -2159 |      5634 |
|              Improvement %               |        56 |        56 |        56 |        56 |        56 |        56 |        54 |      5634 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      5633 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     11267 |
|                    Δ                     |       663 |       663 |       663 |       663 |       663 |       663 |       663 |      5634 |
|              Improvement %               |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |     -9471 |      5634 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       583 |       637 |       644 |       651 |       662 |       688 |       755 |      1532 |
|                  jbird                   |        77 |        86 |        89 |        96 |       100 |       109 |       135 |     10269 |
|                    Δ                     |      -506 |      -551 |      -555 |      -555 |      -562 |      -579 |      -620 |      8737 |
|              Improvement %               |        87 |        86 |        86 |        85 |        85 |        84 |        82 |      8737 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       587 |       642 |       647 |       656 |       667 |       697 |       750 |      1532 |
|                  jbird                   |        80 |        90 |        93 |       100 |       103 |       114 |       141 |     10269 |
|                    Δ                     |      -507 |      -552 |      -554 |      -556 |      -564 |      -583 |      -609 |      8737 |
|              Improvement %               |        86 |        86 |        86 |        85 |        85 |        84 |        81 |      8737 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1714 |      1569 |      1555 |      1537 |      1511 |      1454 |      1325 |      1532 |
|                  jbird                   |     13029 |     11655 |     11207 |     10423 |     10047 |      9207 |      7394 |     10269 |
|                    Δ                     |     11315 |     10086 |      9652 |      8886 |      8536 |      7753 |      6069 |      8737 |
|              Improvement %               |       660 |       643 |       621 |       578 |       565 |       533 |       458 |      8737 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1532 |
|                  jbird                   |        30 |        32 |        32 |        32 |        32 |        32 |        32 |     10269 |
|                    Δ                     |        -1 |         1 |         1 |         1 |         1 |         1 |         1 |      8737 |
|              Improvement %               |         3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      8737 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10269 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8737 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8737 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10269 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8737 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8737 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1532 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10269 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |      8737 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |      8737 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       436 |       436 |       436 |       436 |       436 |       436 |       436 |      1532 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     10269 |
|                    Δ                     |       591 |       591 |       591 |       591 |       591 |       591 |       591 |      8737 |
|              Improvement %               |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      -136 |      8737 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     16844 |     16859 |     16859 |     16859 |     16859 |     16892 |     17540 |      1532 |
|                  jbird                   |      1945 |      1946 |      1946 |      1946 |      1946 |      1955 |      2207 |     10269 |
|                    Δ                     |    -14899 |    -14913 |    -14913 |    -14913 |    -14913 |    -14937 |    -15333 |      8737 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |      8737 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      1532 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10269 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |      8737 |
|              Improvement %               |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |      8737 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13031 |     13509 |     13582 |     13648 |     13722 |     13898 |     13898 |        74 |
|                  jbird                   |      4118 |      4329 |      4370 |      4411 |      4465 |      4534 |      4543 |       229 |
|                    Δ                     |     -8913 |     -9180 |     -9212 |     -9237 |     -9257 |     -9364 |     -9355 |       155 |
|              Improvement %               |        68 |        68 |        68 |        68 |        67 |        67 |        67 |       155 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     13033 |     13517 |     13591 |     13664 |     13738 |     13910 |     13910 |        74 |
|                  jbird                   |      4112 |      4338 |      4379 |      4420 |      4469 |      4538 |      4554 |       229 |
|                    Δ                     |     -8921 |     -9179 |     -9212 |     -9244 |     -9269 |     -9372 |     -9356 |       155 |
|              Improvement %               |        68 |        68 |        68 |        68 |        67 |        67 |        67 |       155 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        77 |        74 |        74 |        73 |        73 |        72 |        72 |        74 |
|                  jbird                   |       243 |       231 |       229 |       227 |       224 |       221 |       220 |       229 |
|                    Δ                     |       166 |       157 |       155 |       154 |       151 |       149 |       148 |       155 |
|              Improvement %               |       216 |       212 |       209 |       211 |       207 |       207 |       206 |       155 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        37 |        38 |        38 |        38 |        38 |        38 |        38 |        74 |
|                  jbird                   |        37 |        38 |        38 |        38 |        38 |        38 |        38 |       229 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       155 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       155 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        74 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       155 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       155 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        74 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       155 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       155 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        74 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       229 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       155 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       155 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |     10463 |        74 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       229 |
|                    Δ                     |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |     -3864 |       155 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       155 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       345 |       345 |       345 |       345 |       345 |       346 |       346 |        74 |
|                  jbird                   |       119 |       119 |       119 |       119 |       119 |       119 |       120 |       229 |
|                    Δ                     |      -226 |      -226 |      -226 |      -226 |      -226 |      -227 |      -226 |       155 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        65 |       155 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        13 |        13 |        13 |        13 |        13 |        13 |        13 |        74 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       229 |
|                    Δ                     |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |     56066 |       155 |
|              Improvement %               |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |   -431277 |       155 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        42 |        48 |        49 |        50 |        53 |        59 |        80 |     17920 |
|                  jbird                   |        23 |        26 |        26 |        27 |        27 |        33 |        97 |     29946 |
|                    Δ                     |       -19 |       -22 |       -23 |       -23 |       -26 |       -26 |        17 |     12026 |
|              Improvement %               |        45 |        46 |        47 |        46 |        49 |        44 |       -21 |     12026 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        46 |        51 |        53 |        54 |        56 |        63 |        75 |     17920 |
|                  jbird                   |        26 |        30 |        30 |        30 |        31 |        38 |        93 |     29946 |
|                    Δ                     |       -20 |       -21 |       -23 |       -24 |       -25 |       -25 |        18 |     12026 |
|              Improvement %               |        43 |        41 |        43 |        44 |        45 |        40 |       -24 |     12026 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        24 |        21 |        21 |        20 |        19 |        17 |        13 |     17920 |
|                  jbird                   |        43 |        38 |        38 |        38 |        37 |        31 |        10 |     29946 |
|                    Δ                     |        19 |        17 |        17 |        18 |        18 |        14 |        -3 |     12026 |
|              Improvement %               |        79 |        81 |        81 |        90 |        95 |        82 |       -23 |     12026 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     17920 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     29946 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |     12026 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |     12026 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17920 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29946 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12026 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12026 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17920 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29946 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12026 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12026 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     17920 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     29946 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     12026 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     12026 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       135 |       135 |       135 |       135 |       135 |       135 |       135 |     17920 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     29946 |
|                    Δ                     |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |     12026 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        53 |     12026 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1288 |      1299 |      1299 |      1299 |      1299 |      1307 |      1369 |     17920 |
|                  jbird                   |       552 |       566 |       566 |       566 |       566 |       577 |       610 |     29946 |
|                    Δ                     |      -736 |      -733 |      -733 |      -733 |      -733 |      -730 |      -759 |     12026 |
|              Improvement %               |        57 |        56 |        56 |        56 |        56 |        56 |        55 |     12026 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     17920 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     29946 |
|                    Δ                     |       166 |       166 |       166 |       166 |       166 |       166 |       166 |     12026 |
|              Improvement %               |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     -4150 |     12026 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       389 |       428 |       434 |       440 |       447 |       469 |       503 |      2264 |
|                  jbird                   |        61 |        67 |        71 |        72 |        74 |        83 |       109 |     13033 |
|                    Δ                     |      -328 |      -361 |      -363 |      -368 |      -373 |      -386 |      -394 |     10769 |
|              Improvement %               |        84 |        84 |        84 |        84 |        83 |        82 |        78 |     10769 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       392 |       432 |       438 |       444 |       451 |       473 |       506 |      2264 |
|                  jbird                   |        65 |        70 |        74 |        76 |        78 |        87 |       141 |     13033 |
|                    Δ                     |      -327 |      -362 |      -364 |      -368 |      -373 |      -386 |      -365 |     10769 |
|              Improvement %               |        83 |        84 |        83 |        83 |        83 |        82 |        72 |     10769 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      2573 |      2337 |      2307 |      2273 |      2239 |      2135 |      1989 |      2264 |
|                  jbird                   |     16338 |     15007 |     14191 |     13855 |     13535 |     12111 |      9210 |     13033 |
|                    Δ                     |     13765 |     12670 |     11884 |     11582 |     11296 |      9976 |      7221 |     10769 |
|              Improvement %               |       535 |       542 |       515 |       510 |       505 |       467 |       363 |     10769 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      2264 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13033 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |     10769 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |     10769 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2264 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13033 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10769 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10769 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2264 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13033 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10769 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10769 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      2264 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     13033 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10769 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     10769 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       305 |       305 |       305 |       305 |       305 |       305 |       305 |      2264 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     13033 |
|                    Δ                     |       226 |       226 |       226 |       226 |       226 |       226 |       226 |     10769 |
|              Improvement %               |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |       -74 |     10769 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     10345 |     10346 |     10346 |     10346 |     10355 |     10379 |     10765 |      2264 |
|                  jbird                   |      1556 |      1556 |      1556 |      1556 |      1556 |      1564 |      1739 |     13033 |
|                    Δ                     |     -8789 |     -8790 |     -8790 |     -8790 |     -8799 |     -8815 |     -9026 |     10769 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        84 |     10769 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      2264 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     13033 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10769 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |     10769 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       212 |       229 |       235 |       239 |       242 |       259 |       284 |      4143 |
|                  jbird                   |        38 |        41 |        43 |        44 |        46 |        53 |       115 |     20101 |
|                    Δ                     |      -174 |      -188 |      -192 |      -195 |      -196 |      -206 |      -169 |     15958 |
|              Improvement %               |        82 |        82 |        82 |        82 |        81 |        80 |        60 |     15958 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       215 |       233 |       238 |       242 |       246 |       263 |       288 |      4143 |
|                  jbird                   |        41 |        44 |        47 |        48 |        50 |        58 |       119 |     20101 |
|                    Δ                     |      -174 |      -189 |      -191 |      -194 |      -196 |      -205 |      -169 |     15958 |
|              Improvement %               |        81 |        81 |        80 |        80 |        80 |        78 |        59 |     15958 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      4725 |      4371 |      4263 |      4195 |      4135 |      3857 |      3521 |      4143 |
|                  jbird                   |     26432 |     24591 |     23199 |     22607 |     21903 |     18767 |      8664 |     20101 |
|                    Δ                     |     21707 |     20220 |     18936 |     18412 |     17768 |     14910 |      5143 |     15958 |
|              Improvement %               |       459 |       463 |       444 |       439 |       430 |       387 |       146 |     15958 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4143 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     20101 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |     15958 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |     15958 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4143 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15958 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15958 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4143 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15958 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15958 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      4143 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     20101 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     15958 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     15958 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       141 |       141 |       141 |       141 |       141 |       141 |       141 |      4143 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     20101 |
|                    Δ                     |       123 |       123 |       123 |       123 |       123 |       123 |       123 |     15958 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |     15958 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      5302 |      5304 |      5304 |      5304 |      5304 |      5333 |      5547 |      4143 |
|                  jbird                   |       932 |       945 |       945 |       945 |       945 |       950 |      1015 |     20101 |
|                    Δ                     |     -4370 |     -4359 |     -4359 |     -4359 |     -4359 |     -4383 |     -4532 |     15958 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        82 |     15958 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      4143 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     20101 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     15958 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |     15958 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |     11666 |     13127 |     13375 |     13543 |     13711 |     16927 |     41333 |     49742 |
|                  jbird                   |      8708 |      9879 |      9959 |     10047 |     10215 |     12503 |     33875 |     59780 |
|                    Δ                     |     -2958 |     -3248 |     -3416 |     -3496 |     -3496 |     -4424 |     -7458 |     10038 |
|              Improvement %               |        25 |        25 |        26 |        26 |        25 |        26 |        18 |     10038 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        15 |        17 |        17 |        17 |        17 |        22 |        42 |     49742 |
|                  jbird                   |        12 |        14 |        14 |        14 |        14 |        17 |        36 |     59780 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -5 |        -6 |     10038 |
|              Improvement %               |        20 |        18 |        18 |        18 |        18 |        23 |        14 |     10038 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        86 |        76 |        75 |        74 |        73 |        59 |        24 |     49742 |
|                  jbird                   |       115 |       101 |       100 |       100 |        98 |        80 |        30 |     59780 |
|                    Δ                     |        29 |        25 |        25 |        26 |        25 |        21 |         6 |     10038 |
|              Improvement %               |        34 |        33 |        33 |        35 |        34 |        36 |        25 |     10038 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     49742 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     59780 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10038 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     49742 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59780 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10038 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     49742 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59780 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10038 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     49742 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     59780 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10038 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     10038 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     49742 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     59780 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     10038 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     10038 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       269 |       282 |       282 |       282 |       282 |       282 |       317 |     49742 |
|                  jbird                   |       195 |       208 |       208 |       208 |       208 |       212 |       246 |     59780 |
|                    Δ                     |       -74 |       -74 |       -74 |       -74 |       -74 |       -70 |       -71 |     10038 |
|              Improvement %               |        28 |        26 |        26 |        26 |        26 |        25 |        22 |     10038 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     49742 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     59780 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10038 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     10038 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1945 |      2105 |      2118 |      2136 |      2152 |      2208 |      2327 |       471 |
|                  jbird                   |       720 |       788 |       795 |       802 |       812 |       841 |       889 |      1245 |
|                    Δ                     |     -1225 |     -1317 |     -1323 |     -1334 |     -1340 |     -1367 |     -1438 |       774 |
|              Improvement %               |        63 |        63 |        62 |        62 |        62 |        62 |        62 |       774 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1949 |      2111 |      2122 |      2140 |      2161 |      2212 |      2340 |       471 |
|                  jbird                   |       724 |       792 |       799 |       806 |       817 |       842 |       893 |      1245 |
|                    Δ                     |     -1225 |     -1319 |     -1323 |     -1334 |     -1344 |     -1370 |     -1447 |       774 |
|              Improvement %               |        63 |        62 |        62 |        62 |        62 |        62 |        62 |       774 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |       514 |       475 |       472 |       469 |       465 |       453 |       430 |       471 |
|                  jbird                   |      1388 |      1269 |      1259 |      1248 |      1233 |      1190 |      1125 |      1245 |
|                    Δ                     |       874 |       794 |       787 |       779 |       768 |       737 |       695 |       774 |
|              Improvement %               |       170 |       167 |       167 |       166 |       165 |       163 |       162 |       774 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        31 |        34 |        34 |        34 |        34 |        34 |        34 |       471 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      1245 |
|                    Δ                     |         1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       774 |
|              Improvement %               |        -3 |         3 |         3 |         3 |         3 |         3 |         3 |       774 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       471 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       774 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       774 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       471 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       774 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       774 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       471 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1245 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       774 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       774 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |      1812 |       471 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1245 |
|                    Δ                     |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |      -493 |       774 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       774 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        47 |        47 |        47 |        47 |        47 |        47 |        48 |       471 |
|                  jbird                   |        16 |        16 |        17 |        17 |        17 |        17 |        17 |      1245 |
|                    Δ                     |       -31 |       -31 |       -30 |       -30 |       -30 |       -30 |       -31 |       774 |
|              Improvement %               |        66 |        66 |        64 |        64 |        64 |        64 |        65 |       774 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                ikigajson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       471 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1245 |
|                    Δ                     |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |      4037 |       774 |
|              Improvement %               |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |    -40370 |       774 |

<p>
</details>

