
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
|                foundation                |      2368 |      2415 |      2447 |      2486 |      2521 |      2574 |      2629 |       407 |
|                  jbird                   |       893 |       916 |       931 |       952 |       971 |      1257 |      1452 |      1054 |
|                    Δ                     |     -1475 |     -1499 |     -1516 |     -1534 |     -1550 |     -1317 |     -1177 |       647 |
|              Improvement %               |        62 |        62 |        62 |        62 |        61 |        51 |        45 |       647 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2370 |      2417 |      2447 |      2486 |      2525 |      2568 |      2622 |       407 |
|                  jbird                   |       895 |       919 |       932 |       953 |       970 |      1261 |      1457 |      1054 |
|                    Δ                     |     -1475 |     -1498 |     -1515 |     -1533 |     -1555 |     -1307 |     -1165 |       647 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        51 |        44 |       647 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       422 |       414 |       409 |       402 |       397 |       389 |       380 |       407 |
|                  jbird                   |      1120 |      1091 |      1075 |      1051 |      1031 |       795 |       689 |      1054 |
|                    Δ                     |       698 |       677 |       666 |       649 |       634 |       406 |       309 |       647 |
|              Improvement %               |       165 |       164 |       163 |       161 |       160 |       104 |        81 |       647 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       207 |       385 |       566 |       664 |       729 |       737 |       407 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1054 |
|                    Δ                     |         1 |      -173 |      -351 |      -532 |      -630 |      -695 |      -703 |       647 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |       647 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       407 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       647 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       407 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       647 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       407 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1054 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       647 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       647 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       407 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1054 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       647 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       647 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       407 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1054 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       647 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       647 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       407 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1054 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       647 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       647 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2423 |      2476 |      2503 |      2542 |      2568 |      2779 |      2821 |       397 |
|                  jbird                   |       972 |      1000 |      1015 |      1033 |      1049 |      1079 |      7255 |       973 |
|                    Δ                     |     -1451 |     -1476 |     -1488 |     -1509 |     -1519 |     -1700 |      4434 |       576 |
|              Improvement %               |        60 |        60 |        59 |        59 |        59 |        61 |      -157 |       576 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2425 |      2480 |      2507 |      2540 |      2564 |      2779 |      2816 |       397 |
|                  jbird                   |       973 |      1002 |      1017 |      1034 |      1049 |      1074 |      1259 |       973 |
|                    Δ                     |     -1452 |     -1478 |     -1490 |     -1506 |     -1515 |     -1705 |     -1557 |       576 |
|              Improvement %               |        60 |        60 |        59 |        59 |        59 |        61 |        55 |       576 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       413 |       404 |       400 |       394 |       390 |       360 |       354 |       397 |
|                  jbird                   |      1029 |      1000 |       985 |       968 |       954 |       927 |       138 |       973 |
|                    Δ                     |       616 |       596 |       585 |       574 |       564 |       567 |      -216 |       576 |
|              Improvement %               |       149 |       148 |       146 |       146 |       145 |       158 |       -61 |       576 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       202 |       374 |       549 |       654 |       715 |       723 |       397 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       973 |
|                    Δ                     |         1 |      -168 |      -340 |      -515 |      -620 |      -681 |      -689 |       576 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       576 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       397 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       973 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       576 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       576 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       397 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       973 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       576 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       576 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       397 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       973 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       576 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       576 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       397 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       973 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       576 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       576 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        67 |       397 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       973 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -39 |       576 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        58 |       576 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       397 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       973 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       576 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       576 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       595 |       611 |       620 |       630 |       644 |       669 |       690 |      1596 |
|                  jbird                   |       226 |       233 |       239 |       289 |       306 |       327 |      6184 |      3831 |
|                    Δ                     |      -369 |      -378 |      -381 |      -341 |      -338 |      -342 |      5494 |      2235 |
|              Improvement %               |        62 |        62 |        61 |        54 |        52 |        51 |      -796 |      2235 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       596 |       613 |       622 |       632 |       643 |       665 |       693 |      1596 |
|                  jbird                   |       228 |       235 |       241 |       291 |       308 |       328 |       369 |      3831 |
|                    Δ                     |      -368 |      -378 |      -381 |      -341 |      -335 |      -337 |      -324 |      2235 |
|              Improvement %               |        62 |        62 |        61 |        54 |        52 |        51 |        47 |      2235 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1682 |      1636 |      1614 |      1587 |      1555 |      1496 |      1450 |      1596 |
|                  jbird                   |      4426 |      4287 |      4191 |      3465 |      3269 |      3055 |       162 |      3831 |
|                    Δ                     |      2744 |      2651 |      2577 |      1878 |      1714 |      1559 |     -1288 |      2235 |
|              Improvement %               |       163 |       162 |       160 |       118 |       110 |       104 |       -89 |      2235 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       206 |       384 |       554 |       660 |       722 |       731 |      1596 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3831 |
|                    Δ                     |         1 |      -174 |      -352 |      -522 |      -628 |      -690 |      -699 |      2235 |
|              Improvement %               |        -3 |        84 |        92 |        94 |        95 |        96 |        96 |      2235 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1596 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3831 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2235 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2235 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1596 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3831 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2235 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2235 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1596 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3831 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2235 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2235 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1596 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3831 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2235 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2235 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16165 |     16220 |     16228 |     16245 |     16269 |     16646 |     16723 |      1596 |
|                  jbird                   |      6438 |      6439 |      6443 |      6443 |      6451 |      6496 |      6621 |      3831 |
|                    Δ                     |     -9727 |     -9781 |     -9785 |     -9802 |     -9818 |    -10150 |    -10102 |      2235 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |      2235 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1596 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3831 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2235 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2235 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       611 |       629 |       638 |       653 |       670 |       706 |       733 |      1545 |
|                  jbird                   |       247 |       256 |       260 |       266 |       273 |       300 |       333 |      3753 |
|                    Δ                     |      -364 |      -373 |      -378 |      -387 |      -397 |      -406 |      -400 |      2208 |
|              Improvement %               |        60 |        59 |        59 |        59 |        59 |        58 |        55 |      2208 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       613 |       630 |       640 |       654 |       670 |       707 |       736 |      1545 |
|                  jbird                   |       248 |       258 |       262 |       268 |       275 |       300 |       327 |      3753 |
|                    Δ                     |      -365 |      -372 |      -378 |      -386 |      -395 |      -407 |      -409 |      2208 |
|              Improvement %               |        60 |        59 |        59 |        59 |        59 |        58 |        56 |      2208 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1637 |      1592 |      1568 |      1533 |      1493 |      1418 |      1364 |      1545 |
|                  jbird                   |      4055 |      3909 |      3841 |      3763 |      3669 |      3339 |      3002 |      3753 |
|                    Δ                     |      2418 |      2317 |      2273 |      2230 |      2176 |      1921 |      1638 |      2208 |
|              Improvement %               |       148 |       146 |       145 |       145 |       146 |       135 |       120 |      2208 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       197 |       367 |       542 |       645 |       700 |       708 |      1545 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3753 |
|                    Δ                     |         1 |      -165 |      -335 |      -510 |      -613 |      -668 |      -676 |      2208 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |      2208 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1545 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3753 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2208 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2208 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1545 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3753 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2208 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2208 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1545 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3753 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2208 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2208 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1545 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3753 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2208 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2208 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16412 |     16474 |     16482 |     16507 |     16523 |     16826 |     16959 |      1545 |
|                  jbird                   |      6747 |      6750 |      6754 |      6754 |      6767 |      6812 |      6934 |      3753 |
|                    Δ                     |     -9665 |     -9724 |     -9728 |     -9753 |     -9756 |    -10014 |    -10025 |      2208 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      2208 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1545 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3753 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2208 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2208 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1208 |      1235 |      1249 |      1268 |      1285 |      1333 |      1391 |       795 |
|                  jbird                   |       458 |       468 |       476 |       485 |       494 |       520 |       563 |      2074 |
|                    Δ                     |      -750 |      -767 |      -773 |      -783 |      -791 |      -813 |      -828 |      1279 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        61 |        60 |      1279 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1210 |      1238 |      1251 |      1268 |      1285 |      1330 |      1394 |       795 |
|                  jbird                   |       460 |       470 |       478 |       487 |       495 |       518 |       566 |      2074 |
|                    Δ                     |      -750 |      -768 |      -773 |      -781 |      -790 |      -812 |      -828 |      1279 |
|              Improvement %               |        62 |        62 |        62 |        62 |        61 |        61 |        59 |      1279 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       828 |       810 |       801 |       789 |       779 |       750 |       719 |       795 |
|                  jbird                   |      2184 |      2139 |      2099 |      2063 |      2025 |      1922 |      1778 |      2074 |
|                    Δ                     |      1356 |      1329 |      1298 |      1274 |      1246 |      1172 |      1059 |      1279 |
|              Improvement %               |       164 |       164 |       162 |       161 |       160 |       156 |       147 |      1279 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       205 |       373 |       546 |       652 |       720 |       720 |       795 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2074 |
|                    Δ                     |         0 |      -172 |      -340 |      -513 |      -619 |      -687 |      -687 |      1279 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        95 |      1279 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       795 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       795 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       795 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2074 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1279 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1279 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       795 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2074 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1279 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1279 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        33 |        33 |       795 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2074 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1279 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        61 |        61 |      1279 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       795 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2074 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1279 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1279 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1237 |      1268 |      1283 |      1300 |      1323 |      1406 |      1444 |       774 |
|                  jbird                   |       490 |       505 |       514 |       523 |       534 |       558 |       607 |      1924 |
|                    Δ                     |      -747 |      -763 |      -769 |      -777 |      -789 |      -848 |      -837 |      1150 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        58 |      1150 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1239 |      1270 |      1285 |      1303 |      1321 |      1407 |      1447 |       774 |
|                  jbird                   |       492 |       507 |       516 |       525 |       535 |       557 |       610 |      1924 |
|                    Δ                     |      -747 |      -763 |      -769 |      -778 |      -786 |      -850 |      -837 |      1150 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        58 |      1150 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       808 |       789 |       780 |       769 |       756 |       712 |       692 |       774 |
|                  jbird                   |      2040 |      1981 |      1946 |      1912 |      1875 |      1794 |      1649 |      1924 |
|                    Δ                     |      1232 |      1192 |      1166 |      1143 |      1119 |      1082 |       957 |      1150 |
|              Improvement %               |       152 |       151 |       149 |       149 |       148 |       152 |       138 |      1150 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       201 |       368 |       538 |       639 |       698 |       707 |       774 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      1924 |
|                    Δ                     |         0 |      -168 |      -335 |      -505 |      -606 |      -665 |      -674 |      1150 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        95 |      1150 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       774 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1924 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1150 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1150 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       774 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1924 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1150 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1150 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       774 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1924 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1150 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1150 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       774 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1924 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1150 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1150 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       774 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1924 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1150 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        59 |        59 |      1150 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       774 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1924 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1150 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1150 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12246 |     12378 |     12444 |     12501 |     12640 |     13280 |     13280 |        81 |
|                  jbird                   |      4502 |      4637 |      4682 |      4747 |      4809 |      4952 |      5119 |       213 |
|                    Δ                     |     -7744 |     -7741 |     -7762 |     -7754 |     -7831 |     -8328 |     -8161 |       132 |
|              Improvement %               |        63 |        63 |        62 |        62 |        62 |        63 |        61 |       132 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12242 |     12378 |     12435 |     12493 |     12632 |     13276 |     13276 |        81 |
|                  jbird                   |      4504 |      4637 |      4682 |      4747 |      4809 |      4948 |      5122 |       213 |
|                    Δ                     |     -7738 |     -7741 |     -7753 |     -7746 |     -7823 |     -8328 |     -8154 |       132 |
|              Improvement %               |        63 |        63 |        62 |        62 |        62 |        63 |        61 |       132 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        82 |        81 |        80 |        80 |        79 |        75 |        75 |        81 |
|                  jbird                   |       222 |       216 |       214 |       211 |       208 |       202 |       195 |       213 |
|                    Δ                     |       140 |       135 |       134 |       131 |       129 |       127 |       120 |       132 |
|              Improvement %               |       171 |       167 |       168 |       164 |       163 |       169 |       160 |       132 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        40 |       222 |       386 |       563 |       668 |       738 |       738 |        81 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       213 |
|                    Δ                     |         4 |      -176 |      -340 |      -517 |      -622 |      -692 |      -692 |       132 |
|              Improvement %               |       -10 |        79 |        88 |        92 |        93 |        94 |        94 |       132 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        81 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        81 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        81 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       213 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       132 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       132 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        81 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       213 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       132 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       132 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       322 |       323 |       323 |       323 |       323 |       326 |       326 |        81 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       213 |
|                    Δ                     |      -194 |      -195 |      -195 |      -195 |      -195 |      -197 |      -196 |       132 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       132 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        81 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       213 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       132 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       132 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12400 |     12648 |     12739 |     12943 |     13566 |     14890 |     14890 |        78 |
|                  jbird                   |      4933 |      5059 |      5120 |      5181 |      5259 |      5382 |      5492 |       195 |
|                    Δ                     |     -7467 |     -7589 |     -7619 |     -7762 |     -8307 |     -9508 |     -9398 |       117 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        64 |        63 |       117 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12390 |     12640 |     12730 |     12943 |     13566 |     14883 |     14883 |        78 |
|                  jbird                   |      4927 |      5063 |      5120 |      5181 |      5259 |      5386 |      5484 |       195 |
|                    Δ                     |     -7463 |     -7577 |     -7610 |     -7762 |     -8307 |     -9497 |     -9399 |       117 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        64 |        63 |       117 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        81 |        79 |        79 |        77 |        74 |        67 |        67 |        78 |
|                  jbird                   |       203 |       198 |       195 |       193 |       190 |       186 |       182 |       195 |
|                    Δ                     |       122 |       119 |       116 |       116 |       116 |       119 |       115 |       117 |
|              Improvement %               |       151 |       151 |       147 |       151 |       157 |       178 |       172 |       117 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        48 |       211 |       374 |       545 |       651 |       712 |       712 |        78 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |        -4 |      -165 |      -328 |      -499 |      -605 |      -666 |      -666 |       117 |
|              Improvement %               |         8 |        78 |        88 |        92 |        93 |        94 |        94 |       117 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        78 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       117 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       117 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        78 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       117 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       117 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        78 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       195 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       117 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       117 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        78 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       195 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       117 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       117 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       328 |       328 |       328 |       330 |       330 |        78 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |      -194 |      -194 |      -194 |      -193 |      -193 |      -194 |      -194 |       117 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       117 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        78 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       195 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       117 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       117 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       158 |       160 |       166 |       173 |       186 |       207 |      6021 |
|                  jbird                   |        58 |        60 |        60 |        62 |        64 |        78 |       106 |     15393 |
|                    Δ                     |       -94 |       -98 |      -100 |      -104 |      -109 |      -108 |      -101 |      9372 |
|              Improvement %               |        62 |        62 |        62 |        63 |        63 |        58 |        49 |      9372 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       153 |       159 |       162 |       167 |       174 |       185 |       201 |      6021 |
|                  jbird                   |        59 |        61 |        62 |        64 |        66 |        79 |       100 |     15393 |
|                    Δ                     |       -94 |       -98 |      -100 |      -103 |      -108 |      -106 |      -101 |      9372 |
|              Improvement %               |        61 |        62 |        62 |        62 |        62 |        57 |        50 |      9372 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6597 |      6351 |      6243 |      6047 |      5795 |      5375 |      4821 |      6021 |
|                  jbird                   |     17366 |     16783 |     16559 |     16135 |     15687 |     12887 |      9397 |     15393 |
|                    Δ                     |     10769 |     10432 |     10316 |     10088 |      9892 |      7512 |      4576 |      9372 |
|              Improvement %               |       163 |       164 |       165 |       167 |       171 |       140 |        95 |      9372 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       203 |       378 |       554 |       662 |       726 |       726 |      6021 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15393 |
|                    Δ                     |         0 |      -171 |      -346 |      -522 |      -630 |      -694 |      -694 |      9372 |
|              Improvement %               |         0 |        84 |        92 |        94 |        95 |        96 |        96 |      9372 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6021 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15393 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9372 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9372 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6021 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15393 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      9372 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9372 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6021 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15393 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      9372 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      9372 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6021 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15393 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      9372 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      9372 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4068 |      4102 |      4112 |      4125 |      4137 |      4219 |      4275 |      6021 |
|                  jbird                   |      1629 |      1630 |      1631 |      1631 |      1632 |      1650 |      1681 |     15393 |
|                    Δ                     |     -2439 |     -2472 |     -2481 |     -2494 |     -2505 |     -2569 |     -2594 |      9372 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        61 |      9372 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6021 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15393 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      9372 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      9372 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       156 |       162 |       164 |       169 |       176 |       194 |       220 |      5871 |
|                  jbird                   |        63 |        65 |        65 |        67 |        69 |        83 |       112 |     14278 |
|                    Δ                     |       -93 |       -97 |       -99 |      -102 |      -107 |      -111 |      -108 |      8407 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        57 |        49 |      8407 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       158 |       164 |       166 |       170 |       178 |       195 |       214 |      5871 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        85 |       105 |     14278 |
|                    Δ                     |       -94 |       -98 |       -99 |      -101 |      -107 |      -110 |      -109 |      8407 |
|              Improvement %               |        59 |        60 |        60 |        59 |        60 |        56 |        51 |      8407 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6409 |      6175 |      6087 |      5931 |      5683 |      5163 |      4535 |      5871 |
|                  jbird                   |     15936 |     15511 |     15319 |     14847 |     14471 |     11999 |      8909 |     14278 |
|                    Δ                     |      9527 |      9336 |      9232 |      8916 |      8788 |      6836 |      4374 |      8407 |
|              Improvement %               |       149 |       151 |       152 |       150 |       155 |       132 |        96 |      8407 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       197 |       368 |       545 |       646 |       705 |       714 |      5871 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14278 |
|                    Δ                     |         0 |      -165 |      -336 |      -513 |      -614 |      -673 |      -682 |      8407 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        96 |      8407 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5871 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14278 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8407 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8407 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5871 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14278 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8407 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8407 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5871 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14278 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      8407 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8407 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5871 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14278 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      8407 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      8407 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4131 |      4166 |      4178 |      4188 |      4207 |      4272 |      4340 |      5871 |
|                  jbird                   |      1707 |      1708 |      1709 |      1709 |      1710 |      1726 |      1760 |     14278 |
|                    Δ                     |     -2424 |     -2458 |     -2469 |     -2479 |     -2497 |     -2546 |     -2580 |      8407 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      8407 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5871 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14278 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      8407 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      8407 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       245 |       257 |       264 |       271 |       278 |       311 |       338 |      3716 |
|                  jbird                   |        61 |        66 |        70 |        73 |        75 |        85 |       126 |     13693 |
|                    Δ                     |      -184 |      -191 |      -194 |      -198 |      -203 |      -226 |      -212 |      9977 |
|              Improvement %               |        75 |        74 |        73 |        73 |        73 |        73 |        63 |      9977 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       247 |       259 |       266 |       273 |       280 |       312 |       332 |      3716 |
|                  jbird                   |        63 |        68 |        71 |        74 |        77 |        86 |       129 |     13693 |
|                    Δ                     |      -184 |      -191 |      -195 |      -199 |      -203 |      -226 |      -203 |      9977 |
|              Improvement %               |        74 |        74 |        73 |        73 |        72 |        72 |        61 |      9977 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4083 |      3895 |      3791 |      3697 |      3601 |      3223 |      2959 |      3716 |
|                  jbird                   |     16327 |     15111 |     14367 |     13775 |     13335 |     11815 |      7937 |     13693 |
|                    Δ                     |     12244 |     11216 |     10576 |     10078 |      9734 |      8592 |      4978 |      9977 |
|              Improvement %               |       300 |       288 |       279 |       273 |       270 |       267 |       168 |      9977 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       106 |       182 |       259 |       303 |       331 |       335 |      3716 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     13693 |
|                    Δ                     |         0 |       -74 |      -150 |      -227 |      -271 |      -299 |      -303 |      9977 |
|              Improvement %               |         0 |        70 |        82 |        88 |        89 |        90 |        90 |      9977 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3716 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13693 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |      9977 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9977 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3716 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13693 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |      9977 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9977 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3716 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13693 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |      9977 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |      9977 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3716 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13693 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |      9977 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |      9977 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8545 |      8577 |      8577 |      8577 |      8593 |      8618 |      8678 |      3716 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2211 |     13693 |
|                    Δ                     |     -6591 |     -6622 |     -6622 |     -6622 |     -6638 |     -6648 |     -6467 |      9977 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        75 |      9977 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3716 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13693 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      9977 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      9977 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10140 |     10330 |     10412 |     10469 |     10543 |     10983 |     10983 |        96 |
|                  jbird                   |      3193 |      3326 |      3373 |      3416 |      3457 |      3549 |      3686 |       296 |
|                    Δ                     |     -6947 |     -7004 |     -7039 |     -7053 |     -7086 |     -7434 |     -7297 |       200 |
|              Improvement %               |        69 |        68 |        68 |        67 |        67 |        68 |        66 |       200 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10138 |     10322 |     10412 |     10461 |     10543 |     10979 |     10979 |        96 |
|                  jbird                   |      3195 |      3328 |      3375 |      3416 |      3455 |      3553 |      3679 |       296 |
|                    Δ                     |     -6943 |     -6994 |     -7037 |     -7045 |     -7088 |     -7426 |     -7300 |       200 |
|              Improvement %               |        68 |        68 |        68 |        67 |        67 |        68 |        66 |       200 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        99 |        97 |        96 |        96 |        95 |        91 |        91 |        96 |
|                  jbird                   |       313 |       301 |       296 |       293 |       289 |       282 |       271 |       296 |
|                    Δ                     |       214 |       204 |       200 |       197 |       194 |       191 |       180 |       200 |
|              Improvement %               |       216 |       210 |       208 |       205 |       204 |       210 |       198 |       200 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        40 |       241 |       448 |       649 |       777 |       857 |       857 |        96 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       296 |
|                    Δ                     |        -3 |      -202 |      -409 |      -610 |      -738 |      -818 |      -818 |       200 |
|              Improvement %               |         8 |        84 |        91 |        94 |        95 |        95 |        95 |       200 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        96 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       296 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       200 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       200 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        96 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       296 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       200 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       200 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        96 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       296 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       200 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       200 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        96 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       296 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       200 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       200 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       317 |       317 |       317 |       317 |       317 |       321 |       321 |        96 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       296 |
|                    Δ                     |      -201 |      -201 |      -201 |      -201 |      -201 |      -205 |      -204 |       200 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        64 |        64 |       200 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        96 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       296 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       200 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       200 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        73 |        74 |        75 |        75 |        87 |       110 |     12813 |
|                  jbird                   |        20 |        21 |        21 |        22 |        22 |        30 |        69 |     40240 |
|                    Δ                     |       -53 |       -52 |       -53 |       -53 |       -53 |       -57 |       -41 |     27427 |
|              Improvement %               |        73 |        71 |        72 |        71 |        71 |        66 |        37 |     27427 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        75 |        76 |        76 |        77 |        88 |       103 |     12813 |
|                  jbird                   |        22 |        22 |        22 |        24 |        24 |        32 |        62 |     40240 |
|                    Δ                     |       -52 |       -53 |       -54 |       -52 |       -53 |       -56 |       -41 |     27427 |
|              Improvement %               |        70 |        71 |        71 |        68 |        69 |        64 |        40 |     27427 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        13 |        13 |        11 |         9 |     12813 |
|                  jbird                   |        50 |        49 |        48 |        46 |        45 |        34 |        14 |     40240 |
|                    Δ                     |        36 |        35 |        34 |        33 |        32 |        23 |         5 |     27427 |
|              Improvement %               |       257 |       250 |       243 |       254 |       246 |       209 |        56 |     27427 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        55 |        78 |       102 |       116 |       124 |       126 |     12813 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40240 |
|                    Δ                     |         0 |       -23 |       -46 |       -70 |       -84 |       -92 |       -94 |     27427 |
|              Improvement %               |         0 |        42 |        59 |        69 |        72 |        74 |        75 |     27427 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12813 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40240 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     27427 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27427 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12813 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40240 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     27427 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27427 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12813 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40240 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     27427 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     27427 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12813 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40240 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     27427 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     27427 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1139 |      1140 |      1141 |      1148 |      1148 |      1162 |      1203 |     12813 |
|                  jbird                   |       558 |       559 |       559 |       560 |       560 |       570 |       600 |     40240 |
|                    Δ                     |      -581 |      -581 |      -582 |      -588 |      -588 |      -592 |      -603 |     27427 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        50 |     27427 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12813 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40240 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     27427 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     27427 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       216 |       223 |       228 |       232 |       239 |       256 |       282 |      4290 |
|                  jbird                   |        53 |        55 |        55 |        57 |        59 |        70 |       105 |     16820 |
|                    Δ                     |      -163 |      -168 |      -173 |      -175 |      -180 |      -186 |      -177 |     12530 |
|              Improvement %               |        75 |        75 |        76 |        75 |        75 |        73 |        63 |     12530 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       225 |       230 |       234 |       242 |       255 |       286 |      4290 |
|                  jbird                   |        54 |        56 |        57 |        58 |        61 |        72 |       108 |     16820 |
|                    Δ                     |      -164 |      -169 |      -173 |      -176 |      -181 |      -183 |      -178 |     12530 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        72 |        62 |     12530 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4631 |      4491 |      4383 |      4307 |      4179 |      3907 |      3542 |      4290 |
|                  jbird                   |     18928 |     18351 |     18095 |     17695 |     17023 |     14311 |      9547 |     16820 |
|                    Δ                     |     14297 |     13860 |     13712 |     13388 |     12844 |     10404 |      6005 |     12530 |
|              Improvement %               |       309 |       309 |       313 |       311 |       307 |       266 |       170 |     12530 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       122 |       216 |       311 |       371 |       405 |       405 |      4290 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16820 |
|                    Δ                     |         0 |       -90 |      -184 |      -279 |      -339 |      -373 |      -373 |     12530 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     12530 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4290 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16820 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     12530 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12530 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4290 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16820 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     12530 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12530 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4290 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16820 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     12530 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     12530 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4290 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16820 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     12530 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     12530 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7002 |      7016 |      7016 |      7025 |      7033 |      7062 |      7157 |      4290 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1573 |      1753 |     16820 |
|                    Δ                     |     -5440 |     -5453 |     -5453 |     -5462 |     -5470 |     -5489 |     -5404 |     12530 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        76 |     12530 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4290 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16820 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12530 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     12530 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       337 |       344 |       350 |       366 |       456 |       489 |      2819 |
|                  jbird                   |        31 |        33 |        35 |        36 |        38 |        45 |        88 |     25970 |
|                    Δ                     |      -297 |      -304 |      -309 |      -314 |      -328 |      -411 |      -401 |     23151 |
|              Improvement %               |        91 |        90 |        90 |        90 |        90 |        90 |        82 |     23151 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       329 |       339 |       345 |       353 |       365 |       457 |       482 |      2819 |
|                  jbird                   |        33 |        35 |        36 |        38 |        40 |        48 |        80 |     25970 |
|                    Δ                     |      -296 |      -304 |      -309 |      -315 |      -325 |      -409 |      -402 |     23151 |
|              Improvement %               |        90 |        90 |        90 |        89 |        89 |        89 |        83 |     23151 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3053 |      2969 |      2911 |      2855 |      2733 |      2195 |      2046 |      2819 |
|                  jbird                   |     32086 |     30047 |     28927 |     27983 |     26527 |     22079 |     11429 |     25970 |
|                    Δ                     |     29033 |     27078 |     26016 |     25128 |     23794 |     19884 |      9383 |     23151 |
|              Improvement %               |       951 |       912 |       894 |       880 |       871 |       906 |       459 |     23151 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       118 |       207 |       295 |       351 |       384 |       388 |      2819 |
|                  jbird                   |        31 |        31 |        31 |        32 |        32 |        32 |        32 |     25970 |
|                    Δ                     |         0 |       -87 |      -176 |      -263 |      -319 |      -352 |      -356 |     23151 |
|              Improvement %               |         0 |        74 |        85 |        89 |        91 |        92 |        92 |     23151 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2819 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25970 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     23151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23151 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2819 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25970 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     23151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23151 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2819 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25970 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     23151 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     23151 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2819 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     25970 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     23151 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     23151 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8691 |      8708 |      8708 |      8716 |      8733 |      8913 |      9116 |      2819 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       953 |      1018 |     25970 |
|                    Δ                     |     -7744 |     -7761 |     -7761 |     -7769 |     -7786 |     -7960 |     -8098 |     23151 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     23151 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2819 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25970 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     23151 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     23151 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67708 |     71935 |     73087 |     74559 |     76223 |     87295 |    110250 |     12950 |
|                  jbird                   |      7333 |      7543 |      7583 |      7835 |      8083 |      9047 |     37542 |     90115 |
|                    Δ                     |    -60375 |    -64392 |    -65504 |    -66724 |    -68140 |    -78248 |    -72708 |     77165 |
|              Improvement %               |        89 |        90 |        90 |        89 |        89 |        90 |        66 |     77165 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     69500 |     73727 |     74879 |     76351 |     78015 |     89919 |    112625 |     12950 |
|                  jbird                   |      8958 |      9215 |      9295 |      9583 |      9879 |     11631 |     32208 |     90115 |
|                    Δ                     |    -60542 |    -64512 |    -65584 |    -66768 |    -68136 |    -78288 |    -80417 |     77165 |
|              Improvement %               |        87 |        88 |        88 |        87 |        87 |        87 |        71 |     77165 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        13 |        13 |        11 |         9 |     12950 |
|                  jbird                   |       136 |       133 |       132 |       128 |       124 |       111 |        27 |     90115 |
|                    Δ                     |       121 |       119 |       118 |       115 |       111 |       100 |        18 |     77165 |
|              Improvement %               |       807 |       850 |       843 |       885 |       854 |       909 |       200 |     77165 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       234 |       444 |       653 |       786 |       859 |       869 |     12950 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     90115 |
|                    Δ                     |         0 |      -202 |      -412 |      -621 |      -754 |      -827 |      -837 |     77165 |
|              Improvement %               |         0 |        86 |        93 |        95 |        96 |        96 |        96 |     77165 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     12950 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90115 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     77165 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77165 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     12950 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90115 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     77165 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77165 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     12950 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90115 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     77165 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     77165 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     12950 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     90115 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     77165 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     77165 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1855 |      1872 |      1880 |      1889 |      1901 |      1923 |      1953 |     12950 |
|                  jbird                   |       204 |       204 |       204 |       204 |       204 |       209 |       227 |     90115 |
|                    Δ                     |     -1651 |     -1668 |     -1676 |     -1685 |     -1697 |     -1714 |     -1726 |     77165 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |     77165 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     12950 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90115 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     77165 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     77165 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1790 |      1818 |      1832 |      1854 |      1878 |      1922 |      1993 |       543 |
|                  jbird                   |       625 |       649 |       659 |       672 |       686 |       717 |       800 |      1502 |
|                    Δ                     |     -1165 |     -1169 |     -1173 |     -1182 |     -1192 |     -1205 |     -1193 |       959 |
|              Improvement %               |        65 |        64 |        64 |        64 |        63 |        63 |        60 |       959 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1792 |      1820 |      1834 |      1854 |      1877 |      1915 |      1997 |       543 |
|                  jbird                   |       627 |       651 |       661 |       674 |       687 |       718 |       803 |      1502 |
|                    Δ                     |     -1165 |     -1169 |     -1173 |     -1180 |     -1190 |     -1197 |     -1194 |       959 |
|              Improvement %               |        65 |        64 |        64 |        64 |        63 |        63 |        60 |       959 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       550 |       546 |       539 |       533 |       520 |       502 |       543 |
|                  jbird                   |      1599 |      1541 |      1518 |      1488 |      1459 |      1394 |      1250 |      1502 |
|                    Δ                     |      1040 |       991 |       972 |       949 |       926 |       874 |       748 |       959 |
|              Improvement %               |       186 |       180 |       178 |       176 |       174 |       168 |       149 |       959 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       142 |       256 |       367 |       436 |       475 |       480 |       543 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1502 |
|                    Δ                     |         1 |      -109 |      -223 |      -334 |      -403 |      -442 |      -447 |       959 |
|              Improvement %               |        -3 |        77 |        87 |        91 |        92 |        93 |        93 |       959 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       543 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1502 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       959 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       959 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       543 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1502 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       959 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       959 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       543 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1502 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       959 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       959 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       543 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1502 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       959 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       959 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       543 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1502 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       959 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        62 |        62 |       959 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       543 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1502 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       959 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       959 |

<p>
</details>

