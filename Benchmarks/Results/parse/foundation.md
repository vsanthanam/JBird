
## Comparing results between 'foundation' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2389 |      2433 |      2460 |      2497 |      2533 |      2671 |      2824 |       404 |
|                  jbird                   |       884 |       908 |       923 |       942 |       962 |      1248 |      6754 |      1053 |
|                    Δ                     |     -1505 |     -1525 |     -1537 |     -1555 |     -1571 |     -1423 |      3930 |       649 |
|              Improvement %               |        63 |        63 |        62 |        62 |        62 |        53 |      -139 |       649 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2393 |      2433 |      2458 |      2499 |      2531 |      2671 |      2818 |       404 |
|                  jbird                   |       886 |       910 |       925 |       943 |       961 |      1249 |      1433 |      1053 |
|                    Δ                     |     -1507 |     -1523 |     -1533 |     -1556 |     -1570 |     -1422 |     -1385 |       649 |
|              Improvement %               |        63 |        63 |        62 |        62 |        62 |        53 |        49 |       649 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       419 |       411 |       407 |       401 |       395 |       375 |       354 |       404 |
|                  jbird                   |      1131 |      1101 |      1083 |      1062 |      1040 |       801 |       148 |      1053 |
|                    Δ                     |       712 |       690 |       676 |       661 |       645 |       426 |      -206 |       649 |
|              Improvement %               |       170 |       168 |       166 |       165 |       163 |       114 |       -58 |       649 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       209 |       377 |       560 |       664 |       727 |       735 |       404 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1053 |
|                    Δ                     |         1 |      -175 |      -343 |      -526 |      -630 |      -693 |      -701 |       649 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |       649 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       404 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       649 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       649 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       404 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       649 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       649 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       404 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1053 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       649 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       649 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       404 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1053 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       649 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       649 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       404 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1053 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       649 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       649 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       404 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1053 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       649 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       649 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2426 |      2486 |      2517 |      2556 |      2601 |      2755 |      2865 |       395 |
|                  jbird                   |       971 |      1001 |      1020 |      1037 |      1054 |      1107 |      6822 |       969 |
|                    Δ                     |     -1455 |     -1485 |     -1497 |     -1519 |     -1547 |     -1648 |      3957 |       574 |
|              Improvement %               |        60 |        60 |        59 |        59 |        59 |        60 |      -138 |       574 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2428 |      2488 |      2517 |      2556 |      2601 |      2757 |      2868 |       395 |
|                  jbird                   |       973 |      1003 |      1022 |      1038 |      1053 |      1107 |      1211 |       969 |
|                    Δ                     |     -1455 |     -1485 |     -1495 |     -1518 |     -1548 |     -1650 |     -1657 |       574 |
|              Improvement %               |        60 |        60 |        59 |        59 |        60 |        60 |        58 |       574 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       412 |       402 |       398 |       392 |       385 |       363 |       349 |       395 |
|                  jbird                   |      1030 |       999 |       980 |       964 |       949 |       904 |       147 |       969 |
|                    Δ                     |       618 |       597 |       582 |       572 |       564 |       541 |      -202 |       574 |
|              Improvement %               |       150 |       149 |       146 |       146 |       146 |       149 |       -58 |       574 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       202 |       376 |       544 |       645 |       710 |       719 |       395 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       969 |
|                    Δ                     |         1 |      -168 |      -342 |      -510 |      -611 |      -676 |      -685 |       574 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       574 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       574 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       574 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       574 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       574 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       395 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       969 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       574 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       574 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       395 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       969 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       574 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       574 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        67 |       395 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       969 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -39 |       574 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        58 |       574 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       395 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       969 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       574 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       574 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       593 |       609 |       619 |       633 |       648 |       686 |       826 |      1594 |
|                  jbird                   |       224 |       230 |       234 |       239 |       245 |       266 |       407 |      4159 |
|                    Δ                     |      -369 |      -379 |      -385 |      -394 |      -403 |      -420 |      -419 |      2565 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        61 |        51 |      2565 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       595 |       611 |       621 |       635 |       649 |       689 |       820 |      1594 |
|                  jbird                   |       225 |       231 |       236 |       241 |       247 |       263 |       409 |      4159 |
|                    Δ                     |      -370 |      -380 |      -385 |      -394 |      -402 |      -426 |      -411 |      2565 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        50 |      2565 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1687 |      1643 |      1617 |      1579 |      1544 |      1458 |      1211 |      1594 |
|                  jbird                   |      4472 |      4355 |      4271 |      4191 |      4083 |      3767 |      2457 |      4159 |
|                    Δ                     |      2785 |      2712 |      2654 |      2612 |      2539 |      2309 |      1246 |      2565 |
|              Improvement %               |       165 |       165 |       164 |       165 |       164 |       158 |       103 |      2565 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       206 |       381 |       559 |       659 |       721 |       729 |      1594 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      4159 |
|                    Δ                     |         1 |      -174 |      -349 |      -527 |      -627 |      -689 |      -697 |      2565 |
|              Improvement %               |        -3 |        84 |        92 |        94 |        95 |        96 |        96 |      2565 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1594 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2565 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2565 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1594 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2565 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2565 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1594 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2565 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2565 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1594 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2565 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2565 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16158 |     16220 |     16228 |     16245 |     16269 |     16638 |     16736 |      1594 |
|                  jbird                   |      6430 |      6435 |      6439 |      6439 |      6447 |      6496 |      6612 |      4159 |
|                    Δ                     |     -9728 |     -9785 |     -9789 |     -9806 |     -9822 |    -10142 |    -10124 |      2565 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |      2565 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1594 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2565 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2565 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       605 |       623 |       632 |       648 |       664 |       706 |       816 |      1558 |
|                  jbird                   |       249 |       254 |       260 |       265 |       272 |       298 |       347 |      3772 |
|                    Δ                     |      -356 |      -369 |      -372 |      -383 |      -392 |      -408 |      -469 |      2214 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        58 |        57 |      2214 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       607 |       624 |       634 |       649 |       664 |       708 |       818 |      1558 |
|                  jbird                   |       250 |       256 |       262 |       267 |       274 |       298 |       348 |      3772 |
|                    Δ                     |      -357 |      -368 |      -372 |      -382 |      -390 |      -410 |      -470 |      2214 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        58 |        57 |      2214 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1653 |      1607 |      1582 |      1545 |      1506 |      1417 |      1225 |      1558 |
|                  jbird                   |      4020 |      3931 |      3847 |      3775 |      3679 |      3351 |      2884 |      3772 |
|                    Δ                     |      2367 |      2324 |      2265 |      2230 |      2173 |      1934 |      1659 |      2214 |
|              Improvement %               |       143 |       145 |       143 |       144 |       144 |       136 |       135 |      2214 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       199 |       372 |       546 |       649 |       710 |       719 |      1558 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3772 |
|                    Δ                     |         0 |      -167 |      -340 |      -514 |      -617 |      -678 |      -687 |      2214 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        96 |      2214 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1558 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2214 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2214 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1558 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2214 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2214 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1558 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2214 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2214 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1558 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3772 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2214 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2214 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16419 |     16474 |     16482 |     16499 |     16523 |     16908 |     16995 |      1558 |
|                  jbird                   |      6742 |      6750 |      6750 |      6754 |      6762 |      6812 |      6933 |      3772 |
|                    Δ                     |     -9677 |     -9724 |     -9732 |     -9745 |     -9761 |    -10096 |    -10062 |      2214 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      2214 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1558 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2214 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2214 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1187 |      1221 |      1240 |      1268 |      1295 |      1381 |      1469 |       798 |
|                  jbird                   |       449 |       463 |       470 |       480 |       490 |       519 |       642 |      2099 |
|                    Δ                     |      -738 |      -758 |      -770 |      -788 |      -805 |      -862 |      -827 |      1301 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        56 |      1301 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1189 |      1223 |      1241 |      1270 |      1296 |      1377 |      1462 |       798 |
|                  jbird                   |       451 |       465 |       472 |       482 |       491 |       520 |       643 |      2099 |
|                    Δ                     |      -738 |      -758 |      -769 |      -788 |      -805 |      -857 |      -819 |      1301 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        56 |      1301 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       842 |       820 |       807 |       789 |       772 |       724 |       681 |       798 |
|                  jbird                   |      2227 |      2161 |      2129 |      2085 |      2043 |      1927 |      1558 |      2099 |
|                    Δ                     |      1385 |      1341 |      1322 |      1296 |      1271 |      1203 |       877 |      1301 |
|              Improvement %               |       164 |       164 |       164 |       164 |       165 |       166 |       129 |      1301 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       200 |       374 |       553 |       653 |       722 |       722 |       798 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2099 |
|                    Δ                     |         0 |      -167 |      -341 |      -520 |      -620 |      -689 |      -689 |      1301 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        95 |      1301 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       798 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1301 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1301 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       798 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1301 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1301 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       798 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1301 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1301 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       798 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2099 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1301 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1301 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        33 |        33 |       798 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2099 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1301 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        61 |        61 |      1301 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       798 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1301 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1301 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1209 |      1255 |      1276 |      1308 |      1332 |      1394 |      1534 |       777 |
|                  jbird                   |       490 |       504 |       516 |       525 |       536 |       569 |       667 |      1921 |
|                    Δ                     |      -719 |      -751 |      -760 |      -783 |      -796 |      -825 |      -867 |      1144 |
|              Improvement %               |        59 |        60 |        60 |        60 |        60 |        59 |        57 |      1144 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1211 |      1257 |      1277 |      1308 |      1334 |      1394 |      1537 |       777 |
|                  jbird                   |       491 |       506 |       518 |       527 |       537 |       570 |       669 |      1921 |
|                    Δ                     |      -720 |      -751 |      -759 |      -781 |      -797 |      -824 |      -868 |      1144 |
|              Improvement %               |        59 |        60 |        59 |        60 |        60 |        59 |        56 |      1144 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       827 |       797 |       784 |       765 |       751 |       718 |       652 |       777 |
|                  jbird                   |      2043 |      1983 |      1939 |      1907 |      1868 |      1757 |      1499 |      1921 |
|                    Δ                     |      1216 |      1186 |      1155 |      1142 |      1117 |      1039 |       847 |      1144 |
|              Improvement %               |       147 |       149 |       147 |       149 |       149 |       145 |       130 |      1144 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       197 |       366 |       538 |       642 |       703 |       711 |       777 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1921 |
|                    Δ                     |         1 |      -164 |      -333 |      -505 |      -609 |      -670 |      -678 |      1144 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |      1144 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       777 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1144 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1144 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       777 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1144 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1144 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       777 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1144 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1144 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       777 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1921 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1144 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1144 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       777 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1921 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1144 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        59 |        59 |      1144 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       777 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1144 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1144 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12058 |     12272 |     12460 |     12698 |     12911 |     13815 |     13815 |        80 |
|                  jbird                   |      4492 |      4616 |      4678 |      4735 |      4805 |      4948 |      5039 |       214 |
|                    Δ                     |     -7566 |     -7656 |     -7782 |     -7963 |     -8106 |     -8867 |     -8776 |       134 |
|              Improvement %               |        63 |        62 |        62 |        63 |        63 |        64 |        64 |       134 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12057 |     12280 |     12460 |     12689 |     12902 |     13808 |     13808 |        80 |
|                  jbird                   |      4494 |      4616 |      4678 |      4735 |      4801 |      4948 |      5034 |       214 |
|                    Δ                     |     -7563 |     -7664 |     -7782 |     -7954 |     -8101 |     -8860 |     -8774 |       134 |
|              Improvement %               |        63 |        62 |        62 |        63 |        63 |        64 |        64 |       134 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        83 |        81 |        80 |        79 |        77 |        72 |        72 |        80 |
|                  jbird                   |       223 |       217 |       214 |       211 |       208 |       202 |       198 |       214 |
|                    Δ                     |       140 |       136 |       134 |       132 |       131 |       130 |       126 |       134 |
|              Improvement %               |       169 |       168 |       168 |       167 |       170 |       181 |       175 |       134 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        48 |       208 |       384 |       554 |       661 |       729 |       729 |        80 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       214 |
|                    Δ                     |        -4 |      -162 |      -338 |      -508 |      -615 |      -683 |      -683 |       134 |
|              Improvement %               |         8 |        78 |        88 |        92 |        93 |        94 |        94 |       134 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        80 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       214 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       134 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       134 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        80 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       214 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       134 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       134 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       322 |       323 |       323 |       323 |       323 |       325 |       325 |        80 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       129 |       214 |
|                    Δ                     |      -194 |      -195 |      -195 |      -195 |      -195 |      -196 |      -196 |       134 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       134 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        80 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       214 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       134 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       134 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12405 |     12567 |     12624 |     12730 |     13009 |     13399 |     13399 |        79 |
|                  jbird                   |      4920 |      5071 |      5124 |      5181 |      5243 |      5394 |      5533 |       195 |
|                    Δ                     |     -7485 |     -7496 |     -7500 |     -7549 |     -7766 |     -8005 |     -7866 |       116 |
|              Improvement %               |        60 |        60 |        59 |        59 |        60 |        60 |        59 |       116 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12396 |     12558 |     12616 |     12730 |     13009 |     13398 |     13398 |        79 |
|                  jbird                   |      4921 |      5071 |      5124 |      5181 |      5247 |      5399 |      5535 |       195 |
|                    Δ                     |     -7475 |     -7487 |     -7492 |     -7549 |     -7762 |     -7999 |     -7863 |       116 |
|              Improvement %               |        60 |        60 |        59 |        59 |        60 |        60 |        59 |       116 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        81 |        80 |        79 |        79 |        77 |        75 |        75 |        79 |
|                  jbird                   |       203 |       197 |       195 |       193 |       191 |       185 |       181 |       195 |
|                    Δ                     |       122 |       117 |       116 |       114 |       114 |       110 |       106 |       116 |
|              Improvement %               |       151 |       146 |       147 |       144 |       148 |       147 |       141 |       116 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        48 |       209 |       380 |       551 |       662 |       723 |       723 |        79 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |        -4 |      -163 |      -334 |      -505 |      -616 |      -677 |      -677 |       116 |
|              Improvement %               |         8 |        78 |        88 |        92 |        93 |        94 |        94 |       116 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        79 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       195 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       116 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       116 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        79 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       195 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       116 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       116 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       328 |       328 |       328 |       331 |       331 |        79 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |      -194 |      -194 |      -194 |      -193 |      -193 |      -195 |      -195 |       116 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       116 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        79 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       195 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       116 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       116 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       149 |       157 |       159 |       162 |       167 |       189 |       217 |      6095 |
|                  jbird                   |        58 |        59 |        60 |        62 |        64 |        78 |       147 |     15523 |
|                    Δ                     |       -91 |       -98 |       -99 |      -100 |      -103 |      -111 |       -70 |      9428 |
|              Improvement %               |        61 |        62 |        62 |        62 |        62 |        59 |        32 |      9428 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       151 |       159 |       161 |       164 |       169 |       184 |       209 |      6095 |
|                  jbird                   |        59 |        60 |        61 |        64 |        66 |        79 |       154 |     15523 |
|                    Δ                     |       -92 |       -99 |      -100 |      -100 |      -103 |      -105 |       -55 |      9428 |
|              Improvement %               |        61 |        62 |        62 |        61 |        61 |        57 |        26 |      9428 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6700 |      6375 |      6299 |      6163 |      5991 |      5295 |      4616 |      6095 |
|                  jbird                   |     17391 |     17007 |     16783 |     16079 |     15679 |     12751 |      6784 |     15523 |
|                    Δ                     |     10691 |     10632 |     10484 |      9916 |      9688 |      7456 |      2168 |      9428 |
|              Improvement %               |       160 |       167 |       166 |       161 |       162 |       141 |        47 |      9428 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       208 |       379 |       559 |       664 |       733 |       742 |      6095 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15523 |
|                    Δ                     |         0 |      -176 |      -347 |      -527 |      -632 |      -701 |      -710 |      9428 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      9428 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6095 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9428 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9428 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6095 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      9428 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9428 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6095 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      9428 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      9428 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6095 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15523 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      9428 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      9428 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4068 |      4102 |      4114 |      4125 |      4135 |      4211 |      4270 |      6095 |
|                  jbird                   |      1628 |      1629 |      1630 |      1631 |      1631 |      1649 |      1686 |     15523 |
|                    Δ                     |     -2440 |     -2473 |     -2484 |     -2494 |     -2504 |     -2562 |     -2584 |      9428 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        61 |      9428 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6095 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      9428 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      9428 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       156 |       161 |       164 |       169 |       177 |       197 |       235 |      5885 |
|                  jbird                   |        62 |        64 |        65 |        68 |        69 |        85 |       106 |     14287 |
|                    Δ                     |       -94 |       -97 |       -99 |      -101 |      -108 |      -112 |      -129 |      8402 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        57 |        55 |      8402 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       163 |       165 |       171 |       179 |       196 |       229 |      5885 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        86 |       102 |     14287 |
|                    Δ                     |       -94 |       -97 |       -98 |      -102 |      -108 |      -110 |      -127 |      8402 |
|              Improvement %               |        59 |        60 |        59 |        60 |        60 |        56 |        55 |      8402 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6407 |      6215 |      6115 |      5915 |      5659 |      5071 |      4261 |      5885 |
|                  jbird                   |     16064 |     15559 |     15375 |     14783 |     14415 |     11751 |      9449 |     14287 |
|                    Δ                     |      9657 |      9344 |      9260 |      8868 |      8756 |      6680 |      5188 |      8402 |
|              Improvement %               |       151 |       150 |       151 |       150 |       155 |       132 |       122 |      8402 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       202 |       374 |       543 |       647 |       708 |       717 |      5885 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14287 |
|                    Δ                     |         0 |      -170 |      -342 |      -511 |      -615 |      -676 |      -685 |      8402 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        96 |      8402 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5885 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8402 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8402 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5885 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8402 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8402 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5885 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      8402 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8402 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5885 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14287 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      8402 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      8402 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4134 |      4166 |      4178 |      4188 |      4198 |      4280 |      4337 |      5885 |
|                  jbird                   |      1706 |      1707 |      1708 |      1709 |      1709 |      1727 |      1762 |     14287 |
|                    Δ                     |     -2428 |     -2459 |     -2470 |     -2479 |     -2489 |     -2553 |     -2575 |      8402 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      8402 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5885 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      8402 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      8402 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       246 |       257 |       266 |       276 |       287 |       371 |       527 |      3656 |
|                  jbird                   |        57 |        64 |        66 |        69 |        71 |        84 |       128 |     14197 |
|                    Δ                     |      -189 |      -193 |      -200 |      -207 |      -216 |      -287 |      -399 |     10541 |
|              Improvement %               |        77 |        75 |        75 |        75 |        75 |        77 |        76 |     10541 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       248 |       259 |       268 |       278 |       288 |       373 |       529 |      3656 |
|                  jbird                   |        59 |        66 |        68 |        71 |        73 |        85 |       132 |     14197 |
|                    Δ                     |      -189 |      -193 |      -200 |      -207 |      -215 |      -288 |      -397 |     10541 |
|              Improvement %               |        76 |        75 |        75 |        74 |        75 |        77 |        75 |     10541 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4059 |      3891 |      3765 |      3621 |      3489 |      2699 |      1898 |      3656 |
|                  jbird                   |     17582 |     15663 |     15047 |     14471 |     14015 |     11847 |      7782 |     14197 |
|                    Δ                     |     13523 |     11772 |     11282 |     10850 |     10526 |      9148 |      5884 |     10541 |
|              Improvement %               |       333 |       303 |       300 |       300 |       302 |       339 |       310 |     10541 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       104 |       180 |       256 |       302 |       328 |       332 |      3656 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14197 |
|                    Δ                     |         0 |       -72 |      -148 |      -224 |      -270 |      -296 |      -300 |     10541 |
|              Improvement %               |         0 |        69 |        82 |        88 |        89 |        90 |        90 |     10541 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3656 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     10541 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10541 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3656 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |     10541 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10541 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3656 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |     10541 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |     10541 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3656 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14197 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |     10541 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |     10541 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8550 |      8577 |      8577 |      8577 |      8593 |      8618 |      8645 |      3656 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2237 |     14197 |
|                    Δ                     |     -6596 |     -6622 |     -6622 |     -6622 |     -6638 |     -6648 |     -6408 |     10541 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        74 |     10541 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3656 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     10541 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |     10541 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10107 |     10338 |     10527 |     10732 |     10863 |     11731 |     11731 |        95 |
|                  jbird                   |      3199 |      3351 |      3404 |      3459 |      3508 |      3672 |      3716 |       293 |
|                    Δ                     |     -6908 |     -6987 |     -7123 |     -7273 |     -7355 |     -8059 |     -8015 |       198 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        69 |        68 |       198 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10108 |     10338 |     10527 |     10732 |     10854 |     11724 |     11724 |        95 |
|                  jbird                   |      3201 |      3353 |      3402 |      3455 |      3506 |      3678 |      3719 |       293 |
|                    Δ                     |     -6907 |     -6985 |     -7125 |     -7277 |     -7348 |     -8046 |     -8005 |       198 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        69 |        68 |       198 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        99 |        97 |        95 |        93 |        92 |        85 |        85 |        95 |
|                  jbird                   |       313 |       299 |       294 |       289 |       285 |       272 |       269 |       293 |
|                    Δ                     |       214 |       202 |       199 |       196 |       193 |       187 |       184 |       198 |
|              Improvement %               |       216 |       208 |       209 |       211 |       210 |       220 |       216 |       198 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        40 |       237 |       446 |       652 |       772 |       852 |       852 |        95 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       293 |
|                    Δ                     |        -3 |      -198 |      -407 |      -613 |      -733 |      -813 |      -813 |       198 |
|              Improvement %               |         8 |        84 |        91 |        94 |        95 |        95 |        95 |       198 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        95 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        95 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        95 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       293 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       198 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       198 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        95 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       293 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       198 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       198 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       317 |       317 |       317 |       317 |       317 |       321 |       321 |        95 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       293 |
|                    Δ                     |      -201 |      -201 |      -201 |      -201 |      -201 |      -205 |      -204 |       198 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        64 |        64 |       198 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        95 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       293 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       198 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       198 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        74 |        75 |        76 |        78 |        94 |       209 |     12604 |
|                  jbird                   |        20 |        21 |        21 |        21 |        22 |        30 |        63 |     40619 |
|                    Δ                     |       -53 |       -53 |       -54 |       -55 |       -56 |       -64 |      -146 |     28015 |
|              Improvement %               |        73 |        72 |        72 |        72 |        72 |        68 |        70 |     28015 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        76 |        77 |        78 |        80 |        94 |       211 |     12604 |
|                  jbird                   |        22 |        22 |        22 |        23 |        24 |        33 |        71 |     40619 |
|                    Δ                     |       -52 |       -54 |       -55 |       -55 |       -56 |       -61 |      -140 |     28015 |
|              Improvement %               |        70 |        71 |        71 |        71 |        70 |        65 |        66 |     28015 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        13 |        13 |        13 |        11 |         5 |     12604 |
|                  jbird                   |        50 |        49 |        49 |        47 |        45 |        33 |        16 |     40619 |
|                    Δ                     |        36 |        35 |        36 |        34 |        32 |        22 |        11 |     28015 |
|              Improvement %               |       257 |       250 |       277 |       262 |       246 |       200 |       220 |     28015 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        54 |        77 |       100 |       114 |       122 |       123 |     12604 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40619 |
|                    Δ                     |         0 |       -22 |       -45 |       -68 |       -82 |       -90 |       -91 |     28015 |
|              Improvement %               |         0 |        41 |        58 |        68 |        72 |        74 |        74 |     28015 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12604 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     28015 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28015 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12604 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     28015 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     28015 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12604 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     28015 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     28015 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12604 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40619 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     28015 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     28015 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1139 |      1140 |      1141 |      1148 |      1149 |      1162 |      1189 |     12604 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       602 |     40619 |
|                    Δ                     |      -582 |      -582 |      -583 |      -589 |      -590 |      -594 |      -587 |     28015 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        49 |     28015 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12604 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     28015 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     28015 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       217 |       222 |       226 |       232 |       240 |       262 |       329 |      4303 |
|                  jbird                   |        49 |        52 |        54 |        55 |        57 |        69 |       134 |     17459 |
|                    Δ                     |      -168 |      -170 |      -172 |      -177 |      -183 |      -193 |      -195 |     13156 |
|              Improvement %               |        77 |        77 |        76 |        76 |        76 |        74 |        59 |     13156 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       224 |       228 |       233 |       242 |       261 |       331 |      4303 |
|                  jbird                   |        51 |        54 |        55 |        57 |        58 |        70 |       136 |     17459 |
|                    Δ                     |      -167 |      -170 |      -173 |      -176 |      -184 |      -191 |      -195 |     13156 |
|              Improvement %               |        77 |        76 |        76 |        76 |        76 |        73 |        59 |     13156 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4616 |      4511 |      4423 |      4323 |      4171 |      3813 |      3039 |      4303 |
|                  jbird                   |     20391 |     19231 |     18687 |     18223 |     17711 |     14471 |      7477 |     17459 |
|                    Δ                     |     15775 |     14720 |     14264 |     13900 |     13540 |     10658 |      4438 |     13156 |
|              Improvement %               |       342 |       326 |       322 |       322 |       325 |       280 |       146 |     13156 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       123 |       218 |       312 |       369 |       405 |       410 |      4303 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     17459 |
|                    Δ                     |         0 |       -91 |      -186 |      -280 |      -337 |      -373 |      -378 |     13156 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     13156 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4303 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     13156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13156 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4303 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     13156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13156 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4303 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     13156 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     13156 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4303 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17459 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     13156 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     13156 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7002 |      7016 |      7016 |      7025 |      7033 |      7057 |      7157 |      4303 |
|                  jbird                   |      1561 |      1562 |      1562 |      1562 |      1562 |      1574 |      1773 |     17459 |
|                    Δ                     |     -5441 |     -5454 |     -5454 |     -5463 |     -5471 |     -5483 |     -5384 |     13156 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        75 |     13156 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4303 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     13156 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     13156 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       327 |       335 |       339 |       345 |       354 |       385 |       439 |      2891 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        87 |     26403 |
|                    Δ                     |      -295 |      -302 |      -305 |      -310 |      -318 |      -339 |      -352 |     23512 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        80 |     23512 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       329 |       336 |       341 |       347 |       356 |       385 |       433 |      2891 |
|                  jbird                   |        34 |        35 |        35 |        37 |        38 |        48 |        90 |     26403 |
|                    Δ                     |      -295 |      -301 |      -306 |      -310 |      -318 |      -337 |      -343 |     23512 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        88 |        79 |     23512 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3055 |      2989 |      2949 |      2899 |      2831 |      2601 |      2279 |      2891 |
|                  jbird                   |     31128 |     30383 |     29631 |     28383 |     27631 |     21663 |     11538 |     26403 |
|                    Δ                     |     28073 |     27394 |     26682 |     25484 |     24800 |     19062 |      9259 |     23512 |
|              Improvement %               |       919 |       916 |       905 |       879 |       876 |       733 |       406 |     23512 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       122 |       211 |       304 |       361 |       395 |       395 |      2891 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     26403 |
|                    Δ                     |         0 |       -90 |      -179 |      -272 |      -329 |      -363 |      -363 |     23512 |
|              Improvement %               |         0 |        74 |        85 |        89 |        91 |        92 |        92 |     23512 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2891 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     23512 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23512 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2891 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     23512 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23512 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2891 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     23512 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23512 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2891 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26403 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     23512 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     23512 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8692 |      8708 |      8708 |      8716 |      8733 |      8888 |      9119 |      2891 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       952 |      1017 |     26403 |
|                    Δ                     |     -7745 |     -7761 |     -7761 |     -7769 |     -7786 |     -7936 |     -8102 |     23512 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     23512 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2891 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     23512 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     23512 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67375 |     72127 |     73535 |     75135 |     78143 |     91455 |    135708 |     12863 |
|                  jbird                   |      7292 |      7543 |      7627 |      7875 |      8083 |     10047 |     43750 |     89326 |
|                    Δ                     |    -60083 |    -64584 |    -65908 |    -67260 |    -70060 |    -81408 |    -91958 |     76463 |
|              Improvement %               |        89 |        90 |        90 |        90 |        90 |        89 |        68 |     76463 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     69084 |     73855 |     75263 |     76799 |     79935 |     93055 |    158959 |     12863 |
|                  jbird                   |      8958 |      9215 |      9335 |      9631 |      9879 |     12503 |     40292 |     89326 |
|                    Δ                     |    -60126 |    -64640 |    -65928 |    -67168 |    -70056 |    -80552 |   -118667 |     76463 |
|              Improvement %               |        87 |        88 |        88 |        87 |        88 |        87 |        75 |     76463 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        13 |        13 |        11 |         7 |     12863 |
|                  jbird                   |       137 |       133 |       131 |       127 |       124 |       100 |        23 |     89326 |
|                    Δ                     |       122 |       119 |       117 |       114 |       111 |        89 |        16 |     76463 |
|              Improvement %               |       813 |       850 |       836 |       877 |       854 |       809 |       229 |     76463 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       235 |       443 |       653 |       777 |       850 |       860 |     12863 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     89326 |
|                    Δ                     |         0 |      -203 |      -411 |      -621 |      -745 |      -818 |      -828 |     76463 |
|              Improvement %               |         0 |        86 |        93 |        95 |        96 |        96 |        96 |     76463 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     12863 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     76463 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76463 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     12863 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     76463 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76463 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     12863 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     76463 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     76463 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     12863 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89326 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     76463 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     76463 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1855 |      1872 |      1880 |      1888 |      1896 |      1913 |      1943 |     12863 |
|                  jbird                   |       203 |       203 |       204 |       204 |       204 |       208 |       244 |     89326 |
|                    Δ                     |     -1652 |     -1669 |     -1676 |     -1684 |     -1692 |     -1705 |     -1699 |     76463 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        87 |     76463 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     12863 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     76463 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     76463 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1785 |      1830 |      1846 |      1867 |      1897 |      1988 |      2070 |       539 |
|                  jbird                   |       629 |       644 |       655 |       670 |       687 |       735 |       836 |      1506 |
|                    Δ                     |     -1156 |     -1186 |     -1191 |     -1197 |     -1210 |     -1253 |     -1234 |       967 |
|              Improvement %               |        65 |        65 |        65 |        64 |        64 |        63 |        60 |       967 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1831 |      1847 |      1868 |      1900 |      1990 |      2064 |       539 |
|                  jbird                   |       630 |       646 |       657 |       671 |       688 |       737 |       839 |      1506 |
|                    Δ                     |     -1156 |     -1185 |     -1190 |     -1197 |     -1212 |     -1253 |     -1225 |       967 |
|              Improvement %               |        65 |        65 |        64 |        64 |        64 |        63 |        59 |       967 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       560 |       547 |       542 |       536 |       527 |       503 |       483 |       539 |
|                  jbird                   |      1591 |      1554 |      1527 |      1494 |      1457 |      1361 |      1197 |      1506 |
|                    Δ                     |      1031 |      1007 |       985 |       958 |       930 |       858 |       714 |       967 |
|              Improvement %               |       184 |       184 |       182 |       179 |       176 |       171 |       148 |       967 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       142 |       253 |       367 |       434 |       474 |       480 |       539 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1506 |
|                    Δ                     |         1 |      -109 |      -220 |      -334 |      -401 |      -441 |      -447 |       967 |
|              Improvement %               |        -3 |        77 |        87 |        91 |        92 |        93 |        93 |       967 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       539 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       967 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       967 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       539 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       967 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       967 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       539 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       967 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       967 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       539 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1506 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       967 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       967 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       539 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1506 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       967 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        62 |        62 |       967 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       539 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       967 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       967 |

<p>
</details>

