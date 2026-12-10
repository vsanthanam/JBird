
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
|                foundation                |      2373 |      2431 |      2449 |      2474 |      2521 |      3021 |      3419 |       404 |
|                  jbird                   |       889 |       920 |       936 |       954 |       984 |      1219 |      8205 |      1038 |
|                    Δ                     |     -1484 |     -1511 |     -1513 |     -1520 |     -1537 |     -1802 |      4786 |       634 |
|              Improvement %               |        63 |        62 |        62 |        61 |        61 |        60 |      -140 |       634 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2374 |      2433 |      2449 |      2472 |      2525 |      3023 |      3424 |       404 |
|                  jbird                   |       891 |       922 |       938 |       956 |       982 |      1196 |      1484 |      1038 |
|                    Δ                     |     -1483 |     -1511 |     -1511 |     -1516 |     -1543 |     -1827 |     -1940 |       634 |
|              Improvement %               |        62 |        62 |        62 |        61 |        61 |        60 |        57 |       634 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       421 |       411 |       408 |       404 |       397 |       331 |       292 |       404 |
|                  jbird                   |      1125 |      1088 |      1068 |      1048 |      1017 |       821 |       122 |      1038 |
|                    Δ                     |       704 |       677 |       660 |       644 |       620 |       490 |      -170 |       634 |
|              Improvement %               |       167 |       165 |       162 |       159 |       156 |       148 |       -58 |       634 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       207 |       377 |       553 |       661 |       724 |       733 |       404 |
|                  jbird                   |        33 |        33 |        34 |        34 |        34 |        34 |        34 |      1038 |
|                    Δ                     |         1 |      -174 |      -343 |      -519 |      -627 |      -690 |      -699 |       634 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |       634 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       404 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       634 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       634 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       404 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       634 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       634 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       404 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1038 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       634 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       634 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       404 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1038 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       634 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       634 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        65 |        66 |       404 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1038 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       634 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        61 |       634 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       404 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1038 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       634 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       634 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2403 |      2476 |      2501 |      2556 |      2634 |      2828 |      3033 |       395 |
|                  jbird                   |       963 |       987 |       997 |      1017 |      1039 |      1106 |      1232 |       985 |
|                    Δ                     |     -1440 |     -1489 |     -1504 |     -1539 |     -1595 |     -1722 |     -1801 |       590 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        59 |       590 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2404 |      2478 |      2503 |      2556 |      2636 |      2828 |      3036 |       395 |
|                  jbird                   |       965 |       989 |       998 |      1017 |      1040 |      1109 |      1234 |       985 |
|                    Δ                     |     -1439 |     -1489 |     -1505 |     -1539 |     -1596 |     -1719 |     -1802 |       590 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        59 |       590 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       416 |       404 |       400 |       391 |       380 |       354 |       330 |       395 |
|                  jbird                   |      1038 |      1013 |      1003 |       984 |       963 |       905 |       811 |       985 |
|                    Δ                     |       622 |       609 |       603 |       593 |       583 |       551 |       481 |       590 |
|              Improvement %               |       150 |       151 |       151 |       152 |       153 |       156 |       146 |       590 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       197 |       374 |       549 |       646 |       714 |       714 |       395 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       985 |
|                    Δ                     |         1 |      -164 |      -341 |      -516 |      -613 |      -681 |      -681 |       590 |
|              Improvement %               |        -3 |        83 |        91 |        94 |        95 |        95 |        95 |       590 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       590 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       590 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       590 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       590 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       395 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       985 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       590 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       590 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       395 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       985 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       590 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       590 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        67 |       395 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       985 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -39 |       590 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        58 |       590 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       395 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       985 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       590 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       590 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       606 |       612 |       623 |       636 |       671 |       776 |      1613 |
|                  jbird                   |       225 |       233 |       235 |       238 |       245 |       265 |      6183 |      4132 |
|                    Δ                     |      -364 |      -373 |      -377 |      -385 |      -391 |      -406 |      5407 |      2519 |
|              Improvement %               |        62 |        62 |        62 |        62 |        61 |        61 |      -697 |      2519 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       590 |       607 |       614 |       625 |       636 |       673 |       778 |      1613 |
|                  jbird                   |       226 |       235 |       237 |       240 |       247 |       264 |       343 |      4132 |
|                    Δ                     |      -364 |      -372 |      -377 |      -385 |      -389 |      -409 |      -435 |      2519 |
|              Improvement %               |        62 |        61 |        61 |        62 |        61 |        61 |        56 |      2519 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1699 |      1652 |      1633 |      1606 |      1572 |      1490 |      1289 |      1613 |
|                  jbird                   |      4453 |      4295 |      4259 |      4199 |      4081 |      3777 |       162 |      4132 |
|                    Δ                     |      2754 |      2643 |      2626 |      2593 |      2509 |      2287 |     -1127 |      2519 |
|              Improvement %               |       162 |       160 |       161 |       161 |       160 |       153 |       -87 |      2519 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       209 |       379 |       559 |       666 |       735 |       735 |      1613 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4132 |
|                    Δ                     |         0 |      -177 |      -347 |      -527 |      -634 |      -703 |      -703 |      2519 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      2519 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1613 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4132 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2519 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2519 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1613 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4132 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2519 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2519 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1613 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4132 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2519 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2519 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1613 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4132 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2519 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2519 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16170 |     16220 |     16228 |     16253 |     16376 |     16572 |     16695 |      1613 |
|                  jbird                   |      6444 |      6447 |      6447 |      6451 |      6455 |      6504 |      6628 |      4132 |
|                    Δ                     |     -9726 |     -9773 |     -9781 |     -9802 |     -9921 |    -10068 |    -10067 |      2519 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        60 |      2519 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1613 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4132 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2519 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2519 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       605 |       622 |       629 |       639 |       652 |       684 |       722 |      1573 |
|                  jbird                   |       244 |       250 |       253 |       261 |       268 |       288 |       438 |      3847 |
|                    Δ                     |      -361 |      -372 |      -376 |      -378 |      -384 |      -396 |      -284 |      2274 |
|              Improvement %               |        60 |        60 |        60 |        59 |        59 |        58 |        39 |      2274 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       606 |       623 |       630 |       641 |       652 |       680 |       719 |      1573 |
|                  jbird                   |       246 |       252 |       255 |       263 |       270 |       287 |       445 |      3847 |
|                    Δ                     |      -360 |      -371 |      -375 |      -378 |      -382 |      -393 |      -274 |      2274 |
|              Improvement %               |        59 |        60 |        60 |        59 |        59 |        58 |        38 |      2274 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1654 |      1609 |      1592 |      1566 |      1533 |      1463 |      1385 |      1573 |
|                  jbird                   |      4091 |      3995 |      3957 |      3835 |      3739 |      3471 |      2284 |      3847 |
|                    Δ                     |      2437 |      2386 |      2365 |      2269 |      2206 |      2008 |       899 |      2274 |
|              Improvement %               |       147 |       148 |       149 |       145 |       144 |       137 |        65 |      2274 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       204 |       378 |       552 |       648 |       715 |       724 |      1573 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3847 |
|                    Δ                     |         0 |      -173 |      -347 |      -521 |      -617 |      -684 |      -693 |      2274 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      2274 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1573 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3847 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2274 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2274 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1573 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3847 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2274 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2274 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1573 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3847 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2274 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2274 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1573 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3847 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2274 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2274 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16429 |     16474 |     16482 |     16507 |     16630 |     16908 |     16986 |      1573 |
|                  jbird                   |      6757 |      6758 |      6758 |      6762 |      6775 |      6816 |      6932 |      3847 |
|                    Δ                     |     -9672 |     -9716 |     -9724 |     -9745 |     -9855 |    -10092 |    -10054 |      2274 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |      2274 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1573 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3847 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2274 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2274 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1177 |      1213 |      1227 |      1242 |      1262 |      1311 |      1378 |       810 |
|                  jbird                   |       450 |       464 |       469 |       479 |       493 |       524 |       566 |      2095 |
|                    Δ                     |      -727 |      -749 |      -758 |      -763 |      -769 |      -787 |      -812 |      1285 |
|              Improvement %               |        62 |        62 |        62 |        61 |        61 |        60 |        59 |      1285 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1179 |      1217 |      1229 |      1242 |      1263 |      1307 |      1380 |       810 |
|                  jbird                   |       452 |       465 |       471 |       481 |       494 |       524 |       569 |      2095 |
|                    Δ                     |      -727 |      -752 |      -758 |      -761 |      -769 |      -783 |      -811 |      1285 |
|              Improvement %               |        62 |        62 |        62 |        61 |        61 |        60 |        59 |      1285 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       850 |       824 |       815 |       805 |       793 |       763 |       726 |       810 |
|                  jbird                   |      2221 |      2159 |      2133 |      2087 |      2029 |      1907 |      1766 |      2095 |
|                    Δ                     |      1371 |      1335 |      1318 |      1282 |      1236 |      1144 |      1040 |      1285 |
|              Improvement %               |       161 |       162 |       162 |       159 |       156 |       150 |       143 |      1285 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       206 |       382 |       563 |       663 |       729 |       737 |       810 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2095 |
|                    Δ                     |         1 |      -174 |      -350 |      -531 |      -631 |      -697 |      -705 |      1285 |
|              Improvement %               |        -3 |        84 |        92 |        94 |        95 |        96 |        96 |      1285 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       810 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1285 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1285 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       810 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1285 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1285 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       810 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2095 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1285 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1285 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       810 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2095 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1285 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1285 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        33 |        33 |        33 |       810 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2095 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       -20 |      1285 |
|              Improvement %               |        59 |        59 |        59 |        59 |        61 |        61 |        61 |      1285 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       810 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2095 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1285 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1285 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1203 |      1235 |      1247 |      1264 |      1282 |      1335 |      1436 |       796 |
|                  jbird                   |       494 |       505 |       513 |       546 |       550 |       565 |       631 |      1899 |
|                    Δ                     |      -709 |      -730 |      -734 |      -718 |      -732 |      -770 |      -805 |      1103 |
|              Improvement %               |        59 |        59 |        59 |        57 |        57 |        58 |        56 |      1103 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1205 |      1236 |      1248 |      1265 |      1283 |      1334 |      1440 |       796 |
|                  jbird                   |       496 |       506 |       515 |       548 |       553 |       563 |       634 |      1899 |
|                    Δ                     |      -709 |      -730 |      -733 |      -717 |      -730 |      -771 |      -806 |      1103 |
|              Improvement %               |        59 |        59 |        59 |        57 |        57 |        58 |        56 |      1103 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       831 |       810 |       802 |       791 |       780 |       749 |       696 |       796 |
|                  jbird                   |      2023 |      1983 |      1951 |      1834 |      1817 |      1771 |      1584 |      1899 |
|                    Δ                     |      1192 |      1173 |      1149 |      1043 |      1037 |      1022 |       888 |      1103 |
|              Improvement %               |       143 |       145 |       143 |       132 |       133 |       136 |       128 |      1103 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       205 |       379 |       546 |       652 |       721 |       721 |       796 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1899 |
|                    Δ                     |         1 |      -173 |      -347 |      -514 |      -620 |      -689 |      -689 |      1103 |
|              Improvement %               |        -3 |        84 |        92 |        94 |        95 |        96 |        96 |      1103 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       796 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1899 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1103 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1103 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       796 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1899 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1103 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1103 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       796 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1899 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1103 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1103 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       796 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1899 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1103 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1103 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       796 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1899 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -19 |       -20 |       -20 |      1103 |
|              Improvement %               |        61 |        61 |        61 |        61 |        58 |        59 |        59 |      1103 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       796 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1899 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1103 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1103 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11934 |     12083 |     12157 |     12255 |     12386 |     12962 |     12962 |        82 |
|                  jbird                   |      4517 |      4628 |      4817 |      4989 |      5050 |      5214 |      5359 |       208 |
|                    Δ                     |     -7417 |     -7455 |     -7340 |     -7266 |     -7336 |     -7748 |     -7603 |       126 |
|              Improvement %               |        62 |        62 |        60 |        59 |        59 |        60 |        59 |       126 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11932 |     12083 |     12157 |     12255 |     12386 |     12955 |     12955 |        82 |
|                  jbird                   |      4519 |      4633 |      4817 |      4985 |      5050 |      5222 |      5354 |       208 |
|                    Δ                     |     -7413 |     -7450 |     -7340 |     -7270 |     -7336 |     -7733 |     -7601 |       126 |
|              Improvement %               |        62 |        62 |        60 |        59 |        59 |        60 |        59 |       126 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        83 |        82 |        82 |        81 |        77 |        77 |        82 |
|                  jbird                   |       221 |       216 |       208 |       200 |       198 |       192 |       187 |       208 |
|                    Δ                     |       137 |       133 |       126 |       118 |       117 |       115 |       110 |       126 |
|              Improvement %               |       163 |       160 |       154 |       144 |       144 |       149 |       143 |       126 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       216 |       386 |       576 |       674 |       748 |       748 |        82 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       208 |
|                    Δ                     |         5 |      -171 |      -341 |      -531 |      -629 |      -703 |      -703 |       126 |
|              Improvement %               |       -13 |        79 |        88 |        92 |        93 |        94 |        94 |       126 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        82 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       208 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       126 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       126 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        82 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       208 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       126 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       126 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        82 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       208 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       126 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       126 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        82 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       208 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       126 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       126 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       323 |       323 |       323 |       323 |       323 |       325 |       325 |        82 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       208 |
|                    Δ                     |      -195 |      -195 |      -195 |      -195 |      -195 |      -196 |      -195 |       126 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       126 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        82 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       208 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       126 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       126 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12336 |     12485 |     12534 |     12640 |     12763 |     14094 |     14094 |        80 |
|                  jbird                   |      4889 |      5042 |      5104 |      5149 |      5206 |      5439 |      5571 |       196 |
|                    Δ                     |     -7447 |     -7443 |     -7430 |     -7491 |     -7557 |     -8655 |     -8523 |       116 |
|              Improvement %               |        60 |        60 |        59 |        59 |        59 |        61 |        60 |       116 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12328 |     12476 |     12534 |     12640 |     12763 |     14095 |     14095 |        80 |
|                  jbird                   |      4891 |      5046 |      5104 |      5153 |      5202 |      5444 |      5575 |       196 |
|                    Δ                     |     -7437 |     -7430 |     -7430 |     -7487 |     -7561 |     -8651 |     -8520 |       116 |
|              Improvement %               |        60 |        60 |        59 |        59 |        59 |        61 |        60 |       116 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        81 |        80 |        80 |        79 |        78 |        71 |        71 |        80 |
|                  jbird                   |       205 |       198 |       196 |       194 |       192 |       184 |       179 |       196 |
|                    Δ                     |       124 |       118 |       116 |       115 |       114 |       113 |       108 |       116 |
|              Improvement %               |       153 |       148 |       145 |       146 |       146 |       159 |       152 |       116 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        46 |       211 |       380 |       553 |       656 |       725 |       725 |        80 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       196 |
|                    Δ                     |        -2 |      -166 |      -335 |      -508 |      -611 |      -680 |      -680 |       116 |
|              Improvement %               |         4 |        79 |        88 |        92 |        93 |        94 |        94 |       116 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        80 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       196 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       116 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       116 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        80 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       196 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       116 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       116 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       328 |       328 |       329 |       331 |       331 |        80 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       196 |
|                    Δ                     |      -193 |      -193 |      -193 |      -193 |      -194 |      -195 |      -195 |       116 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       116 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        80 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       196 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       116 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       116 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       148 |       154 |       156 |       160 |       167 |       186 |       224 |      6174 |
|                  jbird                   |        59 |        61 |        61 |        62 |        64 |        79 |       159 |     15289 |
|                    Δ                     |       -89 |       -93 |       -95 |       -98 |      -103 |      -107 |       -65 |      9115 |
|              Improvement %               |        60 |        60 |        61 |        61 |        62 |        58 |        29 |      9115 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       150 |       156 |       158 |       162 |       169 |       185 |       225 |      6174 |
|                  jbird                   |        60 |        62 |        63 |        63 |        65 |        81 |       161 |     15289 |
|                    Δ                     |       -90 |       -94 |       -95 |       -99 |      -104 |      -104 |       -64 |      9115 |
|              Improvement %               |        60 |        60 |        60 |        61 |        62 |        56 |        28 |      9115 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6745 |      6495 |      6403 |      6255 |      6003 |      5367 |      4474 |      6174 |
|                  jbird                   |     17009 |     16495 |     16375 |     16231 |     15743 |     12591 |      6283 |     15289 |
|                    Δ                     |     10264 |     10000 |      9972 |      9976 |      9740 |      7224 |      1809 |      9115 |
|              Improvement %               |       152 |       154 |       156 |       159 |       162 |       135 |        40 |      9115 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       211 |       384 |       567 |       678 |       740 |       749 |      6174 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15289 |
|                    Δ                     |         0 |      -180 |      -353 |      -536 |      -647 |      -709 |      -718 |      9115 |
|              Improvement %               |         0 |        85 |        92 |        95 |        95 |        96 |        96 |      9115 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6174 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15289 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9115 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6174 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15289 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      9115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9115 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6174 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15289 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      9115 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      9115 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6174 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15289 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      9115 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      9115 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4069 |      4102 |      4114 |      4125 |      4139 |      4280 |      4314 |      6174 |
|                  jbird                   |      1633 |      1634 |      1635 |      1635 |      1635 |      1653 |      1685 |     15289 |
|                    Δ                     |     -2436 |     -2468 |     -2479 |     -2490 |     -2504 |     -2627 |     -2629 |      9115 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |      9115 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6174 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15289 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      9115 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      9115 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       157 |       159 |       163 |       169 |       189 |       220 |      6069 |
|                  jbird                   |        63 |        65 |        66 |        67 |        70 |        85 |       145 |     14174 |
|                    Δ                     |       -89 |       -92 |       -93 |       -96 |       -99 |      -104 |       -75 |      8105 |
|              Improvement %               |        59 |        59 |        58 |        59 |        59 |        55 |        34 |      8105 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       159 |       161 |       164 |       171 |       186 |       213 |      6069 |
|                  jbird                   |        65 |        67 |        68 |        68 |        72 |        86 |       147 |     14174 |
|                    Δ                     |       -89 |       -92 |       -93 |       -96 |       -99 |      -100 |       -66 |      8105 |
|              Improvement %               |        58 |        58 |        58 |        59 |        58 |        54 |        31 |      8105 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6559 |      6359 |      6279 |      6151 |      5919 |      5307 |      4539 |      6069 |
|                  jbird                   |     15758 |     15279 |     15159 |     14983 |     14199 |     11719 |      6891 |     14174 |
|                    Δ                     |      9199 |      8920 |      8880 |      8832 |      8280 |      6412 |      2352 |      8105 |
|              Improvement %               |       140 |       140 |       141 |       144 |       140 |       121 |        52 |      8105 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       201 |       384 |       555 |       661 |       730 |       730 |      6069 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14174 |
|                    Δ                     |         0 |      -170 |      -353 |      -524 |      -630 |      -699 |      -699 |      8105 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      8105 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6069 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14174 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8105 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8105 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6069 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14174 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8105 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8105 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6069 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14174 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      8105 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8105 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6069 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14174 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      8105 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      8105 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4132 |      4166 |      4178 |      4188 |      4202 |      4346 |      4378 |      6069 |
|                  jbird                   |      1711 |      1711 |      1712 |      1713 |      1714 |      1733 |      1764 |     14174 |
|                    Δ                     |     -2421 |     -2455 |     -2466 |     -2475 |     -2488 |     -2613 |     -2614 |      8105 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        60 |      8105 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6069 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14174 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      8105 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      8105 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       246 |       259 |       265 |       276 |       286 |       305 |       464 |      3676 |
|                  jbird                   |        62 |        66 |        67 |        69 |        73 |        82 |       126 |     13957 |
|                    Δ                     |      -184 |      -193 |      -198 |      -207 |      -213 |      -223 |      -338 |     10281 |
|              Improvement %               |        75 |        75 |        75 |        75 |        74 |        73 |        73 |     10281 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       248 |       261 |       267 |       278 |       287 |       304 |       465 |      3676 |
|                  jbird                   |        64 |        68 |        69 |        71 |        75 |        83 |       129 |     13957 |
|                    Δ                     |      -184 |      -193 |      -198 |      -207 |      -212 |      -221 |      -336 |     10281 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        73 |        72 |     10281 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4065 |      3857 |      3769 |      3619 |      3497 |      3283 |      2157 |      3676 |
|                  jbird                   |     16173 |     15079 |     14975 |     14455 |     13719 |     12183 |      7952 |     13957 |
|                    Δ                     |     12108 |     11222 |     11206 |     10836 |     10222 |      8900 |      5795 |     10281 |
|              Improvement %               |       298 |       291 |       297 |       299 |       292 |       271 |       269 |     10281 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       106 |       182 |       255 |       301 |       330 |       330 |      3676 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13957 |
|                    Δ                     |         0 |       -75 |      -151 |      -224 |      -270 |      -299 |      -299 |     10281 |
|              Improvement %               |         0 |        71 |        83 |        88 |        90 |        91 |        91 |     10281 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3676 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13957 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     10281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10281 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3676 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13957 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |     10281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10281 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3676 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |     10281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |     10281 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3676 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13957 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |     10281 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |     10281 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8546 |      8577 |      8577 |      8577 |      8593 |      8741 |      8801 |      3676 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1956 |      1971 |      2204 |     13957 |
|                    Δ                     |     -6591 |     -6622 |     -6622 |     -6622 |     -6637 |     -6770 |     -6597 |     10281 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        75 |     10281 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3676 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13957 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     10281 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |     10281 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10034 |     10207 |     10412 |     10576 |     10781 |     12630 |     12630 |        96 |
|                  jbird                   |      3314 |      3383 |      3420 |      3461 |      3516 |      3707 |      4019 |       291 |
|                    Δ                     |     -6720 |     -6824 |     -6992 |     -7115 |     -7265 |     -8923 |     -8611 |       195 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        71 |        68 |       195 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10032 |     10207 |     10412 |     10576 |     10772 |     12619 |     12619 |        96 |
|                  jbird                   |      3319 |      3385 |      3422 |      3463 |      3514 |      3713 |      4012 |       291 |
|                    Δ                     |     -6713 |     -6822 |     -6990 |     -7113 |     -7258 |     -8906 |     -8607 |       195 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        71 |        68 |       195 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |        98 |        96 |        94 |        93 |        79 |        79 |        96 |
|                  jbird                   |       302 |       296 |       293 |       289 |       284 |       270 |       249 |       291 |
|                    Δ                     |       202 |       198 |       197 |       195 |       191 |       191 |       170 |       195 |
|              Improvement %               |       202 |       202 |       205 |       207 |       205 |       242 |       215 |       195 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       238 |       441 |       646 |       783 |       856 |       856 |        96 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       291 |
|                    Δ                     |        -3 |      -200 |      -403 |      -608 |      -745 |      -818 |      -818 |       195 |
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
|                foundation                |        55 |        72 |        73 |        74 |        77 |        94 |       157 |     12891 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        29 |        59 |     40629 |
|                    Δ                     |       -35 |       -51 |       -52 |       -53 |       -56 |       -65 |       -98 |     27738 |
|              Improvement %               |        64 |        71 |        71 |        72 |        73 |        69 |        62 |     27738 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        56 |        74 |        75 |        76 |        78 |        93 |       149 |     12891 |
|                  jbird                   |        22 |        22 |        23 |        23 |        23 |        31 |        53 |     40629 |
|                    Δ                     |       -34 |       -52 |       -52 |       -53 |       -55 |       -62 |       -96 |     27738 |
|              Improvement %               |        61 |        70 |        69 |        70 |        71 |        67 |        64 |     27738 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        14 |        14 |        13 |        13 |        11 |         6 |     12891 |
|                  jbird                   |        50 |        49 |        48 |        48 |        47 |        35 |        17 |     40629 |
|                    Δ                     |        32 |        35 |        34 |        35 |        34 |        24 |        11 |     27738 |
|              Improvement %               |       178 |       250 |       243 |       269 |       262 |       218 |       183 |     27738 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        54 |        78 |       101 |       115 |       124 |       124 |     12891 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40629 |
|                    Δ                     |         0 |       -23 |       -47 |       -70 |       -84 |       -93 |       -93 |     27738 |
|              Improvement %               |         0 |        43 |        60 |        69 |        73 |        75 |        75 |     27738 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12891 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40629 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     27738 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27738 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12891 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40629 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     27738 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27738 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12891 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40629 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     27738 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     27738 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12891 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40629 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     27738 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     27738 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1139 |      1140 |      1141 |      1148 |      1149 |      1163 |      1335 |     12891 |
|                  jbird                   |       556 |       556 |       556 |       557 |       557 |       567 |       613 |     40629 |
|                    Δ                     |      -583 |      -584 |      -585 |      -591 |      -592 |      -596 |      -722 |     27738 |
|              Improvement %               |        51 |        51 |        51 |        51 |        52 |        51 |        54 |     27738 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12891 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40629 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     27738 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     27738 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       214 |       221 |       224 |       229 |       239 |       261 |       289 |      4342 |
|                  jbird                   |        53 |        55 |        55 |        56 |        57 |        69 |       132 |     16881 |
|                    Δ                     |      -161 |      -166 |      -169 |      -173 |      -182 |      -192 |      -157 |     12539 |
|              Improvement %               |        75 |        75 |        75 |        76 |        76 |        74 |        54 |     12539 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       215 |       222 |       226 |       231 |       242 |       261 |       291 |      4342 |
|                  jbird                   |        55 |        56 |        57 |        58 |        59 |        71 |       136 |     16881 |
|                    Δ                     |      -160 |      -166 |      -169 |      -173 |      -183 |      -190 |      -155 |     12539 |
|              Improvement %               |        74 |        75 |        75 |        75 |        76 |        73 |        53 |     12539 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4684 |      4535 |      4471 |      4367 |      4179 |      3831 |      3456 |      4342 |
|                  jbird                   |     18765 |     18319 |     18127 |     17791 |     17503 |     14471 |      7554 |     16881 |
|                    Δ                     |     14081 |     13784 |     13656 |     13424 |     13324 |     10640 |      4098 |     12539 |
|              Improvement %               |       301 |       304 |       305 |       307 |       319 |       278 |       119 |     12539 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       122 |       221 |       317 |       374 |       408 |       412 |      4342 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16881 |
|                    Δ                     |         0 |       -91 |      -190 |      -286 |      -343 |      -377 |      -381 |     12539 |
|              Improvement %               |         0 |        75 |        86 |        90 |        92 |        92 |        92 |     12539 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4342 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16881 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     12539 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12539 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4342 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16881 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     12539 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12539 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4342 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16881 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     12539 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     12539 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4342 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16881 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     12539 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     12539 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7022 |      7037 |      7037 |      7045 |      7053 |      7205 |      7236 |      4342 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1910 |     16881 |
|                    Δ                     |     -5460 |     -5474 |     -5474 |     -5482 |     -5490 |     -5627 |     -5326 |     12539 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        74 |     12539 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4342 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16881 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12539 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     12539 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       337 |       341 |       349 |       360 |       390 |       508 |      2869 |
|                  jbird                   |        32 |        33 |        33 |        34 |        35 |        45 |       124 |     26960 |
|                    Δ                     |      -296 |      -304 |      -308 |      -315 |      -325 |      -345 |      -384 |     24091 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        76 |     24091 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       330 |       338 |       343 |       351 |       361 |       389 |       509 |      2869 |
|                  jbird                   |        34 |        34 |        35 |        36 |        37 |        47 |       125 |     26960 |
|                    Δ                     |      -296 |      -304 |      -308 |      -315 |      -324 |      -342 |      -384 |     24091 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        88 |        75 |     24091 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3046 |      2971 |      2931 |      2865 |      2775 |      2563 |      1970 |      2869 |
|                  jbird                   |     31291 |     30623 |     30191 |     29455 |     28415 |     22479 |      8086 |     26960 |
|                    Δ                     |     28245 |     27652 |     27260 |     26590 |     25640 |     19916 |      6116 |     24091 |
|              Improvement %               |       927 |       931 |       930 |       928 |       924 |       777 |       310 |     24091 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       120 |       211 |       302 |       358 |       390 |       395 |      2869 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26960 |
|                    Δ                     |         0 |       -89 |      -180 |      -271 |      -327 |      -359 |      -364 |     24091 |
|              Improvement %               |         0 |        74 |        85 |        90 |        91 |        92 |        92 |     24091 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2869 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26960 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     24091 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24091 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2869 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26960 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     24091 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24091 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2869 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26960 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     24091 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     24091 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2869 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26960 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     24091 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     24091 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8687 |      8700 |      8708 |      8716 |      8733 |      8913 |      9119 |      2869 |
|                  jbird                   |       947 |       948 |       948 |       948 |       948 |       953 |      1022 |     26960 |
|                    Δ                     |     -7740 |     -7752 |     -7760 |     -7768 |     -7785 |     -7960 |     -8097 |     24091 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     24091 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2869 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26960 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     24091 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     24091 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67458 |     70719 |     72639 |     74239 |     77567 |     91199 |    111292 |     13044 |
|                  jbird                   |      7375 |      7667 |      7751 |      7919 |      8083 |     10215 |     43833 |     89138 |
|                    Δ                     |    -60083 |    -63052 |    -64888 |    -66320 |    -69484 |    -80984 |    -67459 |     76094 |
|              Improvement %               |        89 |        89 |        89 |        89 |        90 |        89 |        61 |     76094 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     69000 |     72319 |     74175 |     75839 |     79295 |     91647 |    110751 |     13044 |
|                  jbird                   |      8999 |      9335 |      9423 |      9591 |      9839 |     12631 |     45542 |     89138 |
|                    Δ                     |    -60001 |    -62984 |    -64752 |    -66248 |    -69456 |    -79016 |    -65209 |     76094 |
|              Improvement %               |        87 |        87 |        87 |        87 |        88 |        86 |        59 |     76094 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        13 |        13 |        11 |         9 |     13044 |
|                  jbird                   |       136 |       130 |       129 |       126 |       124 |        98 |        23 |     89138 |
|                    Δ                     |       121 |       116 |       115 |       113 |       111 |        87 |        14 |     76094 |
|              Improvement %               |       807 |       829 |       821 |       869 |       854 |       791 |       156 |     76094 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       242 |       446 |       655 |       782 |       867 |       867 |     13044 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     89138 |
|                    Δ                     |         0 |      -211 |      -415 |      -624 |      -751 |      -836 |      -836 |     76094 |
|              Improvement %               |         0 |        87 |        93 |        95 |        96 |        96 |        96 |     76094 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     13044 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89138 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     76094 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76094 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     13044 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89138 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     76094 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76094 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     13044 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89138 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     76094 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     76094 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     13044 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89138 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     76094 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     76094 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1855 |      1872 |      1880 |      1888 |      1896 |      2040 |      2079 |     13044 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       245 |     89138 |
|                    Δ                     |     -1650 |     -1667 |     -1675 |     -1683 |     -1691 |     -1830 |     -1834 |     76094 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        88 |     76094 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     13044 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89138 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     76094 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     76094 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1736 |      1787 |      1818 |      1840 |      1870 |      1948 |      1999 |       549 |
|                  jbird                   |       624 |       637 |       644 |       654 |       670 |       708 |       843 |      1533 |
|                    Δ                     |     -1112 |     -1150 |     -1174 |     -1186 |     -1200 |     -1240 |     -1156 |       984 |
|              Improvement %               |        64 |        64 |        65 |        64 |        64 |        64 |        58 |       984 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1738 |      1789 |      1820 |      1842 |      1872 |      1948 |      1990 |       549 |
|                  jbird                   |       626 |       639 |       645 |       656 |       670 |       709 |       846 |      1533 |
|                    Δ                     |     -1112 |     -1150 |     -1175 |     -1186 |     -1202 |     -1239 |     -1144 |       984 |
|              Improvement %               |        64 |        64 |        65 |        64 |        64 |        64 |        57 |       984 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       576 |       560 |       550 |       544 |       535 |       514 |       500 |       549 |
|                  jbird                   |      1602 |      1569 |      1555 |      1530 |      1493 |      1414 |      1187 |      1533 |
|                    Δ                     |      1026 |      1009 |      1005 |       986 |       958 |       900 |       687 |       984 |
|              Improvement %               |       178 |       180 |       183 |       181 |       179 |       175 |       137 |       984 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       141 |       257 |       371 |       441 |       481 |       487 |       549 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1533 |
|                    Δ                     |         1 |      -109 |      -225 |      -338 |      -408 |      -448 |      -454 |       984 |
|              Improvement %               |        -3 |        77 |        88 |        91 |        93 |        93 |        93 |       984 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       549 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       984 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       984 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       549 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       984 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       984 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       549 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       984 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       984 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       549 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1533 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       984 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       984 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        44 |        45 |       549 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1533 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -27 |       -28 |       984 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        61 |        62 |       984 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       549 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       984 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       984 |

<p>
</details>

