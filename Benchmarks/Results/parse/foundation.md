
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
|                foundation                |      2402 |      2513 |      2556 |      2585 |      2609 |      3359 |      3676 |       389 |
|                  jbird                   |       899 |       947 |       974 |       993 |      1008 |      1273 |      6976 |      1006 |
|                    Δ                     |     -1503 |     -1566 |     -1582 |     -1592 |     -1601 |     -2086 |      3300 |       617 |
|              Improvement %               |        63 |        62 |        62 |        62 |        61 |        62 |       -90 |       617 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2404 |      2515 |      2556 |      2587 |      2611 |      3361 |      3680 |       389 |
|                  jbird                   |       901 |       949 |       975 |       994 |      1009 |      1234 |      1431 |      1006 |
|                    Δ                     |     -1503 |     -1566 |     -1581 |     -1593 |     -1602 |     -2127 |     -2249 |       617 |
|              Improvement %               |        63 |        62 |        62 |        62 |        61 |        63 |        61 |       617 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       416 |       398 |       392 |       387 |       383 |       298 |       272 |       389 |
|                  jbird                   |      1112 |      1056 |      1027 |      1008 |       992 |       786 |       143 |      1006 |
|                    Δ                     |       696 |       658 |       635 |       621 |       609 |       488 |      -129 |       617 |
|              Improvement %               |       167 |       165 |       162 |       160 |       159 |       164 |       -47 |       617 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       198 |       364 |       532 |       643 |       702 |       702 |       389 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1006 |
|                    Δ                     |         1 |      -165 |      -331 |      -499 |      -610 |      -669 |      -669 |       617 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       617 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       389 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       617 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       617 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       389 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       617 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       617 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       389 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1006 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       617 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       617 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       389 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1006 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       617 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       617 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       389 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1006 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       617 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       617 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       389 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1006 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       617 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       617 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2442 |      2552 |      2595 |      2626 |      2652 |      2712 |      2819 |       386 |
|                  jbird                   |       990 |      1029 |      1055 |      1070 |      1086 |      1138 |      1236 |       947 |
|                    Δ                     |     -1452 |     -1523 |     -1540 |     -1556 |     -1566 |     -1574 |     -1583 |       561 |
|              Improvement %               |        59 |        60 |        59 |        59 |        59 |        58 |        56 |       561 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2444 |      2550 |      2597 |      2626 |      2652 |      2718 |      2825 |       386 |
|                  jbird                   |       992 |      1031 |      1057 |      1071 |      1087 |      1138 |      1242 |       947 |
|                    Δ                     |     -1452 |     -1519 |     -1540 |     -1555 |     -1565 |     -1580 |     -1583 |       561 |
|              Improvement %               |        59 |        60 |        59 |        59 |        59 |        58 |        56 |       561 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       410 |       392 |       385 |       381 |       377 |       369 |       355 |       386 |
|                  jbird                   |      1010 |       972 |       948 |       935 |       921 |       879 |       809 |       947 |
|                    Δ                     |       600 |       580 |       563 |       554 |       544 |       510 |       454 |       561 |
|              Improvement %               |       146 |       148 |       146 |       145 |       144 |       138 |       128 |       561 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       194 |       366 |       533 |       632 |       697 |       697 |       386 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       947 |
|                    Δ                     |         1 |      -161 |      -333 |      -500 |      -599 |      -664 |      -664 |       561 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       561 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       386 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       561 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       386 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       561 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       386 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       947 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       561 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       561 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       386 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       947 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       561 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       561 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        68 |       386 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       947 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       561 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |       561 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       386 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       947 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       561 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       561 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       592 |       631 |       644 |       657 |       670 |       704 |       735 |      1543 |
|                  jbird                   |       232 |       242 |       250 |       255 |       267 |       278 |       296 |      3937 |
|                    Δ                     |      -360 |      -389 |      -394 |      -402 |      -403 |      -426 |      -439 |      2394 |
|              Improvement %               |        61 |        62 |        61 |        61 |        60 |        61 |        60 |      2394 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       593 |       633 |       645 |       658 |       671 |       704 |       737 |      1543 |
|                  jbird                   |       234 |       244 |       252 |       257 |       266 |       279 |       299 |      3937 |
|                    Δ                     |      -359 |      -389 |      -393 |      -401 |      -405 |      -425 |      -438 |      2394 |
|              Improvement %               |        61 |        61 |        61 |        61 |        60 |        60 |        59 |      2394 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1690 |      1585 |      1555 |      1523 |      1493 |      1421 |      1361 |      1543 |
|                  jbird                   |      4309 |      4135 |      4001 |      3921 |      3753 |      3597 |      3380 |      3937 |
|                    Δ                     |      2619 |      2550 |      2446 |      2398 |      2260 |      2176 |      2019 |      2394 |
|              Improvement %               |       155 |       161 |       157 |       157 |       151 |       153 |       148 |      2394 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       199 |       364 |       538 |       638 |       698 |       706 |      1543 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3937 |
|                    Δ                     |         1 |      -168 |      -333 |      -507 |      -607 |      -667 |      -675 |      2394 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        96 |        96 |      2394 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1543 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3937 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2394 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2394 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1543 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3937 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2394 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2394 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1543 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3937 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2394 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2394 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1543 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3937 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2394 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2394 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16201 |     16253 |     16269 |     16294 |     16400 |     16605 |     16737 |      1543 |
|                  jbird                   |      6453 |      6455 |      6455 |      6459 |      6459 |      6513 |      6632 |      3937 |
|                    Δ                     |     -9748 |     -9798 |     -9814 |     -9835 |     -9941 |    -10092 |    -10105 |      2394 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        60 |      2394 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1543 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3937 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2394 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2394 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       606 |       648 |       663 |       673 |       686 |       713 |       734 |      1505 |
|                  jbird                   |       252 |       265 |       271 |       276 |       283 |       299 |       323 |      3636 |
|                    Δ                     |      -354 |      -383 |      -392 |      -397 |      -403 |      -414 |      -411 |      2131 |
|              Improvement %               |        58 |        59 |        59 |        59 |        59 |        58 |        56 |      2131 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       608 |       650 |       664 |       674 |       687 |       714 |       730 |      1505 |
|                  jbird                   |       253 |       267 |       273 |       279 |       285 |       296 |       326 |      3636 |
|                    Δ                     |      -355 |      -383 |      -391 |      -395 |      -402 |      -418 |      -404 |      2131 |
|              Improvement %               |        58 |        59 |        59 |        59 |        59 |        59 |        55 |      2131 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1650 |      1544 |      1510 |      1487 |      1459 |      1404 |      1363 |      1505 |
|                  jbird                   |      3976 |      3777 |      3689 |      3619 |      3531 |      3345 |      3098 |      3636 |
|                    Δ                     |      2326 |      2233 |      2179 |      2132 |      2072 |      1941 |      1735 |      2131 |
|              Improvement %               |       141 |       145 |       144 |       143 |       142 |       138 |       127 |      2131 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       193 |       361 |       527 |       628 |       685 |       694 |      1505 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3636 |
|                    Δ                     |         1 |      -162 |      -330 |      -496 |      -597 |      -654 |      -663 |      2131 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        96 |      2131 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3636 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2131 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3636 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2131 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1505 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3636 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2131 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2131 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1505 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3636 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2131 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2131 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16463 |     16507 |     16523 |     16548 |     16654 |     16925 |     16995 |      1505 |
|                  jbird                   |      6766 |      6771 |      6771 |      6775 |      6783 |      6824 |      6945 |      3636 |
|                    Δ                     |     -9697 |     -9736 |     -9752 |     -9773 |     -9871 |    -10101 |    -10050 |      2131 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      2131 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1505 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3636 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2131 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2131 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1187 |      1260 |      1285 |      1306 |      1335 |      1392 |      1403 |       776 |
|                  jbird                   |       455 |       478 |       491 |       501 |       509 |       529 |       565 |      2023 |
|                    Δ                     |      -732 |      -782 |      -794 |      -805 |      -826 |      -863 |      -838 |      1247 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        60 |      1247 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1189 |      1262 |      1286 |      1307 |      1335 |      1392 |      1405 |       776 |
|                  jbird                   |       457 |       480 |       493 |       503 |       510 |       527 |       564 |      2023 |
|                    Δ                     |      -732 |      -782 |      -793 |      -804 |      -825 |      -865 |      -841 |      1247 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        60 |      1247 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       842 |       794 |       778 |       766 |       749 |       719 |       713 |       776 |
|                  jbird                   |      2197 |      2093 |      2036 |      1997 |      1965 |      1892 |      1769 |      2023 |
|                    Δ                     |      1355 |      1299 |      1258 |      1231 |      1216 |      1173 |      1056 |      1247 |
|              Improvement %               |       161 |       164 |       162 |       161 |       162 |       163 |       148 |      1247 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       201 |       368 |       538 |       642 |       696 |       705 |       776 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2023 |
|                    Δ                     |         1 |      -169 |      -336 |      -506 |      -610 |      -664 |      -673 |      1247 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |      1247 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       776 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2023 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1247 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1247 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       776 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2023 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1247 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1247 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       776 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2023 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1247 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1247 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       776 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2023 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1247 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1247 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        33 |        33 |        33 |        33 |       776 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2023 |
|                    Δ                     |       -19 |       -19 |       -19 |       -20 |       -20 |       -20 |       -20 |      1247 |
|              Improvement %               |        59 |        59 |        59 |        61 |        61 |        61 |        61 |      1247 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       776 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2023 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1247 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1247 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1215 |      1288 |      1316 |      1333 |      1366 |      1439 |      1481 |       759 |
|                  jbird                   |       497 |       520 |       536 |       542 |       551 |       568 |      1050 |      1862 |
|                    Δ                     |      -718 |      -768 |      -780 |      -791 |      -815 |      -871 |      -431 |      1103 |
|              Improvement %               |        59 |        60 |        59 |        59 |        60 |        61 |        29 |      1103 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1217 |      1289 |      1317 |      1333 |      1366 |      1440 |      1483 |       759 |
|                  jbird                   |       499 |       522 |       538 |       544 |       552 |       569 |      1033 |      1862 |
|                    Δ                     |      -718 |      -767 |      -779 |      -789 |      -814 |      -871 |      -450 |      1103 |
|              Improvement %               |        59 |        60 |        59 |        59 |        60 |        60 |        30 |      1103 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       823 |       777 |       760 |       750 |       732 |       695 |       675 |       759 |
|                  jbird                   |      2013 |      1922 |      1868 |      1846 |      1816 |      1762 |       953 |      1862 |
|                    Δ                     |      1190 |      1145 |      1108 |      1096 |      1084 |      1067 |       278 |      1103 |
|              Improvement %               |       145 |       147 |       146 |       146 |       148 |       154 |        41 |      1103 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       196 |       364 |       523 |       630 |       688 |       688 |       759 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1862 |
|                    Δ                     |         1 |      -164 |      -332 |      -491 |      -598 |      -656 |      -656 |      1103 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |      1103 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       759 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1103 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1103 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       759 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1103 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1103 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       759 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1862 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1103 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1103 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       759 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1862 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1103 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1103 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       759 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1862 |
|                    Δ                     |       -20 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1103 |
|              Improvement %               |        61 |        58 |        58 |        58 |        58 |        59 |        59 |      1103 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       759 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1862 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1103 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1103 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12502 |     12599 |     12706 |     12763 |     12894 |     13242 |     13242 |        79 |
|                  jbird                   |      4663 |      4911 |      5136 |      5657 |      5886 |      6454 |      6454 |       189 |
|                    Δ                     |     -7839 |     -7688 |     -7570 |     -7106 |     -7008 |     -6788 |     -6788 |       110 |
|              Improvement %               |        63 |        61 |        60 |        56 |        54 |        51 |        51 |       110 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12499 |     12599 |     12698 |     12755 |     12878 |     13232 |     13232 |        79 |
|                  jbird                   |      4664 |      4915 |      5136 |      5657 |      5878 |      6451 |      6460 |       189 |
|                    Δ                     |     -7835 |     -7684 |     -7562 |     -7098 |     -7000 |     -6781 |     -6772 |       110 |
|              Improvement %               |        63 |        61 |        60 |        56 |        54 |        51 |        51 |       110 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        79 |        79 |        78 |        78 |        76 |        76 |        79 |
|                  jbird                   |       214 |       204 |       195 |       177 |       170 |       155 |       155 |       189 |
|                    Δ                     |       134 |       125 |       116 |        99 |        92 |        79 |        79 |       110 |
|              Improvement %               |       168 |       158 |       147 |       127 |       118 |       104 |       104 |       110 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       208 |       379 |       555 |       659 |       721 |       721 |        79 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       189 |
|                    Δ                     |         4 |      -163 |      -334 |      -510 |      -614 |      -676 |      -676 |       110 |
|              Improvement %               |       -10 |        78 |        88 |        92 |        93 |        94 |        94 |       110 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        79 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       189 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       110 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       110 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        79 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       189 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       110 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       110 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       323 |       323 |       324 |       324 |       324 |       326 |       326 |        79 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       129 |       130 |       189 |
|                    Δ                     |      -194 |      -194 |      -195 |      -195 |      -195 |      -197 |      -196 |       110 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       110 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        79 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       189 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       110 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       110 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12650 |     12894 |     13058 |     13189 |     13337 |     13685 |     13685 |        77 |
|                  jbird                   |      5040 |      5263 |      5378 |      5485 |      5562 |      7205 |      8286 |       185 |
|                    Δ                     |     -7610 |     -7631 |     -7680 |     -7704 |     -7775 |     -6480 |     -5399 |       108 |
|              Improvement %               |        60 |        59 |        59 |        58 |        58 |        47 |        39 |       108 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12648 |     12894 |     13058 |     13189 |     13345 |     13695 |     13695 |        77 |
|                  jbird                   |      5041 |      5263 |      5378 |      5485 |      5554 |      6230 |      6629 |       185 |
|                    Δ                     |     -7607 |     -7631 |     -7680 |     -7704 |     -7791 |     -7465 |     -7066 |       108 |
|              Improvement %               |        60 |        59 |        59 |        58 |        58 |        55 |        52 |       108 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        78 |        77 |        76 |        75 |        73 |        73 |        77 |
|                  jbird                   |       198 |       190 |       186 |       182 |       180 |       139 |       121 |       185 |
|                    Δ                     |       119 |       112 |       109 |       106 |       105 |        66 |        48 |       108 |
|              Improvement %               |       151 |       144 |       142 |       139 |       140 |        90 |        66 |       108 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |       212 |       373 |       539 |       639 |       705 |       705 |        77 |
|                  jbird                   |        43 |        45 |        45 |        46 |        46 |        46 |        46 |       185 |
|                    Δ                     |        -4 |      -167 |      -328 |      -493 |      -593 |      -659 |      -659 |       108 |
|              Improvement %               |         9 |        79 |        88 |        91 |        93 |        93 |        93 |       108 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        77 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       108 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        77 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       108 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       108 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        77 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       185 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       108 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       108 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        77 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       185 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       108 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       108 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       329 |       329 |       329 |       331 |       331 |        77 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       185 |
|                    Δ                     |      -193 |      -193 |      -194 |      -194 |      -194 |      -195 |      -195 |       108 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       108 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        77 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       185 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       108 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       108 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       149 |       162 |       166 |       169 |       172 |       186 |       199 |      5904 |
|                  jbird                   |        59 |        64 |        65 |        65 |        67 |        70 |       117 |     14555 |
|                    Δ                     |       -90 |       -98 |      -101 |      -104 |      -105 |      -116 |       -82 |      8651 |
|              Improvement %               |        60 |        60 |        61 |        62 |        61 |        62 |        41 |      8651 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       151 |       164 |       167 |       171 |       174 |       183 |       199 |      5904 |
|                  jbird                   |        61 |        66 |        66 |        67 |        69 |        73 |        97 |     14555 |
|                    Δ                     |       -90 |       -98 |      -101 |      -104 |      -105 |      -110 |      -102 |      8651 |
|              Improvement %               |        60 |        60 |        60 |        61 |        60 |        60 |        51 |      8651 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6696 |      6171 |      6047 |      5935 |      5815 |      5387 |      5019 |      5904 |
|                  jbird                   |     16902 |     15663 |     15487 |     15287 |     14967 |     14343 |      8523 |     14555 |
|                    Δ                     |     10206 |      9492 |      9440 |      9352 |      9152 |      8956 |      3504 |      8651 |
|              Improvement %               |       152 |       154 |       156 |       158 |       157 |       166 |        70 |      8651 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       201 |       370 |       546 |       643 |       705 |       715 |      5904 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14555 |
|                    Δ                     |         0 |      -170 |      -339 |      -515 |      -612 |      -674 |      -684 |      8651 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      8651 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5904 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14555 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8651 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8651 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5904 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14555 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8651 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8651 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5904 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14555 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      8651 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8651 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5904 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14555 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      8651 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      8651 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4084 |      4110 |      4121 |      4133 |      4143 |      4211 |      4274 |      5904 |
|                  jbird                   |      1636 |      1637 |      1637 |      1638 |      1638 |      1656 |      1684 |     14555 |
|                    Δ                     |     -2448 |     -2473 |     -2484 |     -2495 |     -2505 |     -2555 |     -2590 |      8651 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |      8651 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5904 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14555 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      8651 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      8651 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       153 |       163 |       167 |       170 |       173 |       190 |       207 |      5860 |
|                  jbird                   |        65 |        70 |        70 |        71 |        72 |        74 |       113 |     13502 |
|                    Δ                     |       -88 |       -93 |       -97 |       -99 |      -101 |      -116 |       -94 |      7642 |
|              Improvement %               |        58 |        57 |        58 |        58 |        58 |        61 |        45 |      7642 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       155 |       164 |       169 |       172 |       175 |       185 |       200 |      5860 |
|                  jbird                   |        66 |        71 |        72 |        73 |        73 |        77 |       101 |     13502 |
|                    Δ                     |       -89 |       -93 |       -97 |       -99 |      -102 |      -108 |       -99 |      7642 |
|              Improvement %               |        57 |        57 |        57 |        58 |        58 |        58 |        50 |      7642 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6518 |      6151 |      5979 |      5875 |      5771 |      5255 |      4836 |      5860 |
|                  jbird                   |     15494 |     14359 |     14255 |     14127 |     13991 |     13535 |      8882 |     13502 |
|                    Δ                     |      8976 |      8208 |      8276 |      8252 |      8220 |      8280 |      4046 |      7642 |
|              Improvement %               |       138 |       133 |       138 |       140 |       142 |       158 |        84 |      7642 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       197 |       371 |       543 |       638 |       700 |       708 |      5860 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13502 |
|                    Δ                     |         0 |      -166 |      -340 |      -512 |      -607 |      -669 |      -677 |      7642 |
|              Improvement %               |         0 |        84 |        92 |        94 |        95 |        96 |        96 |      7642 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5860 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13502 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      7642 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7642 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5860 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13502 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      7642 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7642 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5860 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13502 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      7642 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      7642 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5860 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13502 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      7642 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      7642 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4148 |      4174 |      4184 |      4198 |      4207 |      4272 |      4358 |      5860 |
|                  jbird                   |      1713 |      1715 |      1715 |      1716 |      1716 |      1734 |      1762 |     13502 |
|                    Δ                     |     -2435 |     -2459 |     -2469 |     -2482 |     -2491 |     -2538 |     -2596 |      7642 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        60 |      7642 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5860 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13502 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      7642 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      7642 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       245 |       266 |       270 |       277 |       286 |       309 |       331 |      3627 |
|                  jbird                   |        64 |        73 |        76 |        78 |        81 |        89 |       184 |     12568 |
|                    Δ                     |      -181 |      -193 |      -194 |      -199 |      -205 |      -220 |      -147 |      8941 |
|              Improvement %               |        74 |        73 |        72 |        72 |        72 |        71 |        44 |      8941 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       247 |       268 |       272 |       279 |       288 |       309 |       324 |      3627 |
|                  jbird                   |        66 |        75 |        78 |        80 |        83 |        90 |       154 |     12568 |
|                    Δ                     |      -181 |      -193 |      -194 |      -199 |      -205 |      -219 |      -170 |      8941 |
|              Improvement %               |        73 |        72 |        71 |        71 |        71 |        71 |        52 |      8941 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4077 |      3761 |      3703 |      3609 |      3493 |      3239 |      3021 |      3627 |
|                  jbird                   |     15656 |     13703 |     13191 |     12759 |     12375 |     11295 |      5438 |     12568 |
|                    Δ                     |     11579 |      9942 |      9488 |      9150 |      8882 |      8056 |      2417 |      8941 |
|              Improvement %               |       284 |       264 |       256 |       254 |       254 |       249 |        80 |      8941 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       101 |       177 |       253 |       297 |       323 |       326 |      3627 |
|                  jbird                   |        30 |        31 |        32 |        32 |        32 |        32 |        32 |     12568 |
|                    Δ                     |         0 |       -70 |      -145 |      -221 |      -265 |      -291 |      -294 |      8941 |
|              Improvement %               |         0 |        69 |        82 |        87 |        89 |        90 |        90 |      8941 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3627 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12568 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |      8941 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8941 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3627 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12568 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |      8941 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8941 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3627 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12568 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |      8941 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |      8941 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3627 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12568 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |      8941 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |      8941 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8546 |      8577 |      8577 |      8577 |      8593 |      8618 |      8645 |      3627 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2206 |     12568 |
|                    Δ                     |     -6592 |     -6622 |     -6622 |     -6622 |     -6638 |     -6648 |     -6439 |      8941 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        74 |      8941 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3627 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12568 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      8941 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      8941 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10548 |     10912 |     11141 |     11469 |     11706 |     12692 |     12692 |        90 |
|                  jbird                   |      3449 |      3598 |      3645 |      3701 |      3744 |      3822 |      4047 |       274 |
|                    Δ                     |     -7099 |     -7314 |     -7496 |     -7768 |     -7962 |     -8870 |     -8645 |       184 |
|              Improvement %               |        67 |        67 |        67 |        68 |        68 |        70 |        68 |       184 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10546 |     10912 |     11133 |     11452 |     11706 |     12687 |     12687 |        90 |
|                  jbird                   |      3443 |      3596 |      3650 |      3701 |      3744 |      3824 |      4052 |       274 |
|                    Δ                     |     -7103 |     -7316 |     -7483 |     -7751 |     -7962 |     -8863 |     -8635 |       184 |
|              Improvement %               |        67 |        67 |        67 |        68 |        68 |        70 |        68 |       184 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        95 |        92 |        90 |        87 |        85 |        79 |        79 |        90 |
|                  jbird                   |       290 |       278 |       274 |       270 |       267 |       262 |       247 |       274 |
|                    Δ                     |       195 |       186 |       184 |       183 |       182 |       183 |       168 |       184 |
|              Improvement %               |       205 |       202 |       204 |       210 |       214 |       232 |       213 |       184 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       227 |       419 |       617 |       728 |       804 |       804 |        90 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       274 |
|                    Δ                     |        -3 |      -189 |      -381 |      -579 |      -690 |      -766 |      -766 |       184 |
|              Improvement %               |         8 |        83 |        91 |        94 |        95 |        95 |        95 |       184 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        90 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        90 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       184 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        90 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       184 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       184 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        90 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       274 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       184 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       184 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       318 |       318 |       318 |       318 |       318 |       322 |       322 |        90 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       117 |       274 |
|                    Δ                     |      -201 |      -201 |      -201 |      -201 |      -201 |      -205 |      -205 |       184 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        64 |        64 |       184 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        90 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       274 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       184 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       184 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        72 |        73 |        73 |        74 |        76 |        86 |       112 |     12907 |
|                  jbird                   |        20 |        22 |        23 |        23 |        23 |        24 |        44 |     37924 |
|                    Δ                     |       -52 |       -51 |       -50 |       -51 |       -53 |       -62 |       -68 |     25017 |
|              Improvement %               |        72 |        70 |        68 |        69 |        70 |        72 |        61 |     25017 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        74 |        75 |        76 |        78 |        89 |       114 |     12907 |
|                  jbird                   |        22 |        24 |        24 |        25 |        25 |        27 |        40 |     37924 |
|                    Δ                     |       -51 |       -50 |       -51 |       -51 |       -53 |       -62 |       -74 |     25017 |
|              Improvement %               |        70 |        68 |        68 |        67 |        68 |        70 |        65 |     25017 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        13 |        12 |         9 |     12907 |
|                  jbird                   |        49 |        45 |        44 |        44 |        44 |        41 |        23 |     37924 |
|                    Δ                     |        35 |        31 |        30 |        30 |        31 |        29 |        14 |     25017 |
|              Improvement %               |       250 |       221 |       214 |       214 |       238 |       242 |       156 |     25017 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        54 |        77 |       101 |       115 |       124 |       125 |     12907 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     37924 |
|                    Δ                     |         0 |       -23 |       -46 |       -70 |       -84 |       -93 |       -94 |     25017 |
|              Improvement %               |         0 |        43 |        60 |        69 |        73 |        75 |        75 |     25017 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12907 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     37924 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     25017 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25017 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12907 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     37924 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     25017 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25017 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12907 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     37924 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     25017 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     25017 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12907 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     37924 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     25017 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     25017 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1140 |      1141 |      1142 |      1149 |      1149 |      1163 |      1192 |     12907 |
|                  jbird                   |       557 |       557 |       557 |       558 |       558 |       568 |       594 |     37924 |
|                    Δ                     |      -583 |      -584 |      -585 |      -591 |      -591 |      -595 |      -598 |     25017 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        50 |     25017 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12907 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     37924 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     25017 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     25017 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       216 |       232 |       236 |       240 |       249 |       269 |       295 |      4152 |
|                  jbird                   |        52 |        59 |        61 |        62 |        63 |        67 |        91 |     15554 |
|                    Δ                     |      -164 |      -173 |      -175 |      -178 |      -186 |      -202 |      -204 |     11402 |
|              Improvement %               |        76 |        75 |        74 |        74 |        75 |        75 |        69 |     11402 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       234 |       238 |       242 |       250 |       270 |       297 |      4152 |
|                  jbird                   |        54 |        61 |        63 |        64 |        65 |        69 |        94 |     15554 |
|                    Δ                     |      -164 |      -173 |      -175 |      -178 |      -185 |      -201 |      -203 |     11402 |
|              Improvement %               |        75 |        74 |        74 |        74 |        74 |        74 |        68 |     11402 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4627 |      4311 |      4235 |      4167 |      4009 |      3725 |      3386 |      4152 |
|                  jbird                   |     19292 |     16927 |     16399 |     16199 |     15895 |     14855 |     11039 |     15554 |
|                    Δ                     |     14665 |     12616 |     12164 |     12032 |     11886 |     11130 |      7653 |     11402 |
|              Improvement %               |       317 |       293 |       287 |       289 |       296 |       299 |       226 |     11402 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       119 |       210 |       301 |       357 |       391 |       395 |      4152 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15554 |
|                    Δ                     |         0 |       -88 |      -179 |      -270 |      -326 |      -360 |      -364 |     11402 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     11402 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4152 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15554 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     11402 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11402 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4152 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15554 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     11402 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11402 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4152 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     15554 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     11402 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     11402 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4152 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     15554 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     11402 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     11402 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7026 |      7041 |      7041 |      7049 |      7062 |      7143 |      7220 |      4152 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1781 |     15554 |
|                    Δ                     |     -5464 |     -5478 |     -5478 |     -5486 |     -5499 |     -5565 |     -5439 |     11402 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        75 |     11402 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4152 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     15554 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     11402 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     11402 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       332 |       347 |       357 |       361 |       366 |       384 |       457 |      2771 |
|                  jbird                   |        33 |        36 |        37 |        38 |        39 |        44 |        77 |     24356 |
|                    Δ                     |      -299 |      -311 |      -320 |      -323 |      -327 |      -340 |      -380 |     21585 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        89 |        83 |     21585 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       334 |       349 |       359 |       363 |       368 |       383 |       460 |      2771 |
|                  jbird                   |        35 |        38 |        39 |        40 |        41 |        46 |        78 |     24356 |
|                    Δ                     |      -299 |      -311 |      -320 |      -323 |      -327 |      -337 |      -382 |     21585 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        88 |        83 |     21585 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3014 |      2885 |      2803 |      2771 |      2737 |      2607 |      2189 |      2771 |
|                  jbird                   |     30457 |     27535 |     27071 |     26495 |     25615 |     22783 |     13036 |     24356 |
|                    Δ                     |     27443 |     24650 |     24268 |     23724 |     22878 |     20176 |     10847 |     21585 |
|              Improvement %               |       911 |       854 |       866 |       856 |       836 |       774 |       496 |     21585 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       115 |       204 |       293 |       346 |       377 |       381 |      2771 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24356 |
|                    Δ                     |         0 |       -84 |      -173 |      -262 |      -315 |      -346 |      -350 |     21585 |
|              Improvement %               |         0 |        73 |        85 |        89 |        91 |        92 |        92 |     21585 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2771 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24356 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     21585 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21585 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2771 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24356 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     21585 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21585 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2771 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24356 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     21585 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     21585 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2771 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24356 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     21585 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     21585 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8700 |      8716 |      8724 |      8724 |      8749 |      8880 |      9119 |      2771 |
|                  jbird                   |       947 |       947 |       947 |       948 |       948 |       948 |      1018 |     24356 |
|                    Δ                     |     -7753 |     -7769 |     -7777 |     -7776 |     -7801 |     -7932 |     -8101 |     21585 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     21585 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2771 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24356 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     21585 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     21585 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67542 |     70847 |     72895 |     75007 |     76799 |     91071 |   5810500 |     12908 |
|                  jbird                   |      7500 |      8255 |      8375 |      8463 |      8583 |      8959 |     31542 |     84006 |
|                    Δ                     |    -60042 |    -62592 |    -64520 |    -66544 |    -68216 |    -82112 |  -5778958 |     71098 |
|              Improvement %               |        89 |        88 |        89 |        89 |        89 |        90 |        99 |     71098 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        69 |        73 |        75 |        77 |        79 |        90 |       134 |     12908 |
|                  jbird                   |         9 |        10 |        10 |        10 |        11 |        11 |        27 |     84006 |
|                    Δ                     |       -60 |       -63 |       -65 |       -67 |       -68 |       -79 |      -107 |     71098 |
|              Improvement %               |        87 |        86 |        87 |        87 |        86 |        88 |        80 |     71098 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        13 |        13 |        11 |         0 |     12908 |
|                  jbird                   |       133 |       121 |       119 |       118 |       117 |       112 |        32 |     84006 |
|                    Δ                     |       118 |       107 |       105 |       105 |       104 |       101 |        32 |     71098 |
|              Improvement %               |       787 |       764 |       750 |       808 |       800 |       918 |         0 |     71098 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       236 |       445 |       657 |       774 |       850 |       859 |     12908 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84006 |
|                    Δ                     |         0 |      -205 |      -414 |      -626 |      -743 |      -819 |      -828 |     71098 |
|              Improvement %               |         0 |        87 |        93 |        95 |        96 |        96 |        96 |     71098 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     12908 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84006 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     71098 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     71098 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     12908 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84006 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     71098 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     71098 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     12908 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84006 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     71098 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     71098 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     12908 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84006 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     71098 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     71098 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1856 |      1873 |      1880 |      1888 |      1898 |      2033 |      2098 |     12908 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       245 |     84006 |
|                    Δ                     |     -1651 |     -1668 |     -1675 |     -1683 |     -1693 |     -1823 |     -1853 |     71098 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        88 |     71098 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     12908 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84006 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     71098 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     71098 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1730 |      1831 |      1872 |      1903 |      1922 |      1958 |      2002 |       535 |
|                  jbird                   |       628 |       669 |       677 |       686 |       698 |       768 |      1310 |      1464 |
|                    Δ                     |     -1102 |     -1162 |     -1195 |     -1217 |     -1224 |     -1190 |      -692 |       929 |
|              Improvement %               |        64 |        63 |        64 |        64 |        64 |        61 |        35 |       929 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1732 |      1831 |      1872 |      1905 |      1923 |      1955 |      2006 |       535 |
|                  jbird                   |       630 |       671 |       679 |       688 |       698 |       763 |      1105 |      1464 |
|                    Δ                     |     -1102 |     -1160 |     -1193 |     -1217 |     -1225 |     -1192 |      -901 |       929 |
|              Improvement %               |        64 |        63 |        64 |        64 |        64 |        61 |        45 |       929 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       578 |       546 |       534 |       526 |       520 |       511 |       500 |       535 |
|                  jbird                   |      1592 |      1496 |      1478 |      1458 |      1433 |      1302 |       763 |      1464 |
|                    Δ                     |      1014 |       950 |       944 |       932 |       913 |       791 |       263 |       929 |
|              Improvement %               |       175 |       174 |       177 |       177 |       176 |       155 |        53 |       929 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       141 |       251 |       363 |       429 |       469 |       474 |       535 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1464 |
|                    Δ                     |         1 |      -109 |      -219 |      -331 |      -397 |      -437 |      -442 |       929 |
|              Improvement %               |        -3 |        77 |        87 |        91 |        93 |        93 |        93 |       929 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       535 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1464 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       929 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       535 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1464 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       929 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       535 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1464 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       929 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       929 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       535 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1464 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       929 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       929 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        44 |        45 |       535 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1464 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -27 |       -28 |       929 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        61 |        62 |       929 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       535 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1464 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       929 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       929 |

<p>
</details>

