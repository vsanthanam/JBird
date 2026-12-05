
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
|                foundation                |      2426 |      2505 |      2595 |      2671 |      2750 |      3248 |      3540 |       382 |
|                  jbird                   |       904 |       932 |       945 |       958 |       976 |      1213 |      1444 |      1045 |
|                    Δ                     |     -1522 |     -1573 |     -1650 |     -1713 |     -1774 |     -2035 |     -2096 |       663 |
|              Improvement %               |        63 |        63 |        64 |        64 |        65 |        63 |        59 |       663 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2428 |      2507 |      2593 |      2677 |      2750 |      3250 |      3544 |       382 |
|                  jbird                   |       906 |       933 |       946 |       959 |       976 |      1215 |      1441 |      1045 |
|                    Δ                     |     -1522 |     -1574 |     -1647 |     -1718 |     -1774 |     -2035 |     -2103 |       663 |
|              Improvement %               |        63 |        63 |        64 |        64 |        65 |        63 |        59 |       663 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       412 |       399 |       386 |       375 |       364 |       308 |       282 |       382 |
|                  jbird                   |      1106 |      1074 |      1058 |      1043 |      1025 |       825 |       693 |      1045 |
|                    Δ                     |       694 |       675 |       672 |       668 |       661 |       517 |       411 |       663 |
|              Improvement %               |       168 |       169 |       174 |       178 |       182 |       168 |       146 |       663 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       193 |       358 |       528 |       628 |       685 |       694 |       382 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1045 |
|                    Δ                     |         1 |      -160 |      -325 |      -495 |      -595 |      -652 |      -661 |       663 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       663 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       382 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       663 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       663 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       382 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       663 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       663 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       382 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1045 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       663 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       663 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       382 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1045 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       663 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       663 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       382 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1045 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       663 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       663 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       382 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1045 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       663 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       663 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2498 |      2580 |      2638 |      2687 |      2769 |      2888 |      2948 |       377 |
|                  jbird                   |       976 |      1018 |      1038 |      1059 |      1086 |      1147 |      1198 |       955 |
|                    Δ                     |     -1522 |     -1562 |     -1600 |     -1628 |     -1683 |     -1741 |     -1750 |       578 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        60 |        59 |       578 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2500 |      2583 |      2638 |      2687 |      2761 |      2890 |      2949 |       377 |
|                  jbird                   |       978 |      1020 |      1039 |      1061 |      1085 |      1140 |      1185 |       955 |
|                    Δ                     |     -1522 |     -1563 |     -1599 |     -1626 |     -1676 |     -1750 |     -1764 |       578 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |       578 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       400 |       388 |       379 |       372 |       361 |       346 |       339 |       377 |
|                  jbird                   |      1025 |       982 |       964 |       945 |       921 |       873 |       835 |       955 |
|                    Δ                     |       625 |       594 |       585 |       573 |       560 |       527 |       496 |       578 |
|              Improvement %               |       156 |       153 |       154 |       154 |       155 |       152 |       146 |       578 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       194 |       361 |       524 |       624 |       681 |       688 |       377 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       955 |
|                    Δ                     |         1 |      -161 |      -328 |      -491 |      -591 |      -648 |      -655 |       578 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       578 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       377 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       578 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       578 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       377 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       578 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       578 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       377 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       955 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       578 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       578 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       377 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       578 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       578 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        68 |       377 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       955 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       578 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |       578 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       377 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       578 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       578 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       602 |       631 |       647 |       664 |       685 |       731 |       786 |      1528 |
|                  jbird                   |       229 |       236 |       240 |       248 |       257 |       278 |       557 |      4049 |
|                    Δ                     |      -373 |      -395 |      -407 |      -416 |      -428 |      -453 |      -229 |      2521 |
|              Improvement %               |        62 |        63 |        63 |        63 |        62 |        62 |        29 |      2521 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       603 |       633 |       648 |       665 |       685 |       730 |       788 |      1528 |
|                  jbird                   |       231 |       238 |       242 |       249 |       258 |       275 |       431 |      4049 |
|                    Δ                     |      -372 |      -395 |      -406 |      -416 |      -427 |      -455 |      -357 |      2521 |
|              Improvement %               |        62 |        62 |        63 |        63 |        62 |        62 |        45 |      2521 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1662 |      1584 |      1546 |      1506 |      1460 |      1369 |      1272 |      1528 |
|                  jbird                   |      4368 |      4235 |      4167 |      4041 |      3899 |      3603 |      1797 |      4049 |
|                    Δ                     |      2706 |      2651 |      2621 |      2535 |      2439 |      2234 |       525 |      2521 |
|              Improvement %               |       163 |       167 |       170 |       168 |       167 |       163 |        41 |      2521 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       194 |       362 |       532 |       632 |       694 |       702 |      1528 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4049 |
|                    Δ                     |         0 |      -163 |      -331 |      -501 |      -601 |      -663 |      -671 |      2521 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        96 |        96 |      2521 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1528 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2521 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2521 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1528 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2521 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2521 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1528 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2521 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2521 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1528 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4049 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2521 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2521 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16206 |     16253 |     16269 |     16294 |     16335 |     16679 |     16825 |      1528 |
|                  jbird                   |      6456 |      6459 |      6459 |      6463 |      6472 |      6517 |      6649 |      4049 |
|                    Δ                     |     -9750 |     -9794 |     -9810 |     -9831 |     -9863 |    -10162 |    -10176 |      2521 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |      2521 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1528 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2521 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2521 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       610 |       639 |       655 |       675 |       699 |       747 |       774 |      1505 |
|                  jbird                   |       250 |       260 |       264 |       274 |       283 |       306 |       408 |      3682 |
|                    Δ                     |      -360 |      -379 |      -391 |      -401 |      -416 |      -441 |      -366 |      2177 |
|              Improvement %               |        59 |        59 |        60 |        59 |        60 |        59 |        47 |      2177 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       612 |       641 |       656 |       675 |       699 |       747 |       776 |      1505 |
|                  jbird                   |       252 |       261 |       266 |       276 |       284 |       303 |       332 |      3682 |
|                    Δ                     |      -360 |      -380 |      -390 |      -399 |      -415 |      -444 |      -444 |      2177 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        57 |      2177 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1638 |      1565 |      1528 |      1483 |      1431 |      1339 |      1292 |      1505 |
|                  jbird                   |      3998 |      3851 |      3785 |      3655 |      3533 |      3269 |      2452 |      3682 |
|                    Δ                     |      2360 |      2286 |      2257 |      2172 |      2102 |      1930 |      1160 |      2177 |
|              Improvement %               |       144 |       146 |       148 |       146 |       147 |       144 |        90 |      2177 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       196 |       356 |       525 |       628 |       684 |       691 |      1505 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3682 |
|                    Δ                     |         0 |      -165 |      -325 |      -494 |      -597 |      -653 |      -660 |      2177 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        96 |      2177 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2177 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2177 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1505 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2177 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2177 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1505 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2177 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2177 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1505 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3682 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2177 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2177 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16463 |     16507 |     16523 |     16548 |     16654 |     16876 |     17008 |      1505 |
|                  jbird                   |      6769 |      6771 |      6775 |      6775 |      6787 |      6832 |      6952 |      3682 |
|                    Δ                     |     -9694 |     -9736 |     -9748 |     -9773 |     -9867 |    -10044 |    -10056 |      2177 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      2177 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1505 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2177 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2177 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1199 |      1253 |      1275 |      1299 |      1330 |      1402 |      1412 |       778 |
|                  jbird                   |       459 |       482 |       498 |       508 |       520 |       667 |      1241 |      1985 |
|                    Δ                     |      -740 |      -771 |      -777 |      -791 |      -810 |      -735 |      -171 |      1207 |
|              Improvement %               |        62 |        62 |        61 |        61 |        61 |        52 |        12 |      1207 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1201 |      1256 |      1275 |      1299 |      1326 |      1397 |      1413 |       778 |
|                  jbird                   |       460 |       484 |       499 |       509 |       520 |       613 |       792 |      1985 |
|                    Δ                     |      -741 |      -772 |      -776 |      -790 |      -806 |      -784 |      -621 |      1207 |
|              Improvement %               |        62 |        61 |        61 |        61 |        61 |        56 |        44 |      1207 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       834 |       798 |       785 |       770 |       752 |       714 |       708 |       778 |
|                  jbird                   |      2180 |      2075 |      2010 |      1970 |      1924 |      1500 |       806 |      1985 |
|                    Δ                     |      1346 |      1277 |      1225 |      1200 |      1172 |       786 |        98 |      1207 |
|              Improvement %               |       161 |       160 |       156 |       156 |       156 |       110 |        14 |      1207 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       199 |       364 |       537 |       637 |       705 |       705 |       778 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1985 |
|                    Δ                     |         1 |      -167 |      -332 |      -505 |      -605 |      -673 |      -673 |      1207 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |      1207 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       778 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1207 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       778 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1207 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       778 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1207 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1207 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       778 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1985 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1207 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1207 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        33 |        33 |        33 |        33 |       778 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      1985 |
|                    Δ                     |       -19 |       -19 |       -19 |       -20 |       -20 |       -20 |       -20 |      1207 |
|              Improvement %               |        59 |        59 |        59 |        61 |        61 |        61 |        61 |      1207 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       778 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1207 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1207 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1223 |      1287 |      1315 |      1355 |      1410 |      1481 |      1535 |       751 |
|                  jbird                   |       507 |       541 |       546 |       553 |       564 |       593 |       725 |      1814 |
|                    Δ                     |      -716 |      -746 |      -769 |      -802 |      -846 |      -888 |      -810 |      1063 |
|              Improvement %               |        59 |        58 |        58 |        59 |        60 |        60 |        53 |      1063 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1224 |      1288 |      1315 |      1355 |      1408 |      1480 |      1543 |       751 |
|                  jbird                   |       509 |       542 |       548 |       554 |       563 |       586 |       717 |      1814 |
|                    Δ                     |      -715 |      -746 |      -767 |      -801 |      -845 |      -894 |      -826 |      1063 |
|              Improvement %               |        58 |        58 |        58 |        59 |        60 |        60 |        54 |      1063 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       818 |       777 |       761 |       738 |       709 |       675 |       652 |       751 |
|                  jbird                   |      1972 |      1851 |      1833 |      1810 |      1775 |      1686 |      1380 |      1814 |
|                    Δ                     |      1154 |      1074 |      1072 |      1072 |      1066 |      1011 |       728 |      1063 |
|              Improvement %               |       141 |       138 |       141 |       145 |       150 |       150 |       112 |      1063 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       194 |       356 |       521 |       616 |       679 |       688 |       751 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1814 |
|                    Δ                     |         1 |      -162 |      -324 |      -489 |      -584 |      -647 |      -656 |      1063 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |      1063 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       751 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1063 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1063 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       751 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1063 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1063 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       751 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1063 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1063 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       751 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1814 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1063 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1063 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       751 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1814 |
|                    Δ                     |       -20 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1063 |
|              Improvement %               |        61 |        58 |        58 |        58 |        58 |        59 |        59 |      1063 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       751 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1063 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1063 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12244 |     12607 |     12796 |     13091 |     13296 |     13848 |     13848 |        78 |
|                  jbird                   |      4766 |      4948 |      5001 |      5063 |      5124 |      5779 |      6194 |       199 |
|                    Δ                     |     -7478 |     -7659 |     -7795 |     -8028 |     -8172 |     -8069 |     -7654 |       121 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        58 |        55 |       121 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12244 |     12591 |     12780 |     13083 |     13279 |     13847 |     13847 |        78 |
|                  jbird                   |      4768 |      4944 |      4997 |      5063 |      5116 |      5788 |      6188 |       199 |
|                    Δ                     |     -7476 |     -7647 |     -7783 |     -8020 |     -8163 |     -8059 |     -7659 |       121 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        58 |        55 |       121 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        82 |        79 |        78 |        76 |        75 |        72 |        72 |        78 |
|                  jbird                   |       210 |       202 |       200 |       198 |       195 |       173 |       161 |       199 |
|                    Δ                     |       128 |       123 |       122 |       122 |       120 |       101 |        89 |       121 |
|              Improvement %               |       156 |       156 |       156 |       161 |       160 |       140 |       124 |       121 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       208 |       371 |       548 |       653 |       711 |       711 |        78 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       199 |
|                    Δ                     |         5 |      -163 |      -326 |      -503 |      -608 |      -666 |      -666 |       121 |
|              Improvement %               |       -13 |        78 |        88 |        92 |        93 |        94 |        94 |       121 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        78 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        78 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        78 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       199 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       121 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       121 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        78 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       199 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       121 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       121 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       323 |       324 |       324 |       324 |       324 |       327 |       327 |        78 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       132 |       199 |
|                    Δ                     |      -194 |      -195 |      -195 |      -195 |      -195 |      -197 |      -195 |       121 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       121 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        78 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       199 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       121 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       121 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12379 |     12558 |     12665 |     12845 |     13050 |     13763 |     13763 |        79 |
|                  jbird                   |      5170 |      5427 |      5472 |      5497 |      5538 |      5685 |      5735 |       183 |
|                    Δ                     |     -7209 |     -7131 |     -7193 |     -7348 |     -7512 |     -8078 |     -8028 |       104 |
|              Improvement %               |        58 |        57 |        57 |        57 |        58 |        59 |        58 |       104 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12371 |     12550 |     12657 |     12837 |     13050 |     13754 |     13754 |        79 |
|                  jbird                   |      5176 |      5427 |      5472 |      5493 |      5538 |      5652 |      5660 |       183 |
|                    Δ                     |     -7195 |     -7123 |     -7185 |     -7344 |     -7512 |     -8102 |     -8094 |       104 |
|              Improvement %               |        58 |        57 |        57 |        57 |        58 |        59 |        59 |       104 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        81 |        80 |        79 |        78 |        77 |        73 |        73 |        79 |
|                  jbird                   |       193 |       184 |       183 |       182 |       181 |       176 |       174 |       183 |
|                    Δ                     |       112 |       104 |       104 |       104 |       104 |       103 |       101 |       104 |
|              Improvement %               |       138 |       130 |       132 |       133 |       135 |       141 |       138 |       104 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |       212 |       379 |       557 |       658 |       716 |       716 |        79 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       183 |
|                    Δ                     |        -3 |      -167 |      -334 |      -512 |      -613 |      -671 |      -671 |       104 |
|              Improvement %               |         6 |        79 |        88 |        92 |        93 |        94 |        94 |       104 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       104 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        79 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       104 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        79 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       183 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       104 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       104 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        79 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       183 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       104 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       104 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       329 |       329 |       329 |       329 |       332 |       332 |        79 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       183 |
|                    Δ                     |      -193 |      -194 |      -194 |      -194 |      -194 |      -196 |      -196 |       104 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       104 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        79 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       183 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       104 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       104 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       149 |       157 |       163 |       170 |       178 |       245 |       631 |      5855 |
|                  jbird                   |        59 |        64 |        65 |        66 |        67 |        80 |       137 |     14535 |
|                    Δ                     |       -90 |       -93 |       -98 |      -104 |      -111 |      -165 |      -494 |      8680 |
|              Improvement %               |        60 |        59 |        60 |        61 |        62 |        67 |        78 |      8680 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       151 |       159 |       164 |       172 |       180 |       227 |       536 |      5855 |
|                  jbird                   |        61 |        66 |        67 |        67 |        69 |        80 |       134 |     14535 |
|                    Δ                     |       -90 |       -93 |       -97 |      -105 |      -111 |      -147 |      -402 |      8680 |
|              Improvement %               |        60 |        58 |        59 |        61 |        62 |        65 |        75 |      8680 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6698 |      6359 |      6155 |      5891 |      5615 |      4083 |      1586 |      5855 |
|                  jbird                   |     16830 |     15639 |     15439 |     15231 |     14895 |     12567 |      7306 |     14535 |
|                    Δ                     |     10132 |      9280 |      9284 |      9340 |      9280 |      8484 |      5720 |      8680 |
|              Improvement %               |       151 |       146 |       151 |       159 |       165 |       208 |       361 |      8680 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       199 |       372 |       543 |       639 |       698 |       707 |      5855 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14535 |
|                    Δ                     |         0 |      -168 |      -341 |      -512 |      -608 |      -667 |      -676 |      8680 |
|              Improvement %               |         0 |        84 |        92 |        94 |        95 |        96 |        96 |      8680 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5855 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8680 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5855 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8680 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5855 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      8680 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8680 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5855 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14535 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      8680 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      8680 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4077 |      4110 |      4125 |      4135 |      4155 |      4289 |      4350 |      5855 |
|                  jbird                   |      1633 |      1634 |      1636 |      1637 |      1638 |      1655 |      1771 |     14535 |
|                    Δ                     |     -2444 |     -2476 |     -2489 |     -2498 |     -2517 |     -2634 |     -2579 |      8680 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        59 |      8680 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5855 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      8680 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      8680 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       160 |       164 |       170 |       179 |       203 |       375 |      5878 |
|                  jbird                   |        65 |        70 |        70 |        71 |        73 |        86 |       153 |     13397 |
|                    Δ                     |       -87 |       -90 |       -94 |       -99 |      -106 |      -117 |      -222 |      7519 |
|              Improvement %               |        57 |        56 |        57 |        58 |        59 |        58 |        59 |      7519 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       153 |       162 |       165 |       172 |       180 |       201 |       377 |      5878 |
|                  jbird                   |        66 |        71 |        72 |        73 |        75 |        86 |       154 |     13397 |
|                    Δ                     |       -87 |       -91 |       -93 |       -99 |      -105 |      -115 |      -223 |      7519 |
|              Improvement %               |        57 |        56 |        56 |        58 |        58 |        57 |        59 |      7519 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6592 |      6255 |      6115 |      5879 |      5603 |      4939 |      2669 |      5878 |
|                  jbird                   |     15414 |     14383 |     14207 |     14023 |     13671 |     11575 |      6554 |     13397 |
|                    Δ                     |      8822 |      8128 |      8092 |      8144 |      8068 |      6636 |      3885 |      7519 |
|              Improvement %               |       134 |       130 |       132 |       139 |       144 |       134 |       146 |      7519 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       196 |       365 |       542 |       647 |       707 |       707 |      5878 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13397 |
|                    Δ                     |         0 |      -165 |      -334 |      -511 |      -616 |      -676 |      -676 |      7519 |
|              Improvement %               |         0 |        84 |        92 |        94 |        95 |        96 |        96 |      7519 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5878 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      7519 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7519 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5878 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      7519 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7519 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5878 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      7519 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      7519 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5878 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13397 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      7519 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      7519 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4141 |      4174 |      4188 |      4198 |      4215 |      4358 |      4463 |      5878 |
|                  jbird                   |      1711 |      1712 |      1714 |      1715 |      1717 |      1735 |      1770 |     13397 |
|                    Δ                     |     -2430 |     -2462 |     -2474 |     -2483 |     -2498 |     -2623 |     -2693 |      7519 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        60 |      7519 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5878 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      7519 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      7519 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       243 |       260 |       270 |       282 |       290 |       308 |       436 |      3639 |
|                  jbird                   |        63 |        71 |        74 |        76 |        78 |        89 |       142 |     12914 |
|                    Δ                     |      -180 |      -189 |      -196 |      -206 |      -212 |      -219 |      -294 |      9275 |
|              Improvement %               |        74 |        73 |        73 |        73 |        73 |        71 |        67 |      9275 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       245 |       261 |       272 |       283 |       291 |       308 |       438 |      3639 |
|                  jbird                   |        64 |        73 |        76 |        77 |        80 |        89 |       125 |     12914 |
|                    Δ                     |      -181 |      -188 |      -196 |      -206 |      -211 |      -219 |      -313 |      9275 |
|              Improvement %               |        74 |        72 |        72 |        73 |        73 |        71 |        71 |      9275 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4113 |      3853 |      3703 |      3553 |      3455 |      3249 |      2293 |      3639 |
|                  jbird                   |     15936 |     14015 |     13519 |     13223 |     12807 |     11271 |      7067 |     12914 |
|                    Δ                     |     11823 |     10162 |      9816 |      9670 |      9352 |      8022 |      4774 |      9275 |
|              Improvement %               |       287 |       264 |       265 |       272 |       271 |       247 |       208 |      9275 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       102 |       178 |       255 |       297 |       324 |       328 |      3639 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12914 |
|                    Δ                     |         0 |       -71 |      -147 |      -224 |      -266 |      -293 |      -297 |      9275 |
|              Improvement %               |         0 |        70 |        83 |        88 |        90 |        90 |        91 |      9275 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3639 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |      9275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9275 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3639 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |      9275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9275 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3639 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |      9275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |      9275 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3639 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12914 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |      9275 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |      9275 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8546 |      8577 |      8577 |      8577 |      8593 |      8741 |      8802 |      3639 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1972 |      2204 |     12914 |
|                    Δ                     |     -6592 |     -6622 |     -6622 |     -6622 |     -6638 |     -6769 |     -6598 |      9275 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        75 |      9275 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3639 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      9275 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      9275 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10309 |     10600 |     10699 |     10912 |     11092 |     12904 |     12904 |        93 |
|                  jbird                   |      3510 |      3615 |      3662 |      3736 |      3789 |      3871 |      4162 |       272 |
|                    Δ                     |     -6799 |     -6985 |     -7037 |     -7176 |     -7303 |     -9033 |     -8742 |       179 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        70 |        68 |       179 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10307 |     10584 |     10691 |     10904 |     11100 |     12904 |     12904 |        93 |
|                  jbird                   |      3500 |      3611 |      3660 |      3736 |      3779 |      3860 |      4150 |       272 |
|                    Δ                     |     -6807 |     -6973 |     -7031 |     -7168 |     -7321 |     -9044 |     -8754 |       179 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        70 |        68 |       179 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        97 |        94 |        94 |        92 |        90 |        77 |        77 |        93 |
|                  jbird                   |       285 |       277 |       273 |       268 |       264 |       258 |       240 |       272 |
|                    Δ                     |       188 |       183 |       179 |       176 |       174 |       181 |       163 |       179 |
|              Improvement %               |       194 |       195 |       190 |       191 |       193 |       235 |       212 |       179 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |       239 |       441 |       631 |       758 |       828 |       828 |        93 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       272 |
|                    Δ                     |       -11 |      -201 |      -403 |      -593 |      -720 |      -790 |      -790 |       179 |
|              Improvement %               |        23 |        84 |        91 |        94 |        95 |        95 |        95 |       179 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        93 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       179 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       179 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        93 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       179 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       179 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        93 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       272 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       179 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       179 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        93 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       272 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       179 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       179 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       318 |       318 |       318 |       318 |       319 |       319 |       319 |        93 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       118 |       272 |
|                    Δ                     |      -201 |      -201 |      -201 |      -201 |      -202 |      -202 |      -201 |       179 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |       179 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        93 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       272 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       179 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       179 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        72 |        73 |        73 |        74 |        78 |        94 |       135 |     12830 |
|                  jbird                   |        21 |        22 |        22 |        22 |        23 |        32 |       157 |     38518 |
|                    Δ                     |       -51 |       -51 |       -51 |       -52 |       -55 |       -62 |        22 |     25688 |
|              Improvement %               |        71 |        70 |        70 |        70 |        71 |        66 |       -16 |     25688 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        74 |        75 |        76 |        80 |        92 |       131 |     12830 |
|                  jbird                   |        22 |        24 |        24 |        24 |        24 |        34 |       140 |     38518 |
|                    Δ                     |       -51 |       -50 |       -51 |       -52 |       -56 |       -58 |         9 |     25688 |
|              Improvement %               |        70 |        68 |        68 |        68 |        70 |        63 |        -7 |     25688 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        13 |        13 |        11 |         7 |     12830 |
|                  jbird                   |        48 |        46 |        45 |        45 |        44 |        31 |         6 |     38518 |
|                    Δ                     |        34 |        32 |        31 |        32 |        31 |        20 |        -1 |     25688 |
|              Improvement %               |       243 |       229 |       221 |       246 |       238 |       182 |       -14 |     25688 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        54 |        77 |       100 |       115 |       123 |       124 |     12830 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     38518 |
|                    Δ                     |         0 |       -23 |       -46 |       -69 |       -84 |       -92 |       -93 |     25688 |
|              Improvement %               |         0 |        43 |        60 |        69 |        73 |        75 |        75 |     25688 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12830 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     25688 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25688 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12830 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     25688 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25688 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12830 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     25688 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     25688 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12830 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     38518 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     25688 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     25688 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1140 |      1141 |      1142 |      1149 |      1149 |      1164 |      1313 |     12830 |
|                  jbird                   |       557 |       558 |       558 |       558 |       558 |       568 |       606 |     38518 |
|                    Δ                     |      -583 |      -583 |      -584 |      -591 |      -591 |      -596 |      -707 |     25688 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        54 |     25688 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12830 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     25688 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     25688 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       217 |       226 |       232 |       244 |       255 |       275 |       337 |      4173 |
|                  jbird                   |        51 |        56 |        58 |        60 |        63 |        73 |       510 |     16236 |
|                    Δ                     |      -166 |      -170 |      -174 |      -184 |      -192 |      -202 |       173 |     12063 |
|              Improvement %               |        76 |        75 |        75 |        75 |        75 |        73 |       -51 |     12063 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       228 |       234 |       245 |       255 |       275 |       332 |      4173 |
|                  jbird                   |        52 |        57 |        59 |        61 |        64 |        72 |       237 |     16236 |
|                    Δ                     |      -166 |      -171 |      -175 |      -184 |      -191 |      -203 |       -95 |     12063 |
|              Improvement %               |        76 |        75 |        75 |        75 |        75 |        74 |        29 |     12063 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4615 |      4419 |      4303 |      4107 |      3929 |      3645 |      2967 |      4173 |
|                  jbird                   |     19721 |     17951 |     17375 |     16799 |     15959 |     13679 |      1960 |     16236 |
|                    Δ                     |     15106 |     13532 |     13072 |     12692 |     12030 |     10034 |     -1007 |     12063 |
|              Improvement %               |       327 |       306 |       304 |       309 |       306 |       275 |       -34 |     12063 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       119 |       210 |       306 |       361 |       392 |       397 |      4173 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16236 |
|                    Δ                     |         0 |       -88 |      -179 |      -275 |      -330 |      -361 |      -366 |     12063 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     12063 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4173 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     12063 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12063 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4173 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     12063 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12063 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4173 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     12063 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     12063 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4173 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16236 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     12063 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     12063 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7026 |      7041 |      7041 |      7049 |      7066 |      7201 |      7263 |      4173 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1798 |     16236 |
|                    Δ                     |     -5464 |     -5478 |     -5478 |     -5486 |     -5503 |     -5623 |     -5465 |     12063 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        75 |     12063 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4173 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12063 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     12063 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       327 |       342 |       349 |       361 |       372 |       403 |       460 |      2808 |
|                  jbird                   |        33 |        35 |        36 |        37 |        40 |        54 |       886 |     24521 |
|                    Δ                     |      -294 |      -307 |      -313 |      -324 |      -332 |      -349 |       426 |     21713 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        87 |       -93 |     21713 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       329 |       343 |       351 |       362 |       372 |       403 |       462 |      2808 |
|                  jbird                   |        34 |        37 |        38 |        39 |        42 |        54 |       141 |     24521 |
|                    Δ                     |      -295 |      -306 |      -313 |      -323 |      -330 |      -349 |      -321 |     21713 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        87 |        69 |     21713 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3058 |      2931 |      2865 |      2773 |      2691 |      2483 |      2175 |      2808 |
|                  jbird                   |     30730 |     28207 |     27759 |     26911 |     24959 |     18447 |      1129 |     24521 |
|                    Δ                     |     27672 |     25276 |     24894 |     24138 |     22268 |     15964 |     -1046 |     21713 |
|              Improvement %               |       905 |       862 |       869 |       870 |       827 |       643 |       -48 |     21713 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       117 |       208 |       297 |       348 |       380 |       384 |      2808 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24521 |
|                    Δ                     |         0 |       -86 |      -177 |      -266 |      -317 |      -349 |      -353 |     21713 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     21713 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2808 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     21713 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21713 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2808 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     21713 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21713 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2808 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     21713 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     21713 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2808 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24521 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     21713 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     21713 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8700 |      8716 |      8716 |      8724 |      8749 |      8905 |      9118 |      2808 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       959 |      1070 |     24521 |
|                    Δ                     |     -7753 |     -7769 |     -7768 |     -7776 |     -7801 |     -7946 |     -8048 |     21713 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |     21713 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2808 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     21713 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     21713 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67333 |     70143 |     71487 |     73535 |     78079 |     97599 |    149334 |     13095 |
|                  jbird                   |      7708 |      8295 |      8335 |      8423 |      8543 |     12167 |    109042 |     84022 |
|                    Δ                     |    -59625 |    -61848 |    -63152 |    -65112 |    -69536 |    -85432 |    -40292 |     70927 |
|              Improvement %               |        89 |        88 |        88 |        89 |        89 |        88 |        27 |     70927 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        69 |        72 |        73 |        75 |        80 |        94 |       151 |     13095 |
|                  jbird                   |         9 |        10 |        10 |        10 |        10 |        15 |        79 |     84022 |
|                    Δ                     |       -60 |       -62 |       -63 |       -65 |       -70 |       -79 |       -72 |     70927 |
|              Improvement %               |        87 |        86 |        86 |        87 |        88 |        84 |        48 |     70927 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        14 |        13 |        10 |         7 |     13095 |
|                  jbird                   |       130 |       121 |       120 |       119 |       117 |        82 |         9 |     84022 |
|                    Δ                     |       115 |       107 |       106 |       105 |       104 |        72 |         2 |     70927 |
|              Improvement %               |       767 |       764 |       757 |       750 |       800 |       720 |        29 |     70927 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       236 |       450 |       662 |       787 |       860 |       872 |     13095 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84022 |
|                    Δ                     |         0 |      -205 |      -419 |      -631 |      -756 |      -829 |      -841 |     70927 |
|              Improvement %               |         0 |        87 |        93 |        95 |        96 |        96 |        96 |     70927 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     13095 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     70927 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     70927 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     13095 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     70927 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     70927 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     13095 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     70927 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     70927 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     13095 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84022 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     70927 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     70927 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1856 |      1872 |      1880 |      1888 |      1900 |      2040 |      2097 |     13095 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       258 |     84022 |
|                    Δ                     |     -1651 |     -1667 |     -1675 |     -1683 |     -1695 |     -1830 |     -1839 |     70927 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        88 |     70927 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     13095 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     70927 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     70927 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1755 |      1808 |      1828 |      1854 |      1900 |      2087 |      2118 |       541 |
|                  jbird                   |       633 |       682 |       696 |       718 |       835 |      1364 |      2357 |      1345 |
|                    Δ                     |     -1122 |     -1126 |     -1132 |     -1136 |     -1065 |      -723 |       239 |       804 |
|              Improvement %               |        64 |        62 |        62 |        61 |        56 |        35 |       -11 |       804 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1757 |      1809 |      1829 |      1853 |      1900 |      2089 |      2126 |       541 |
|                  jbird                   |       634 |       684 |       698 |       718 |       803 |      1177 |      1317 |      1345 |
|                    Δ                     |     -1123 |     -1125 |     -1131 |     -1135 |     -1097 |      -912 |      -809 |       804 |
|              Improvement %               |        64 |        62 |        62 |        61 |        58 |        44 |        38 |       804 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       570 |       553 |       547 |       539 |       527 |       479 |       472 |       541 |
|                  jbird                   |      1580 |      1466 |      1437 |      1393 |      1199 |       734 |       424 |      1345 |
|                    Δ                     |      1010 |       913 |       890 |       854 |       672 |       255 |       -48 |       804 |
|              Improvement %               |       177 |       165 |       163 |       158 |       128 |        53 |       -10 |       804 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       144 |       253 |       363 |       431 |       476 |       476 |       541 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1345 |
|                    Δ                     |         1 |      -112 |      -221 |      -331 |      -399 |      -444 |      -444 |       804 |
|              Improvement %               |        -3 |        78 |        87 |        91 |        93 |        93 |        93 |       804 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       541 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       804 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       804 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       541 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       804 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       804 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       541 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       804 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       804 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       541 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1345 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       804 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       804 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       541 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1345 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       804 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        62 |        62 |       804 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       541 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       804 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       804 |

<p>
</details>

