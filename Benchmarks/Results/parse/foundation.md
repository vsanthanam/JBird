
## Comparing results between 'foundation' and 'jbird'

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
|                foundation                |      2430 |      2519 |      2560 |      2613 |      2691 |      3121 |      3425 |       387 |
|                  jbird                   |       883 |       917 |       934 |       962 |       976 |      1264 |      1515 |      1051 |
|                    Δ                     |     -1547 |     -1602 |     -1626 |     -1651 |     -1715 |     -1857 |     -1910 |       664 |
|              Improvement %               |        64 |        64 |        64 |        63 |        64 |        60 |        56 |       664 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2432 |      2519 |      2558 |      2611 |      2693 |      3060 |      3255 |       387 |
|                  jbird                   |       885 |       919 |       936 |       963 |       976 |      1271 |      1520 |      1051 |
|                    Δ                     |     -1547 |     -1600 |     -1622 |     -1648 |     -1717 |     -1789 |     -1735 |       664 |
|              Improvement %               |        64 |        64 |        63 |        63 |        64 |        58 |        53 |       664 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       411 |       397 |       391 |       383 |       372 |       320 |       292 |       387 |
|                  jbird                   |      1132 |      1091 |      1070 |      1039 |      1025 |       792 |       660 |      1051 |
|                    Δ                     |       721 |       694 |       679 |       656 |       653 |       472 |       368 |       664 |
|              Improvement %               |       175 |       175 |       174 |       171 |       176 |       148 |       126 |       664 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |       202 |       372 |       533 |       636 |       696 |       705 |       387 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |      1051 |
|                    Δ                     |         1 |      -166 |      -336 |      -497 |      -600 |      -660 |      -669 |       664 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        94 |        95 |        95 |       664 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       387 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       664 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       664 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       387 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       664 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       664 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       387 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1051 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       664 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       664 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       387 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1051 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       664 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       664 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       387 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1051 |
|                    Δ                     |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       664 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |       664 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       387 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1051 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       664 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       664 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2470 |      2548 |      2576 |      2613 |      2648 |      2824 |      2849 |       387 |
|                  jbird                   |       989 |      1013 |      1038 |      1066 |      1096 |      1152 |      1166 |       955 |
|                    Δ                     |     -1481 |     -1535 |     -1538 |     -1547 |     -1552 |     -1672 |     -1683 |       568 |
|              Improvement %               |        60 |        60 |        60 |        59 |        59 |        59 |        59 |       568 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2474 |      2550 |      2578 |      2613 |      2646 |      2826 |      2852 |       387 |
|                  jbird                   |       990 |      1015 |      1039 |      1066 |      1097 |      1154 |      1173 |       955 |
|                    Δ                     |     -1484 |     -1535 |     -1539 |     -1547 |     -1549 |     -1672 |     -1679 |       568 |
|              Improvement %               |        60 |        60 |        60 |        59 |        59 |        59 |        59 |       568 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       405 |       393 |       388 |       383 |       378 |       354 |       351 |       387 |
|                  jbird                   |      1012 |       987 |       964 |       939 |       913 |       868 |       858 |       955 |
|                    Δ                     |       607 |       594 |       576 |       556 |       535 |       514 |       507 |       568 |
|              Improvement %               |       150 |       151 |       148 |       145 |       142 |       145 |       144 |       568 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |       202 |       371 |       532 |       640 |       702 |       702 |       387 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       955 |
|                    Δ                     |         1 |      -166 |      -335 |      -496 |      -604 |      -666 |      -666 |       568 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        94 |        95 |        95 |       568 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       387 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       568 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       568 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       387 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       568 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       568 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       387 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       955 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       568 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       568 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       387 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       568 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       568 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        67 |        67 |        67 |        67 |        67 |        67 |       387 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       955 |
|                    Δ                     |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       568 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       568 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       387 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       568 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       568 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       603 |       628 |       637 |       652 |       667 |       695 |       725 |      1550 |
|                  jbird                   |       226 |       232 |       236 |       241 |       245 |       265 |       289 |      4159 |
|                    Δ                     |      -377 |      -396 |      -401 |      -411 |      -422 |      -430 |      -436 |      2609 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        62 |        60 |      2609 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       604 |       630 |       639 |       654 |       667 |       695 |       722 |      1550 |
|                  jbird                   |       228 |       233 |       237 |       243 |       247 |       261 |       285 |      4159 |
|                    Δ                     |      -376 |      -397 |      -402 |      -411 |      -420 |      -434 |      -437 |      2609 |
|              Improvement %               |        62 |        63 |        63 |        63 |        63 |        62 |        61 |      2609 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1659 |      1592 |      1570 |      1533 |      1499 |      1440 |      1379 |      1550 |
|                  jbird                   |      4419 |      4323 |      4247 |      4155 |      4079 |      3775 |      3461 |      4159 |
|                    Δ                     |      2760 |      2731 |      2677 |      2622 |      2580 |      2335 |      2082 |      2609 |
|              Improvement %               |       166 |       172 |       171 |       171 |       172 |       162 |       151 |      2609 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       196 |       367 |       541 |       643 |       706 |       715 |      1550 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      4159 |
|                    Δ                     |         1 |      -162 |      -333 |      -507 |      -609 |      -672 |      -681 |      2609 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |      2609 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1550 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2609 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1550 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2609 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1550 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2609 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2609 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1550 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2609 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2609 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16462 |     16507 |     16515 |     16540 |     16646 |     16712 |     16810 |      1550 |
|                  jbird                   |      6538 |      6541 |      6541 |      6541 |      6541 |      6558 |      6576 |      4159 |
|                    Δ                     |     -9924 |     -9966 |     -9974 |     -9999 |    -10105 |    -10154 |    -10234 |      2609 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        61 |      2609 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1550 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2609 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2609 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       624 |       643 |       658 |       672 |       689 |       738 |       762 |      1505 |
|                  jbird                   |       249 |       256 |       261 |       264 |       268 |       293 |       307 |      3778 |
|                    Δ                     |      -375 |      -387 |      -397 |      -408 |      -421 |      -445 |      -455 |      2273 |
|              Improvement %               |        60 |        60 |        60 |        61 |        61 |        60 |        60 |      2273 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       625 |       645 |       660 |       673 |       688 |       740 |       764 |      1505 |
|                  jbird                   |       250 |       257 |       263 |       265 |       270 |       287 |       303 |      3778 |
|                    Δ                     |      -375 |      -388 |      -397 |      -408 |      -418 |      -453 |      -461 |      2273 |
|              Improvement %               |        60 |        60 |        60 |        61 |        61 |        61 |        60 |      2273 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1604 |      1557 |      1520 |      1488 |      1453 |      1356 |      1312 |      1505 |
|                  jbird                   |      4020 |      3913 |      3831 |      3793 |      3733 |      3411 |      3256 |      3778 |
|                    Δ                     |      2416 |      2356 |      2311 |      2305 |      2280 |      2055 |      1944 |      2273 |
|              Improvement %               |       151 |       151 |       152 |       155 |       157 |       152 |       148 |      2273 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       191 |       362 |       526 |       629 |       687 |       698 |      1505 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      3778 |
|                    Δ                     |         1 |      -157 |      -328 |      -492 |      -595 |      -653 |      -664 |      2273 |
|              Improvement %               |        -3 |        82 |        91 |        94 |        95 |        95 |        95 |      2273 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3778 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2273 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2273 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3778 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2273 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2273 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1505 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3778 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2273 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2273 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1505 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3778 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2273 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2273 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16709 |     16753 |     16769 |     16794 |     16908 |     16974 |     17027 |      1505 |
|                  jbird                   |      6850 |      6853 |      6853 |      6853 |      6853 |      6869 |      6888 |      3778 |
|                    Δ                     |     -9859 |     -9900 |     -9916 |     -9941 |    -10055 |    -10105 |    -10139 |      2273 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        60 |      2273 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1505 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3778 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2273 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2273 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1210 |      1252 |      1274 |      1293 |      1319 |      1393 |      1488 |       781 |
|                  jbird                   |       454 |       471 |       477 |       483 |       490 |       515 |       592 |      2077 |
|                    Δ                     |      -756 |      -781 |      -797 |      -810 |      -829 |      -878 |      -896 |      1296 |
|              Improvement %               |        62 |        62 |        63 |        63 |        63 |        63 |        60 |      1296 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1211 |      1253 |      1275 |      1293 |      1321 |      1394 |      1490 |       781 |
|                  jbird                   |       456 |       473 |       478 |       485 |       492 |       513 |       594 |      2077 |
|                    Δ                     |      -755 |      -780 |      -797 |      -808 |      -829 |      -881 |      -896 |      1296 |
|              Improvement %               |        62 |        62 |        63 |        62 |        63 |        63 |        60 |      1296 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       827 |       799 |       785 |       774 |       758 |       719 |       672 |       781 |
|                  jbird                   |      2202 |      2123 |      2099 |      2071 |      2040 |      1942 |      1688 |      2077 |
|                    Δ                     |      1375 |      1324 |      1314 |      1297 |      1282 |      1223 |      1016 |      1296 |
|              Improvement %               |       166 |       166 |       167 |       168 |       169 |       170 |       151 |      1296 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       198 |       369 |       542 |       647 |       708 |       714 |       781 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      2077 |
|                    Δ                     |         0 |      -163 |      -334 |      -507 |      -612 |      -673 |      -679 |      1296 |
|              Improvement %               |         0 |        82 |        91 |        94 |        95 |        95 |        95 |      1296 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       781 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1296 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1296 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       781 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1296 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1296 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       781 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2077 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1296 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1296 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       781 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2077 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1296 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1296 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       781 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2077 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1296 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      1296 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       781 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2077 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1296 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1296 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1256 |      1289 |      1308 |      1331 |      1388 |      1493 |      1717 |       756 |
|                  jbird                   |       495 |       522 |       528 |       534 |       542 |       566 |       627 |      1885 |
|                    Δ                     |      -761 |      -767 |      -780 |      -797 |      -846 |      -927 |     -1090 |      1129 |
|              Improvement %               |        61 |        60 |        60 |        60 |        61 |        62 |        63 |      1129 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1257 |      1291 |      1309 |      1331 |      1389 |      1484 |      1688 |       756 |
|                  jbird                   |       496 |       524 |       529 |       535 |       544 |       561 |       625 |      1885 |
|                    Δ                     |      -761 |      -767 |      -780 |      -796 |      -845 |      -923 |     -1063 |      1129 |
|              Improvement %               |        61 |        59 |        60 |        60 |        61 |        62 |        63 |      1129 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       796 |       776 |       765 |       751 |       721 |       670 |       582 |       756 |
|                  jbird                   |      2021 |      1917 |      1895 |      1875 |      1846 |      1766 |      1595 |      1885 |
|                    Δ                     |      1225 |      1141 |      1130 |      1124 |      1125 |      1096 |      1013 |      1129 |
|              Improvement %               |       154 |       147 |       148 |       150 |       156 |       164 |       174 |      1129 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       193 |       357 |       524 |       625 |       687 |       687 |       756 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1885 |
|                    Δ                     |         0 |      -158 |      -322 |      -489 |      -590 |      -652 |      -652 |      1129 |
|              Improvement %               |         0 |        82 |        90 |        93 |        94 |        95 |        95 |      1129 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       756 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1885 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1129 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1129 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       756 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1885 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1129 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1129 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       756 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1885 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1129 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1129 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       756 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1885 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1129 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1129 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        34 |        34 |        34 |       756 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1885 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       -20 |      1129 |
|              Improvement %               |        58 |        58 |        58 |        58 |        59 |        59 |        59 |      1129 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       756 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1885 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1129 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1129 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12505 |     12575 |     12648 |     12714 |     12788 |     13694 |     13694 |        79 |
|                  jbird                   |      4472 |      4592 |      4657 |      4817 |      4968 |      5108 |      5159 |       212 |
|                    Δ                     |     -8033 |     -7983 |     -7991 |     -7897 |     -7820 |     -8586 |     -8535 |       133 |
|              Improvement %               |        64 |        63 |        63 |        62 |        61 |        63 |        62 |       133 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12497 |     12575 |     12648 |     12706 |     12788 |     13685 |     13685 |        79 |
|                  jbird                   |      4474 |      4588 |      4653 |      4821 |      4977 |      5100 |      5160 |       212 |
|                    Δ                     |     -8023 |     -7987 |     -7995 |     -7885 |     -7811 |     -8585 |     -8525 |       133 |
|              Improvement %               |        64 |        64 |        63 |        62 |        61 |        63 |        62 |       133 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        79 |        79 |        78 |        73 |        73 |        79 |
|                  jbird                   |       224 |       218 |       215 |       208 |       201 |       196 |       194 |       212 |
|                    Δ                     |       144 |       138 |       136 |       129 |       123 |       123 |       121 |       133 |
|              Improvement %               |       180 |       172 |       172 |       163 |       158 |       168 |       166 |       133 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        42 |       211 |       381 |       554 |       660 |       721 |       721 |        79 |
|                  jbird                   |        46 |        48 |        48 |        48 |        48 |        48 |        48 |       212 |
|                    Δ                     |         4 |      -163 |      -333 |      -506 |      -612 |      -673 |      -673 |       133 |
|              Improvement %               |       -10 |        77 |        87 |        91 |        93 |        93 |        93 |       133 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       133 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       133 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        79 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       133 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       133 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        79 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       212 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       133 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       133 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       329 |       329 |       329 |       329 |       329 |        79 |
|                  jbird                   |       130 |       130 |       130 |       130 |       130 |       130 |       131 |       212 |
|                    Δ                     |      -198 |      -198 |      -199 |      -199 |      -199 |      -199 |      -198 |       133 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       133 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        79 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       212 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       133 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       133 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12769 |     12927 |     12984 |     13058 |     13156 |     13499 |     13499 |        77 |
|                  jbird                   |      5037 |      5145 |      5210 |      5284 |      5374 |      5423 |      5452 |       192 |
|                    Δ                     |     -7732 |     -7782 |     -7774 |     -7774 |     -7782 |     -8076 |     -8047 |       115 |
|              Improvement %               |        61 |        60 |        60 |        60 |        59 |        60 |        60 |       115 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12762 |     12919 |     12984 |     13050 |     13156 |     13496 |     13496 |        77 |
|                  jbird                   |      5038 |      5140 |      5210 |      5276 |      5370 |      5419 |      5455 |       192 |
|                    Δ                     |     -7724 |     -7779 |     -7774 |     -7774 |     -7786 |     -8077 |     -8041 |       115 |
|              Improvement %               |        61 |        60 |        60 |        60 |        59 |        60 |        60 |       115 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        78 |        77 |        77 |        77 |        76 |        74 |        74 |        77 |
|                  jbird                   |       199 |       194 |       192 |       189 |       186 |       184 |       183 |       192 |
|                    Δ                     |       121 |       117 |       115 |       112 |       110 |       110 |       109 |       115 |
|              Improvement %               |       155 |       152 |       149 |       145 |       145 |       149 |       147 |       115 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        42 |       208 |       369 |       539 |       639 |       708 |       708 |        77 |
|                  jbird                   |        46 |        48 |        48 |        48 |        48 |        48 |        48 |       192 |
|                    Δ                     |         4 |      -160 |      -321 |      -491 |      -591 |      -660 |      -660 |       115 |
|              Improvement %               |       -10 |        77 |        87 |        91 |        92 |        93 |        93 |       115 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        77 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        77 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        77 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       192 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       115 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       115 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        77 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       192 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       115 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       115 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       333 |       334 |       334 |       334 |       334 |       334 |       334 |        77 |
|                  jbird                   |       136 |       136 |       136 |       136 |       136 |       136 |       137 |       192 |
|                    Δ                     |      -197 |      -198 |      -198 |      -198 |      -198 |      -198 |      -197 |       115 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       115 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        77 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       192 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       115 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       115 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       155 |       163 |       166 |       173 |       177 |       195 |       220 |      5828 |
|                  jbird                   |        59 |        60 |        62 |        63 |        65 |        81 |       109 |     15295 |
|                    Δ                     |       -96 |      -103 |      -104 |      -110 |      -112 |      -114 |      -111 |      9467 |
|              Improvement %               |        62 |        63 |        63 |        64 |        63 |        58 |        50 |      9467 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       156 |       164 |       167 |       175 |       179 |       192 |       217 |      5828 |
|                  jbird                   |        60 |        61 |        63 |        65 |        66 |        82 |       103 |     15295 |
|                    Δ                     |       -96 |      -103 |      -104 |      -110 |      -113 |      -110 |      -114 |      9467 |
|              Improvement %               |        62 |        63 |        62 |        63 |        63 |        57 |        53 |      9467 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6471 |      6147 |      6035 |      5779 |      5651 |      5135 |      4547 |      5828 |
|                  jbird                   |     17058 |     16703 |     16223 |     15831 |     15511 |     12391 |      9178 |     15295 |
|                    Δ                     |     10587 |     10556 |     10188 |     10052 |      9860 |      7256 |      4631 |      9467 |
|              Improvement %               |       164 |       172 |       169 |       174 |       174 |       141 |       102 |      9467 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       199 |       365 |       536 |       638 |       704 |       704 |      5828 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     15295 |
|                    Δ                     |         0 |      -166 |      -332 |      -503 |      -605 |      -671 |      -671 |      9467 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |      9467 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5828 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15295 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9467 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5828 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15295 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      9467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9467 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5828 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15295 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      9467 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      9467 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5828 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15295 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      9467 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      9467 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4151 |      4176 |      4184 |      4198 |      4211 |      4354 |      4398 |      5828 |
|                  jbird                   |      1663 |      1664 |      1664 |      1664 |      1664 |      1678 |      1721 |     15295 |
|                    Δ                     |     -2488 |     -2512 |     -2520 |     -2534 |     -2547 |     -2676 |     -2677 |      9467 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |      9467 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5828 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15295 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      9467 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      9467 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       159 |       166 |       168 |       176 |       181 |       200 |       217 |      5738 |
|                  jbird                   |        64 |        66 |        67 |        71 |        72 |        80 |       107 |     13965 |
|                    Δ                     |       -95 |      -100 |      -101 |      -105 |      -109 |      -120 |      -110 |      8227 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        51 |      8227 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       160 |       167 |       169 |       178 |       183 |       198 |       213 |      5738 |
|                  jbird                   |        65 |        67 |        68 |        72 |        74 |        83 |       109 |     13965 |
|                    Δ                     |       -95 |      -100 |      -101 |      -106 |      -109 |      -115 |      -104 |      8227 |
|              Improvement %               |        59 |        60 |        60 |        60 |        60 |        58 |        49 |      8227 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6308 |      6047 |      5959 |      5683 |      5527 |      5011 |      4616 |      5738 |
|                  jbird                   |     15738 |     15255 |     14959 |     14127 |     13815 |     12487 |      9320 |     13965 |
|                    Δ                     |      9430 |      9208 |      9000 |      8444 |      8288 |      7476 |      4704 |      8227 |
|              Improvement %               |       149 |       152 |       151 |       149 |       150 |       149 |       102 |      8227 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       198 |       364 |       532 |       632 |       692 |       692 |      5738 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     13965 |
|                    Δ                     |         0 |      -165 |      -331 |      -499 |      -599 |      -659 |      -659 |      8227 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |      8227 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5738 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13965 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8227 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8227 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5738 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13965 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8227 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8227 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5738 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13965 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      8227 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8227 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5738 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13965 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      8227 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      8227 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4214 |      4239 |      4248 |      4260 |      4276 |      4415 |      4460 |      5738 |
|                  jbird                   |      1741 |      1742 |      1742 |      1742 |      1742 |      1757 |      1765 |     13965 |
|                    Δ                     |     -2473 |     -2497 |     -2506 |     -2518 |     -2534 |     -2658 |     -2695 |      8227 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        60 |      8227 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5738 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13965 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      8227 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      8227 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       248 |       261 |       269 |       279 |       289 |       307 |       335 |      3640 |
|                  jbird                   |        61 |        62 |        64 |        67 |        68 |        76 |       119 |     14697 |
|                    Δ                     |      -187 |      -199 |      -205 |      -212 |      -221 |      -231 |      -216 |     11057 |
|              Improvement %               |        75 |        76 |        76 |        76 |        76 |        75 |        64 |     11057 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       250 |       263 |       271 |       280 |       290 |       305 |       333 |      3640 |
|                  jbird                   |        63 |        64 |        66 |        68 |        70 |        78 |       122 |     14697 |
|                    Δ                     |      -187 |      -199 |      -205 |      -212 |      -220 |      -227 |      -211 |     11057 |
|              Improvement %               |        75 |        76 |        76 |        76 |        76 |        74 |        63 |     11057 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4026 |      3827 |      3719 |      3591 |      3461 |      3259 |      2985 |      3640 |
|                  jbird                   |     16304 |     16039 |     15551 |     15023 |     14679 |     13143 |      8424 |     14697 |
|                    Δ                     |     12278 |     12212 |     11832 |     11432 |     11218 |      9884 |      5439 |     11057 |
|              Improvement %               |       305 |       319 |       318 |       318 |       324 |       303 |       182 |     11057 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       108 |       182 |       255 |       301 |       328 |       328 |      3640 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     14697 |
|                    Δ                     |         0 |       -74 |      -148 |      -221 |      -267 |      -294 |      -294 |     11057 |
|              Improvement %               |         0 |        69 |        81 |        87 |        89 |        90 |        90 |     11057 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3640 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14697 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     11057 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11057 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3640 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14697 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |     11057 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11057 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3640 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14697 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |     11057 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |     11057 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3640 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14697 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |     11057 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |     11057 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8545 |      8577 |      8577 |      8577 |      8593 |      8741 |      8773 |      3640 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1963 |      2288 |     14697 |
|                    Δ                     |     -6591 |     -6622 |     -6622 |     -6622 |     -6638 |     -6778 |     -6485 |     11057 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        78 |        74 |     11057 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3640 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14697 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     11057 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |     11057 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10701 |     10936 |     11035 |     11198 |     11346 |     11634 |     11634 |        91 |
|                  jbird                   |      3256 |      3355 |      3420 |      3527 |      3627 |      3895 |      3917 |       289 |
|                    Δ                     |     -7445 |     -7581 |     -7615 |     -7671 |     -7719 |     -7739 |     -7717 |       198 |
|              Improvement %               |        70 |        69 |        69 |        69 |        68 |        67 |        66 |       198 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10694 |     10928 |     11035 |     11190 |     11354 |     11632 |     11632 |        91 |
|                  jbird                   |      3257 |      3357 |      3418 |      3529 |      3629 |      3891 |      3923 |       289 |
|                    Δ                     |     -7437 |     -7571 |     -7617 |     -7661 |     -7725 |     -7741 |     -7709 |       198 |
|              Improvement %               |        70 |        69 |        69 |        68 |        68 |        67 |        66 |       198 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        93 |        92 |        91 |        89 |        88 |        86 |        86 |        91 |
|                  jbird                   |       307 |       298 |       292 |       284 |       276 |       257 |       255 |       289 |
|                    Δ                     |       214 |       206 |       201 |       195 |       188 |       171 |       169 |       198 |
|              Improvement %               |       230 |       224 |       221 |       219 |       214 |       199 |       197 |       198 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        42 |       227 |       434 |       632 |       735 |       814 |       814 |        91 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       289 |
|                    Δ                     |        -3 |      -186 |      -393 |      -591 |      -694 |      -773 |      -773 |       198 |
|              Improvement %               |         7 |        82 |        91 |        94 |        94 |        95 |        95 |       198 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        91 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       289 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        91 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       289 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        91 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       289 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       198 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       198 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        91 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       289 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       198 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       198 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       330 |       331 |       331 |       331 |       331 |       334 |       334 |        91 |
|                  jbird                   |       120 |       120 |       120 |       120 |       120 |       120 |       120 |       289 |
|                    Δ                     |      -210 |      -211 |      -211 |      -211 |      -211 |      -214 |      -214 |       198 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |       198 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        91 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       289 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       198 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       198 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        74 |        75 |        76 |        78 |        89 |       115 |     12677 |
|                  jbird                   |        20 |        21 |        21 |        22 |        23 |        28 |       858 |     39958 |
|                    Δ                     |       -53 |       -53 |       -54 |       -54 |       -55 |       -61 |       743 |     27281 |
|              Improvement %               |        73 |        72 |        72 |        71 |        71 |        69 |      -646 |     27281 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        75 |        77 |        78 |        79 |        91 |       107 |     12677 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        30 |       127 |     39958 |
|                    Δ                     |       -53 |       -53 |       -54 |       -54 |       -55 |       -61 |        20 |     27281 |
|              Improvement %               |        71 |        71 |        70 |        69 |        70 |        67 |       -19 |     27281 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        13 |        13 |        13 |        11 |         9 |     12677 |
|                  jbird                   |        49 |        48 |        47 |        45 |        44 |        36 |         1 |     39958 |
|                    Δ                     |        35 |        34 |        34 |        32 |        31 |        25 |        -8 |     27281 |
|              Improvement %               |       250 |       243 |       262 |       246 |       238 |       227 |       -89 |     27281 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        55 |        79 |       102 |       117 |       125 |       126 |     12677 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     39958 |
|                    Δ                     |         0 |       -22 |       -46 |       -69 |       -84 |       -92 |       -93 |     27281 |
|              Improvement %               |         0 |        40 |        58 |        68 |        72 |        74 |        74 |     27281 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12677 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39958 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     27281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27281 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12677 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39958 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     27281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27281 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12677 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39958 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     27281 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     27281 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12677 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     39958 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     27281 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     27281 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1152 |      1152 |      1153 |      1160 |      1160 |      1175 |      1321 |     12677 |
|                  jbird                   |       572 |       573 |       573 |       573 |       573 |       583 |       666 |     39958 |
|                    Δ                     |      -580 |      -579 |      -580 |      -587 |      -587 |      -592 |      -655 |     27281 |
|              Improvement %               |        50 |        50 |        50 |        51 |        51 |        50 |        50 |     27281 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12677 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39958 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     27281 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     27281 |

<p>
</details>

### Parse (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1692 |      1756 |      1785 |      1817 |      1960 |      2043 |      6934 |       548 |
|                  jbird                   |      1166 |      1200 |      1215 |      1248 |      1299 |      1497 |      3137 |       805 |
|                    Δ                     |      -526 |      -556 |      -570 |      -569 |      -661 |      -546 |     -3797 |       257 |
|              Improvement %               |        31 |        32 |        32 |        31 |        34 |        27 |        55 |       257 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1694 |      1759 |      1786 |      1815 |      1961 |      2044 |      2089 |       548 |
|                  jbird                   |      1168 |      1202 |      1217 |      1249 |      1300 |      1490 |      2235 |       805 |
|                    Δ                     |      -526 |      -557 |      -569 |      -566 |      -661 |      -554 |       146 |       257 |
|              Improvement %               |        31 |        32 |        32 |        31 |        34 |        27 |        -7 |       257 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       591 |       569 |       560 |       550 |       510 |       490 |       144 |       548 |
|                  jbird                   |       857 |       834 |       823 |       801 |       770 |       668 |       319 |       805 |
|                    Δ                     |       266 |       265 |       263 |       251 |       260 |       178 |       175 |       257 |
|              Improvement %               |        45 |        47 |        47 |        46 |        51 |        36 |       122 |       257 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       180 |       329 |       489 |       573 |       629 |       638 |       548 |
|                  jbird                   |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       805 |
|                    Δ                     |         1 |      -142 |      -291 |      -451 |      -535 |      -591 |      -600 |       257 |
|              Improvement %               |        -3 |        79 |        88 |        92 |        93 |        94 |        94 |       257 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    877408 |    877567 |    877567 |    877567 |    877567 |    877567 |    881504 |       548 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       805 |
|                    Δ                     |   -877408 |   -877567 |   -877567 |   -877567 |   -877567 |   -877567 |   -881504 |       257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       257 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9368 |      9369 |      9369 |      9369 |      9369 |      9369 |      9369 |       548 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       805 |
|                    Δ                     |     -9368 |     -9369 |     -9369 |     -9369 |     -9369 |     -9369 |     -9369 |       257 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       257 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9412 |      9413 |      9413 |      9413 |      9413 |      9413 |      9413 |       548 |
|                  jbird                   |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |       805 |
|                    Δ                     |     -3755 |     -3756 |     -3756 |     -3756 |     -3756 |     -3756 |     -3756 |       257 |
|              Improvement %               |        40 |        40 |        40 |        40 |        40 |        40 |        40 |       257 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1276 |      1276 |      1276 |      1276 |      1276 |      1276 |      1280 |       548 |
|                  jbird                   |      3821 |      3821 |      3821 |      3821 |      3821 |      3821 |      3821 |       805 |
|                    Δ                     |      2545 |      2545 |      2545 |      2545 |      2545 |      2545 |      2541 |       257 |
|              Improvement %               |      -199 |      -199 |      -199 |      -199 |      -199 |      -199 |      -199 |       257 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        46 |       548 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       805 |
|                    Δ                     |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       257 |
|              Improvement %               |        40 |        40 |        40 |        40 |        40 |        40 |        39 |       257 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       548 |
|                  jbird                   |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |       805 |
|                    Δ                     |      5613 |      5613 |      5613 |      5613 |      5613 |      5613 |      5613 |       257 |
|              Improvement %               |    -12757 |    -12757 |    -12757 |    -12757 |    -12757 |    -12757 |    -12757 |       257 |

<p>
</details>

### Parse (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2527 |      2605 |      2660 |      2695 |      2724 |      2873 |      2902 |       376 |
|                  jbird                   |       323 |       329 |       337 |       346 |       354 |       437 |       543 |      2900 |
|                    Δ                     |     -2204 |     -2276 |     -2323 |     -2349 |     -2370 |     -2436 |     -2359 |      2524 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        85 |        81 |      2524 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2521 |      2607 |      2658 |      2695 |      2724 |      2882 |      2909 |       376 |
|                  jbird                   |       324 |       331 |       339 |       347 |       355 |       437 |       545 |      2900 |
|                    Δ                     |     -2197 |     -2276 |     -2319 |     -2348 |     -2369 |     -2445 |     -2364 |      2524 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        85 |        81 |      2524 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       396 |       384 |       376 |       371 |       367 |       348 |       345 |       376 |
|                  jbird                   |      3099 |      3037 |      2967 |      2895 |      2825 |      2287 |      1840 |      2900 |
|                    Δ                     |      2703 |      2653 |      2591 |      2524 |      2458 |      1939 |      1495 |      2524 |
|              Improvement %               |       683 |       691 |       689 |       680 |       670 |       557 |       433 |      2524 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        59 |        86 |       111 |       127 |       136 |       138 |       376 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      2900 |
|                    Δ                     |         0 |       -26 |       -53 |       -78 |       -94 |      -103 |      -105 |      2524 |
|              Improvement %               |         0 |        44 |        62 |        70 |        74 |        76 |        76 |      2524 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    233392 |    233471 |    233471 |    233471 |    233471 |    233471 |    237488 |       376 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2900 |
|                    Δ                     |   -233392 |   -233471 |   -233471 |   -233471 |   -233471 |   -233471 |   -237488 |      2524 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2524 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1440 |      1440 |      1440 |      1440 |      1440 |      1440 |      1441 |       376 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2900 |
|                    Δ                     |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1441 |      2524 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2524 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     22224 |     22225 |     22225 |     22225 |     22225 |     22225 |     22225 |       376 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      2900 |
|                    Δ                     |    -21309 |    -21310 |    -21310 |    -21310 |    -21310 |    -21310 |    -21310 |      2524 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2524 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1070 |      1071 |      1071 |      1071 |      1071 |      1071 |      1074 |       376 |
|                  jbird                   |       278 |       278 |       278 |       278 |       278 |       278 |       278 |      2900 |
|                    Δ                     |      -792 |      -793 |      -793 |      -793 |      -793 |      -793 |      -796 |      2524 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |      2524 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     63321 |     63373 |     63406 |     63406 |     63439 |     63537 |     63725 |       376 |
|                  jbird                   |      7508 |      7512 |      7512 |      7512 |      7512 |      7528 |      7567 |      2900 |
|                    Δ                     |    -55813 |    -55861 |    -55894 |    -55894 |    -55927 |    -56009 |    -56158 |      2524 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        88 |      2524 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20784 |     20784 |     20784 |     20784 |     20784 |     20784 |     20784 |       376 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      2900 |
|                    Δ                     |    -19869 |    -19869 |    -19869 |    -19869 |    -19869 |    -19869 |    -19869 |      2524 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2524 |

<p>
</details>

### Parse (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2060 |      2122 |      2144 |      2165 |      2187 |      2290 |      2498 |       462 |
|                  jbird                   |      1393 |      1419 |      1432 |      1449 |      1461 |      1503 |      1600 |       695 |
|                    Δ                     |      -667 |      -703 |      -712 |      -716 |      -726 |      -787 |      -898 |       233 |
|              Improvement %               |        32 |        33 |        33 |        33 |        33 |        34 |        36 |       233 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2062 |      2124 |      2146 |      2167 |      2187 |      2292 |      2502 |       462 |
|                  jbird                   |      1394 |      1421 |      1433 |      1449 |      1462 |      1506 |      1603 |       695 |
|                    Δ                     |      -668 |      -703 |      -713 |      -718 |      -725 |      -786 |      -899 |       233 |
|              Improvement %               |        32 |        33 |        33 |        33 |        33 |        34 |        36 |       233 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       485 |       471 |       467 |       462 |       457 |       437 |       400 |       462 |
|                  jbird                   |       718 |       705 |       699 |       690 |       684 |       665 |       625 |       695 |
|                    Δ                     |       233 |       234 |       232 |       228 |       227 |       228 |       225 |       233 |
|              Improvement %               |        48 |        50 |        50 |        49 |        50 |        52 |        56 |       233 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       152 |       268 |       396 |       461 |       507 |       514 |       462 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       695 |
|                    Δ                     |         2 |      -116 |      -232 |      -360 |      -425 |      -471 |      -478 |       233 |
|              Improvement %               |        -6 |        76 |        87 |        91 |        92 |        93 |        93 |       233 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    830672 |    830975 |    830975 |    830975 |    830975 |    830975 |    834768 |       462 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |
|                    Δ                     |   -830672 |   -830975 |   -830975 |   -830975 |   -830975 |   -830975 |   -834768 |       233 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       233 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9291 |      9292 |      9292 |      9292 |      9292 |      9292 |      9292 |       462 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |
|                    Δ                     |     -9291 |     -9292 |     -9292 |     -9292 |     -9292 |     -9292 |     -9292 |       233 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       233 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9299 |      9300 |      9300 |      9300 |      9300 |      9300 |      9300 |       462 |
|                  jbird                   |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |       695 |
|                    Δ                     |     -1736 |     -1737 |     -1737 |     -1737 |     -1737 |     -1737 |     -1737 |       233 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |       233 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       871 |       871 |       871 |       871 |       871 |       871 |       875 |       462 |
|                  jbird                   |      2365 |      2365 |      2365 |      2365 |      2365 |      2365 |      2365 |       695 |
|                    Δ                     |      1494 |      1494 |      1494 |      1494 |      1494 |      1494 |      1490 |       233 |
|              Improvement %               |      -172 |      -172 |      -172 |      -172 |      -172 |      -172 |      -170 |       233 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        49 |        49 |        49 |        49 |        49 |        50 |        50 |       462 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       695 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       233 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        40 |        40 |       233 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       462 |
|                  jbird                   |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |       695 |
|                    Δ                     |      7555 |      7555 |      7555 |      7555 |      7555 |      7555 |      7555 |       233 |
|              Improvement %               |    -94438 |    -94438 |    -94438 |    -94438 |    -94438 |    -94438 |    -94438 |       233 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       219 |       228 |       234 |       248 |       263 |       308 |      6195 |      4063 |
|                  jbird                   |        51 |        55 |        56 |        56 |        56 |        63 |        92 |     17007 |
|                    Δ                     |      -168 |      -173 |      -178 |      -192 |      -207 |      -245 |     -6103 |     12944 |
|              Improvement %               |        77 |        76 |        76 |        77 |        79 |        80 |        99 |     12944 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       221 |       229 |       236 |       249 |       264 |       310 |       395 |      4063 |
|                  jbird                   |        53 |        56 |        57 |        58 |        58 |        65 |        96 |     17007 |
|                    Δ                     |      -168 |      -173 |      -179 |      -191 |      -206 |      -245 |      -299 |     12944 |
|              Improvement %               |        76 |        76 |        76 |        77 |        78 |        79 |        76 |     12944 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4557 |      4399 |      4275 |      4037 |      3809 |      3245 |       161 |      4063 |
|                  jbird                   |     19465 |     18335 |     18031 |     17807 |     17727 |     15783 |     10816 |     17007 |
|                    Δ                     |     14908 |     13936 |     13756 |     13770 |     13918 |     12538 |     10655 |     12944 |
|              Improvement %               |       327 |       317 |       322 |       341 |       365 |       386 |      6618 |     12944 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       122 |       210 |       299 |       354 |       382 |       388 |      4063 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     17007 |
|                    Δ                     |         0 |       -88 |      -176 |      -265 |      -320 |      -348 |      -354 |     12944 |
|              Improvement %               |         0 |        72 |        84 |        89 |        90 |        91 |        91 |     12944 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4063 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17007 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     12944 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12944 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4063 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17007 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     12944 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12944 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4063 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17007 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     12944 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     12944 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4063 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17007 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     12944 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     12944 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7068 |      7082 |      7082 |      7090 |      7098 |      7242 |      7302 |      4063 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1563 |      1732 |     17007 |
|                    Δ                     |     -5506 |     -5519 |     -5519 |     -5527 |     -5535 |     -5679 |     -5570 |     12944 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        76 |     12944 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4063 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17007 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12944 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     12944 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       337 |       346 |       352 |       359 |       368 |       391 |       413 |      2798 |
|                  jbird                   |        32 |        35 |        36 |        37 |        40 |        43 |        87 |     25434 |
|                    Δ                     |      -305 |      -311 |      -316 |      -322 |      -328 |      -348 |      -326 |     22636 |
|              Improvement %               |        91 |        90 |        90 |        90 |        89 |        89 |        79 |     22636 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       338 |       348 |       354 |       361 |       369 |       387 |       408 |      2798 |
|                  jbird                   |        34 |        36 |        37 |        39 |        41 |        45 |        88 |     25434 |
|                    Δ                     |      -304 |      -312 |      -317 |      -322 |      -328 |      -342 |      -320 |     22636 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        88 |        78 |     22636 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2970 |      2889 |      2839 |      2787 |      2717 |      2559 |      2424 |      2798 |
|                  jbird                   |     30849 |     28927 |     28143 |     26975 |     25327 |     23279 |     11533 |     25434 |
|                    Δ                     |     27879 |     26038 |     25304 |     24188 |     22610 |     20720 |      9109 |     22636 |
|              Improvement %               |       939 |       901 |       891 |       868 |       832 |       810 |       376 |     22636 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       118 |       210 |       295 |       351 |       384 |       384 |      2798 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     25434 |
|                    Δ                     |         0 |       -85 |      -177 |      -262 |      -318 |      -351 |      -351 |     22636 |
|              Improvement %               |         0 |        72 |        84 |        89 |        91 |        91 |        91 |     22636 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2798 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25434 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     22636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22636 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2798 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25434 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     22636 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22636 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2798 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25434 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     22636 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     22636 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2798 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     25434 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     22636 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     22636 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8938 |      8954 |      8962 |      8962 |      8987 |      9118 |      9160 |      2798 |
|                  jbird                   |       947 |       947 |       947 |       947 |       948 |       948 |      1036 |     25434 |
|                    Δ                     |     -7991 |     -8007 |     -8015 |     -8015 |     -8039 |     -8170 |     -8124 |     22636 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |     22636 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2798 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25434 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     22636 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     22636 |

<p>
</details>

### Parse (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4416 |      4795 |      5003 |      5211 |      5791 |      6751 |     45875 |    118825 |
|                  jbird                   |      4833 |      5167 |      5375 |      5543 |      5711 |      6167 |     33542 |    117285 |
|                    Δ                     |       417 |       372 |       372 |       332 |       -80 |      -584 |    -12333 |     -1540 |
|              Improvement %               |        -9 |        -8 |        -7 |        -6 |         1 |         9 |        27 |     -1540 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6000 |      6419 |      6667 |      6959 |      7419 |      8631 |     47584 |    118825 |
|                  jbird                   |      6375 |      6751 |      6959 |      7167 |      7375 |      8003 |     22583 |    117285 |
|                    Δ                     |       375 |       332 |       292 |       208 |       -44 |      -628 |    -25001 |     -1540 |
|              Improvement %               |        -6 |        -5 |        -4 |        -3 |         1 |         7 |        53 |     -1540 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       226 |       209 |       200 |       192 |       173 |       148 |        22 |    118825 |
|                  jbird                   |       207 |       194 |       186 |       180 |       175 |       162 |        30 |    117285 |
|                    Δ                     |       -19 |       -15 |       -14 |       -12 |         2 |        14 |         8 |     -1540 |
|              Improvement %               |        -8 |        -7 |        -7 |        -6 |         1 |         9 |        36 |     -1540 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       102 |       169 |       239 |       283 |       308 |       308 |    118825 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    117285 |
|                    Δ                     |         0 |       -69 |      -136 |      -206 |      -250 |      -275 |      -275 |     -1540 |
|              Improvement %               |         0 |        68 |        80 |        86 |        88 |        89 |        89 |     -1540 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1792 |      1792 |      1792 |      1792 |      1792 |      1792 |      5888 |    118825 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    117285 |
|                    Δ                     |     -1792 |     -1792 |     -1792 |     -1792 |     -1792 |     -1792 |     -5888 |     -1540 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1540 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        25 |    118825 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    117285 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -25 |     -1540 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -1540 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        28 |    118825 |
|                  jbird                   |        40 |        40 |        40 |        40 |        40 |        40 |        40 |    117285 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        12 |     -1540 |
|              Improvement %               |       -60 |       -60 |       -60 |       -60 |       -60 |       -60 |       -43 |     -1540 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        14 |    118825 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |    117285 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         3 |     -1540 |
|              Improvement %               |       -70 |       -70 |       -70 |       -70 |       -70 |       -70 |       -21 |     -1540 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       107 |       107 |       107 |       107 |       115 |       116 |       313 |    118825 |
|                  jbird                   |       128 |       129 |       129 |       129 |       129 |       129 |       149 |    117285 |
|                    Δ                     |        21 |        22 |        22 |        22 |        14 |        13 |      -164 |     -1540 |
|              Improvement %               |       -20 |       -21 |       -21 |       -21 |       -12 |       -11 |        52 |     -1540 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |    118825 |
|                  jbird                   |        40 |        40 |        40 |        40 |        40 |        40 |        40 |    117285 |
|                    Δ                     |        38 |        38 |        38 |        38 |        38 |        38 |        36 |     -1540 |
|              Improvement %               |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |      -900 |     -1540 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     68000 |     70975 |     72511 |     74303 |     76415 |     95295 |    118333 |     13067 |
|                  jbird                   |      7625 |      7959 |      8127 |      8215 |      8463 |      8919 |     32292 |     87187 |
|                    Δ                     |    -60375 |    -63016 |    -64384 |    -66088 |    -67952 |    -86376 |    -86041 |     74120 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        91 |        73 |     74120 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     69584 |     72511 |     74111 |     75967 |     78079 |     92991 |    120000 |     13067 |
|                  jbird                   |      9249 |      9631 |      9791 |      9919 |     10215 |     10839 |     25708 |     87187 |
|                    Δ                     |    -60335 |    -62880 |    -64320 |    -66048 |    -67864 |    -82152 |    -94292 |     74120 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        88 |        79 |     74120 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        13 |        13 |        10 |         8 |     13067 |
|                  jbird                   |       131 |       126 |       123 |       122 |       118 |       112 |        31 |     87187 |
|                    Δ                     |       116 |       112 |       109 |       109 |       105 |       102 |        23 |     74120 |
|              Improvement %               |       773 |       800 |       779 |       838 |       808 |      1020 |       288 |     74120 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       244 |       449 |       663 |       786 |       865 |       877 |     13067 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     87187 |
|                    Δ                     |         0 |      -211 |      -416 |      -630 |      -753 |      -832 |      -844 |     74120 |
|              Improvement %               |         0 |        86 |        93 |        95 |        96 |        96 |        96 |     74120 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     13067 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87187 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     74120 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74120 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     13067 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87187 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     74120 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     74120 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     13067 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87187 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     74120 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     74120 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     13067 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     87187 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     74120 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     74120 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1866 |      1875 |      1883 |      1890 |      1898 |      2043 |      2094 |     13067 |
|                  jbird                   |       207 |       207 |       207 |       207 |       207 |       207 |       249 |     87187 |
|                    Δ                     |     -1659 |     -1668 |     -1676 |     -1683 |     -1691 |     -1836 |     -1845 |     74120 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        88 |     74120 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     13067 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87187 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     74120 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     74120 |

<p>
</details>

### Parse (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2623 |      2746 |      2802 |      2847 |      2892 |      2955 |      3056 |       357 |
|                  jbird                   |      1830 |      1888 |      1965 |      1992 |      2011 |      2066 |      2230 |       513 |
|                    Δ                     |      -793 |      -858 |      -837 |      -855 |      -881 |      -889 |      -826 |       156 |
|              Improvement %               |        30 |        31 |        30 |        30 |        30 |        30 |        27 |       156 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2625 |      2746 |      2802 |      2847 |      2892 |      2955 |      3058 |       357 |
|                  jbird                   |      1832 |      1889 |      1967 |      1993 |      2013 |      2068 |      2233 |       513 |
|                    Δ                     |      -793 |      -857 |      -835 |      -854 |      -879 |      -887 |      -825 |       156 |
|              Improvement %               |        30 |        31 |        30 |        30 |        30 |        30 |        27 |       156 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       381 |       364 |       357 |       351 |       346 |       339 |       327 |       357 |
|                  jbird                   |       546 |       530 |       509 |       502 |       497 |       484 |       448 |       513 |
|                    Δ                     |       165 |       166 |       152 |       151 |       151 |       145 |       121 |       156 |
|              Improvement %               |        43 |        46 |        43 |        43 |        44 |        43 |        37 |       156 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       188 |       334 |       492 |       587 |       634 |       643 |       357 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       513 |
|                    Δ                     |         4 |      -150 |      -296 |      -454 |      -549 |      -596 |      -605 |       156 |
|              Improvement %               |       -12 |        80 |        89 |        92 |        94 |        94 |        94 |       156 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1335360 |   1336319 |   1336319 |   1336319 |   1336319 |   1336319 |   1339456 |       357 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                    Δ                     |  -1335360 |  -1336319 |  -1336319 |  -1336319 |  -1336319 |  -1336319 |  -1339456 |       156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       156 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     15130 |     15131 |     15131 |     15131 |     15131 |     15131 |     15131 |       357 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                    Δ                     |    -15130 |    -15131 |    -15131 |    -15131 |    -15131 |    -15131 |    -15131 |       156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       156 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       357 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       513 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       156 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1344 |      1345 |      1345 |      1345 |      1345 |      1345 |      1348 |       357 |
|                  jbird                   |      4042 |      4042 |      4042 |      4042 |      4042 |      4042 |      4042 |       513 |
|                    Δ                     |      2698 |      2697 |      2697 |      2697 |      2697 |      2697 |      2694 |       156 |
|              Improvement %               |      -201 |      -201 |      -201 |      -201 |      -201 |      -201 |      -200 |       156 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        77 |        77 |       357 |
|                  jbird                   |        46 |        46 |        46 |        46 |        46 |        46 |        47 |       513 |
|                    Δ                     |       -30 |       -30 |       -30 |       -30 |       -30 |       -31 |       -30 |       156 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        40 |        39 |       156 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       357 |
|                  jbird                   |     14903 |     14903 |     14903 |     14903 |     14903 |     14903 |     14903 |       513 |
|                    Δ                     |     14901 |     14901 |     14901 |     14901 |     14901 |     14901 |     14901 |       156 |
|              Improvement %               |   -745050 |   -745050 |   -745050 |   -745050 |   -745050 |   -745050 |   -745050 |       156 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1765 |      1809 |      1847 |      1872 |      1888 |      1916 |      1958 |       542 |
|                  jbird                   |       624 |       640 |       647 |       654 |       666 |       703 |       772 |      1532 |
|                    Δ                     |     -1141 |     -1169 |     -1200 |     -1218 |     -1222 |     -1213 |     -1186 |       990 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        63 |        61 |       990 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1767 |      1810 |      1846 |      1873 |      1888 |      1911 |      1951 |       542 |
|                  jbird                   |       626 |       642 |       649 |       656 |       666 |       699 |       775 |      1532 |
|                    Δ                     |     -1141 |     -1168 |     -1197 |     -1217 |     -1222 |     -1212 |     -1176 |       990 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        63 |        60 |       990 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       567 |       553 |       542 |       534 |       530 |       522 |       511 |       542 |
|                  jbird                   |      1602 |      1564 |      1547 |      1530 |      1502 |      1423 |      1296 |      1532 |
|                    Δ                     |      1035 |      1011 |      1005 |       996 |       972 |       901 |       785 |       990 |
|              Improvement %               |       183 |       183 |       185 |       187 |       183 |       173 |       154 |       990 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       145 |       257 |       366 |       435 |       478 |       484 |       542 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1532 |
|                    Δ                     |         0 |      -110 |      -222 |      -331 |      -400 |      -443 |      -449 |       990 |
|              Improvement %               |         0 |        76 |        86 |        90 |        92 |        93 |        93 |       990 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       542 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       990 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       990 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       542 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       990 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       990 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       542 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1532 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       990 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       990 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       542 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1532 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       990 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       990 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        45 |       542 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |      1532 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       990 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |       990 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       542 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1532 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       990 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       990 |

<p>
</details>

### Parse (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       467 |       481 |       487 |       494 |       503 |       525 |       559 |      2031 |
|                  jbird                   |       150 |       154 |       155 |       157 |       166 |       180 |       252 |      6236 |
|                    Δ                     |      -317 |      -327 |      -332 |      -337 |      -337 |      -345 |      -307 |      4205 |
|              Improvement %               |        68 |        68 |        68 |        68 |        67 |        66 |        55 |      4205 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       469 |       483 |       489 |       495 |       504 |       523 |       562 |      2031 |
|                  jbird                   |       151 |       155 |       157 |       159 |       168 |       178 |       254 |      6236 |
|                    Δ                     |      -318 |      -328 |      -332 |      -336 |      -336 |      -345 |      -308 |      4205 |
|              Improvement %               |        68 |        68 |        68 |        68 |        67 |        66 |        55 |      4205 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2142 |      2081 |      2055 |      2027 |      1987 |      1906 |      1789 |      2031 |
|                  jbird                   |      6680 |      6511 |      6455 |      6359 |      6035 |      5547 |      3972 |      6236 |
|                    Δ                     |      4538 |      4430 |      4400 |      4332 |      4048 |      3641 |      2183 |      4205 |
|              Improvement %               |       212 |       213 |       214 |       214 |       204 |       191 |       122 |      4205 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       168 |       312 |       454 |       541 |       591 |       591 |      2031 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      6236 |
|                    Δ                     |         0 |      -135 |      -279 |      -421 |      -508 |      -558 |      -558 |      4205 |
|              Improvement %               |         0 |        80 |        89 |        93 |        94 |        94 |        94 |      4205 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    233392 |    233471 |    233471 |    233471 |    233471 |    233471 |    237488 |      2031 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6236 |
|                    Δ                     |   -233392 |   -233471 |   -233471 |   -233471 |   -233471 |   -233471 |   -237488 |      4205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4205 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1440 |      1440 |      1440 |      1440 |      1440 |      1440 |      1441 |      2031 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6236 |
|                    Δ                     |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1441 |      4205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4205 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1447 |      1447 |      1447 |      1447 |      1447 |      1447 |      1448 |      2031 |
|                  jbird                   |       914 |       914 |       914 |       914 |       914 |       914 |       914 |      6236 |
|                    Δ                     |      -533 |      -533 |      -533 |      -533 |      -533 |      -533 |      -534 |      4205 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |      4205 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       258 |       258 |       258 |       258 |       258 |       258 |       262 |      2031 |
|                  jbird                   |       277 |       277 |       277 |       277 |       277 |       277 |       277 |      6236 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        15 |      4205 |
|              Improvement %               |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -6 |      4205 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11319 |     11362 |     11379 |     11395 |     11420 |     11551 |     11586 |      2031 |
|                  jbird                   |      3682 |      3684 |      3684 |      3684 |      3684 |      3701 |      3706 |      6236 |
|                    Δ                     |     -7637 |     -7678 |     -7695 |     -7711 |     -7736 |     -7850 |     -7880 |      4205 |
|              Improvement %               |        67 |        68 |        68 |        68 |        68 |        68 |        68 |      4205 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2031 |
|                  jbird                   |       914 |       914 |       914 |       914 |       914 |       914 |       914 |      6236 |
|                    Δ                     |       907 |       907 |       907 |       907 |       907 |       907 |       907 |      4205 |
|              Improvement %               |    -12957 |    -12957 |    -12957 |    -12957 |    -12957 |    -12957 |    -12957 |      4205 |

<p>
</details>

