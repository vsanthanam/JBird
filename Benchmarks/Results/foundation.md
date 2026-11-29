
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
|                foundation                |      2362 |      2415 |      2441 |      2474 |      2509 |      2576 |      2805 |       408 |
|                  jbird                   |       872 |       902 |       913 |       933 |       953 |      1176 |      7407 |      1070 |
|                    Δ                     |     -1490 |     -1513 |     -1528 |     -1541 |     -1556 |     -1400 |      4602 |       662 |
|              Improvement %               |        63 |        63 |        63 |        62 |        62 |        54 |      -164 |       662 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2363 |      2417 |      2441 |      2476 |      2509 |      2578 |      2796 |       408 |
|                  jbird                   |       874 |       904 |       915 |       933 |       954 |      1172 |      1387 |      1070 |
|                    Δ                     |     -1489 |     -1513 |     -1526 |     -1543 |     -1555 |     -1406 |     -1409 |       662 |
|              Improvement %               |        63 |        63 |        63 |        62 |        62 |        55 |        50 |       662 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       423 |       414 |       410 |       404 |       399 |       388 |       357 |       408 |
|                  jbird                   |      1147 |      1109 |      1095 |      1072 |      1049 |       851 |       135 |      1070 |
|                    Δ                     |       724 |       695 |       685 |       668 |       650 |       463 |      -222 |       662 |
|              Improvement %               |       171 |       168 |       167 |       165 |       163 |       119 |       -62 |       662 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       205 |       384 |       563 |       665 |       735 |       735 |       408 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1070 |
|                    Δ                     |         1 |      -172 |      -351 |      -530 |      -632 |      -702 |      -702 |       662 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        96 |        96 |       662 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       408 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1070 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       408 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1070 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       408 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1070 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       662 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       662 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       408 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1070 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       662 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       662 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        66 |        67 |       408 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1070 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -41 |       662 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       662 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       408 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1070 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       662 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       662 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2431 |      2494 |      2517 |      2544 |      2585 |      2703 |      2754 |       395 |
|                  jbird                   |       966 |       997 |      1011 |      1031 |      1052 |      1099 |      1224 |       980 |
|                    Δ                     |     -1465 |     -1497 |     -1506 |     -1513 |     -1533 |     -1604 |     -1530 |       585 |
|              Improvement %               |        60 |        60 |        60 |        59 |        59 |        59 |        56 |       585 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2433 |      2494 |      2519 |      2544 |      2587 |      2701 |      2758 |       395 |
|                  jbird                   |       967 |       999 |      1013 |      1032 |      1052 |      1098 |      1227 |       980 |
|                    Δ                     |     -1466 |     -1495 |     -1506 |     -1512 |     -1535 |     -1603 |     -1531 |       585 |
|              Improvement %               |        60 |        60 |        60 |        59 |        59 |        59 |        56 |       585 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       411 |       401 |       397 |       393 |       387 |       370 |       363 |       395 |
|                  jbird                   |      1036 |      1003 |       989 |       970 |       951 |       910 |       817 |       980 |
|                    Δ                     |       625 |       602 |       592 |       577 |       564 |       540 |       454 |       585 |
|              Improvement %               |       152 |       150 |       149 |       147 |       146 |       146 |       125 |       585 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       200 |       373 |       545 |       643 |       711 |       711 |       395 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       980 |
|                    Δ                     |         1 |      -167 |      -340 |      -512 |      -610 |      -678 |      -678 |       585 |
|              Improvement %               |        -3 |        84 |        91 |        94 |        95 |        95 |        95 |       585 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       980 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       585 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       585 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       980 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       585 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       585 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       395 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       980 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       585 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       585 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       395 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       980 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       585 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       585 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        68 |       395 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       980 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       585 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |       585 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       395 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       980 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       585 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       585 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       590 |       608 |       617 |       629 |       644 |       688 |       717 |      1601 |
|                  jbird                   |       226 |       232 |       234 |       239 |       247 |       270 |       325 |      4161 |
|                    Δ                     |      -364 |      -376 |      -383 |      -390 |      -397 |      -418 |      -392 |      2560 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        61 |        55 |      2560 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       592 |       609 |       619 |       631 |       644 |       686 |       710 |      1601 |
|                  jbird                   |       227 |       234 |       236 |       240 |       249 |       270 |       326 |      4161 |
|                    Δ                     |      -365 |      -375 |      -383 |      -391 |      -395 |      -416 |      -384 |      2560 |
|              Improvement %               |        62 |        62 |        62 |        62 |        61 |        61 |        54 |      2560 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1695 |      1646 |      1622 |      1590 |      1553 |      1455 |      1395 |      1601 |
|                  jbird                   |      4428 |      4311 |      4279 |      4195 |      4049 |      3711 |      3079 |      4161 |
|                    Δ                     |      2733 |      2665 |      2657 |      2605 |      2496 |      2256 |      1684 |      2560 |
|              Improvement %               |       161 |       162 |       164 |       164 |       161 |       155 |       121 |      2560 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       206 |       383 |       552 |       661 |       722 |       732 |      1601 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4161 |
|                    Δ                     |         1 |      -175 |      -352 |      -521 |      -630 |      -691 |      -701 |      2560 |
|              Improvement %               |        -3 |        85 |        92 |        94 |        95 |        96 |        96 |      2560 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1601 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4161 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2560 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1601 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4161 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2560 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1601 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4161 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2560 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2560 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1601 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4161 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2560 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2560 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16207 |     16253 |     16269 |     16286 |     16310 |     16531 |     16742 |      1601 |
|                  jbird                   |      6469 |      6472 |      6472 |      6476 |      6488 |      6525 |      6667 |      4161 |
|                    Δ                     |     -9738 |     -9781 |     -9797 |     -9810 |     -9822 |    -10006 |    -10075 |      2560 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |      2560 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1601 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4161 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2560 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2560 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       602 |       622 |       631 |       646 |       665 |       698 |       742 |      1562 |
|                  jbird                   |       247 |       252 |       258 |       267 |       278 |       298 |       318 |      3771 |
|                    Δ                     |      -355 |      -370 |      -373 |      -379 |      -387 |      -400 |      -424 |      2209 |
|              Improvement %               |        59 |        59 |        59 |        59 |        58 |        57 |        57 |      2209 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       604 |       624 |       633 |       647 |       665 |       700 |       735 |      1562 |
|                  jbird                   |       249 |       254 |       260 |       269 |       279 |       298 |       319 |      3771 |
|                    Δ                     |      -355 |      -370 |      -373 |      -378 |      -386 |      -402 |      -416 |      2209 |
|              Improvement %               |        59 |        59 |        59 |        58 |        58 |        57 |        57 |      2209 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1660 |      1608 |      1585 |      1549 |      1505 |      1432 |      1348 |      1562 |
|                  jbird                   |      4047 |      3965 |      3881 |      3751 |      3601 |      3357 |      3147 |      3771 |
|                    Δ                     |      2387 |      2357 |      2296 |      2202 |      2096 |      1925 |      1799 |      2209 |
|              Improvement %               |       144 |       147 |       145 |       142 |       139 |       134 |       133 |      2209 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       199 |       373 |       541 |       646 |       708 |       717 |      1562 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3771 |
|                    Δ                     |         1 |      -168 |      -342 |      -510 |      -615 |      -677 |      -686 |      2209 |
|              Improvement %               |        -3 |        84 |        92 |        94 |        95 |        96 |        96 |      2209 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1562 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3771 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2209 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1562 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3771 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2209 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1562 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3771 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      2209 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      2209 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1562 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3771 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      2209 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      2209 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16458 |     16507 |     16523 |     16540 |     16564 |     16826 |     17001 |      1562 |
|                  jbird                   |      6782 |      6783 |      6787 |      6791 |      6803 |      6844 |      6971 |      3771 |
|                    Δ                     |     -9676 |     -9724 |     -9736 |     -9749 |     -9761 |     -9982 |    -10030 |      2209 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2209 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1562 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3771 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2209 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      2209 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1186 |      1218 |      1243 |      1287 |      1320 |      1390 |      1437 |       794 |
|                  jbird                   |       449 |       463 |       477 |       495 |       513 |       553 |       617 |      2058 |
|                    Δ                     |      -737 |      -755 |      -766 |      -792 |      -807 |      -837 |      -820 |      1264 |
|              Improvement %               |        62 |        62 |        62 |        62 |        61 |        60 |        57 |      1264 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1188 |      1220 |      1244 |      1288 |      1319 |      1392 |      1437 |       794 |
|                  jbird                   |       451 |       464 |       479 |       496 |       514 |       552 |       614 |      2058 |
|                    Δ                     |      -737 |      -756 |      -765 |      -792 |      -805 |      -840 |      -823 |      1264 |
|              Improvement %               |        62 |        62 |        61 |        61 |        61 |        60 |        57 |      1264 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       843 |       822 |       805 |       777 |       758 |       720 |       696 |       794 |
|                  jbird                   |      2226 |      2163 |      2097 |      2023 |      1950 |      1808 |      1620 |      2058 |
|                    Δ                     |      1383 |      1341 |      1292 |      1246 |      1192 |      1088 |       924 |      1264 |
|              Improvement %               |       164 |       163 |       160 |       160 |       157 |       151 |       133 |      1264 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       201 |       373 |       546 |       654 |       716 |       716 |       794 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2058 |
|                    Δ                     |         0 |      -169 |      -341 |      -514 |      -622 |      -684 |      -684 |      1264 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        96 |        96 |      1264 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       794 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2058 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1264 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1264 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       794 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2058 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1264 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1264 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       794 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2058 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1264 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1264 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       794 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2058 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1264 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1264 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        33 |        33 |        33 |       794 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2058 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       -20 |      1264 |
|              Improvement %               |        59 |        59 |        59 |        59 |        61 |        61 |        61 |      1264 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       794 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2058 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1264 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1264 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1203 |      1236 |      1252 |      1281 |      1317 |      1391 |      1509 |       789 |
|                  jbird                   |       495 |       505 |       516 |       536 |       549 |       583 |       625 |      1902 |
|                    Δ                     |      -708 |      -731 |      -736 |      -745 |      -768 |      -808 |      -884 |      1113 |
|              Improvement %               |        59 |        59 |        59 |        58 |        58 |        58 |        59 |      1113 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1205 |      1238 |      1254 |      1281 |      1318 |      1392 |      1503 |       789 |
|                  jbird                   |       497 |       507 |       518 |       536 |       550 |       582 |       618 |      1902 |
|                    Δ                     |      -708 |      -731 |      -736 |      -745 |      -768 |      -810 |      -885 |      1113 |
|              Improvement %               |        59 |        59 |        59 |        58 |        58 |        58 |        59 |      1113 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       831 |       810 |       799 |       781 |       760 |       720 |       663 |       789 |
|                  jbird                   |      2020 |      1980 |      1937 |      1869 |      1823 |      1717 |      1601 |      1902 |
|                    Δ                     |      1189 |      1170 |      1138 |      1088 |      1063 |       997 |       938 |      1113 |
|              Improvement %               |       143 |       144 |       142 |       139 |       140 |       138 |       141 |      1113 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       201 |       374 |       548 |       649 |       711 |       719 |       789 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      1902 |
|                    Δ                     |         0 |      -169 |      -342 |      -516 |      -617 |      -679 |      -687 |      1113 |
|              Improvement %               |         0 |        84 |        91 |        94 |        95 |        95 |        96 |      1113 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       789 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1902 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1113 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1113 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       789 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1902 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1113 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1113 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       789 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1902 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |      1113 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1113 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       789 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1902 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |      1113 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |      1113 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        33 |        34 |       789 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1902 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |      1113 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        59 |      1113 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       789 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1902 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      1113 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |      1113 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12072 |     12198 |     12280 |     12337 |     12476 |     12751 |     12751 |        82 |
|                  jbird                   |      4485 |      4628 |      4690 |      4784 |      4907 |      5173 |      5187 |       212 |
|                    Δ                     |     -7587 |     -7570 |     -7590 |     -7553 |     -7569 |     -7578 |     -7564 |       130 |
|              Improvement %               |        63 |        62 |        62 |        61 |        61 |        59 |        59 |       130 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12071 |     12190 |     12280 |     12337 |     12468 |     12769 |     12769 |        82 |
|                  jbird                   |      4487 |      4628 |      4686 |      4780 |      4903 |      5173 |      5189 |       212 |
|                    Δ                     |     -7584 |     -7562 |     -7594 |     -7557 |     -7565 |     -7596 |     -7580 |       130 |
|              Improvement %               |        63 |        62 |        62 |        61 |        61 |        59 |        59 |       130 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        83 |        82 |        81 |        81 |        80 |        78 |        78 |        82 |
|                  jbird                   |       223 |       216 |       213 |       209 |       204 |       193 |       193 |       212 |
|                    Δ                     |       140 |       134 |       132 |       128 |       124 |       115 |       115 |       130 |
|              Improvement %               |       169 |       163 |       163 |       158 |       155 |       147 |       147 |       130 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |       214 |       393 |       568 |       675 |       744 |       744 |        82 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       212 |
|                    Δ                     |        -4 |      -169 |      -348 |      -523 |      -630 |      -699 |      -699 |       130 |
|              Improvement %               |         9 |        79 |        89 |        92 |        93 |        94 |        94 |       130 |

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
|                foundation                |       323 |       323 |       323 |       323 |       324 |       326 |       326 |        82 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       130 |       212 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -195 |      -196 |      -196 |       130 |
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
|                foundation                |     12281 |     12476 |     12550 |     12640 |     12780 |     13796 |     13796 |        80 |
|                  jbird                   |      4914 |      5042 |      5132 |      5255 |      5407 |      5526 |      5548 |       194 |
|                    Δ                     |     -7367 |     -7434 |     -7418 |     -7385 |     -7373 |     -8270 |     -8248 |       114 |
|              Improvement %               |        60 |        60 |        59 |        58 |        58 |        60 |        60 |       114 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12281 |     12476 |     12550 |     12632 |     12780 |     13795 |     13795 |        80 |
|                  jbird                   |      4917 |      5042 |      5124 |      5259 |      5403 |      5526 |      5541 |       194 |
|                    Δ                     |     -7364 |     -7434 |     -7426 |     -7373 |     -7377 |     -8269 |     -8254 |       114 |
|              Improvement %               |        60 |        60 |        59 |        58 |        58 |        60 |        60 |       114 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        81 |        80 |        80 |        79 |        78 |        72 |        72 |        80 |
|                  jbird                   |       203 |       198 |       195 |       190 |       185 |       181 |       180 |       194 |
|                    Δ                     |       122 |       118 |       115 |       111 |       107 |       109 |       108 |       114 |
|              Improvement %               |       151 |       148 |       144 |       141 |       137 |       151 |       150 |       114 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        47 |       212 |       378 |       558 |       655 |       729 |       729 |        80 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       194 |
|                    Δ                     |        -4 |      -167 |      -333 |      -513 |      -610 |      -684 |      -684 |       114 |
|              Improvement %               |         9 |        79 |        88 |        92 |        93 |        94 |        94 |       114 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       194 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       114 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       114 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        80 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       194 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       114 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       114 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        80 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       194 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       114 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       114 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        80 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       194 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       114 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       114 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       328 |       329 |       329 |       331 |       331 |        80 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       194 |
|                    Δ                     |      -193 |      -193 |      -193 |      -194 |      -194 |      -195 |      -195 |       114 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       114 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        80 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       194 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       114 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       114 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       148 |       154 |       157 |       163 |       170 |       187 |       205 |      6143 |
|                  jbird                   |        59 |        60 |        61 |        62 |        64 |        78 |       105 |     15233 |
|                    Δ                     |       -89 |       -94 |       -96 |      -101 |      -106 |      -109 |      -100 |      9090 |
|              Improvement %               |        60 |        61 |        61 |        62 |        62 |        58 |        49 |      9090 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       150 |       156 |       159 |       164 |       172 |       185 |       208 |      6143 |
|                  jbird                   |        61 |        62 |        63 |        64 |        66 |        80 |        97 |     15233 |
|                    Δ                     |       -89 |       -94 |       -96 |      -100 |      -106 |      -105 |      -111 |      9090 |
|              Improvement %               |        59 |        60 |        60 |        61 |        62 |        57 |        53 |      9090 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6742 |      6495 |      6375 |      6155 |      5899 |      5359 |      4883 |      6143 |
|                  jbird                   |     16997 |     16543 |     16367 |     16087 |     15519 |     12839 |      9562 |     15233 |
|                    Δ                     |     10255 |     10048 |      9992 |      9932 |      9620 |      7480 |      4679 |      9090 |
|              Improvement %               |       152 |       155 |       157 |       161 |       163 |       140 |        96 |      9090 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       204 |       382 |       567 |       667 |       739 |       739 |      6143 |
|                  jbird                   |        30 |        30 |        31 |        31 |        31 |        31 |        31 |     15233 |
|                    Δ                     |         0 |      -174 |      -351 |      -536 |      -636 |      -708 |      -708 |      9090 |
|              Improvement %               |         0 |        85 |        92 |        95 |        95 |        96 |        96 |      9090 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6143 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15233 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9090 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9090 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6143 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15233 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      9090 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9090 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6143 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15233 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      9090 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      9090 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6143 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15233 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      9090 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      9090 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4085 |      4110 |      4125 |      4133 |      4143 |      4190 |      4272 |      6143 |
|                  jbird                   |      1639 |      1640 |      1640 |      1641 |      1641 |      1659 |      1702 |     15233 |
|                    Δ                     |     -2446 |     -2470 |     -2485 |     -2492 |     -2502 |     -2531 |     -2570 |      9090 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      9090 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6143 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15233 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      9090 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      9090 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       150 |       157 |       160 |       164 |       169 |       192 |       297 |      6057 |
|                  jbird                   |        63 |        66 |        66 |        69 |        70 |        85 |       106 |     14057 |
|                    Δ                     |       -87 |       -91 |       -94 |       -95 |       -99 |      -107 |      -191 |      8000 |
|              Improvement %               |        58 |        58 |        59 |        58 |        59 |        56 |        64 |      8000 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       159 |       161 |       165 |       171 |       188 |       299 |      6057 |
|                  jbird                   |        65 |        67 |        68 |        71 |        72 |        86 |       100 |     14057 |
|                    Δ                     |       -87 |       -92 |       -93 |       -94 |       -99 |      -102 |      -199 |      8000 |
|              Improvement %               |        57 |        58 |        58 |        57 |        58 |        54 |        67 |      8000 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6646 |      6359 |      6263 |      6115 |      5907 |      5223 |      3364 |      6057 |
|                  jbird                   |     15769 |     15263 |     15063 |     14495 |     14231 |     11839 |      9393 |     14057 |
|                    Δ                     |      9123 |      8904 |      8800 |      8380 |      8324 |      6616 |      6029 |      8000 |
|              Improvement %               |       137 |       140 |       141 |       137 |       141 |       127 |       179 |      8000 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       202 |       382 |       558 |       662 |       725 |       733 |      6057 |
|                  jbird                   |        30 |        30 |        30 |        31 |        31 |        31 |        31 |     14057 |
|                    Δ                     |         0 |      -172 |      -352 |      -527 |      -631 |      -694 |      -702 |      8000 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |      8000 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      6057 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14057 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8000 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8000 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      6057 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14057 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8000 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8000 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      6057 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14057 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      8000 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8000 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      6057 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14057 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      8000 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      8000 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4140 |      4174 |      4188 |      4198 |      4207 |      4272 |      4356 |      6057 |
|                  jbird                   |      1717 |      1718 |      1718 |      1719 |      1721 |      1736 |      1767 |     14057 |
|                    Δ                     |     -2423 |     -2456 |     -2470 |     -2479 |     -2486 |     -2536 |     -2589 |      8000 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      8000 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      6057 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14057 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      8000 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      8000 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       245 |       256 |       263 |       274 |       315 |       339 |       460 |      3638 |
|                  jbird                   |        59 |        62 |        64 |        68 |        70 |        82 |       144 |     14518 |
|                    Δ                     |      -186 |      -194 |      -199 |      -206 |      -245 |      -257 |      -316 |     10880 |
|              Improvement %               |        76 |        76 |        76 |        75 |        78 |        76 |        69 |     10880 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       247 |       258 |       265 |       275 |       317 |       341 |       461 |      3638 |
|                  jbird                   |        61 |        64 |        66 |        70 |        72 |        83 |       145 |     14518 |
|                    Δ                     |      -186 |      -194 |      -199 |      -205 |      -245 |      -258 |      -316 |     10880 |
|              Improvement %               |        75 |        75 |        75 |        75 |        77 |        76 |        69 |     10880 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4082 |      3903 |      3801 |      3655 |      3173 |      2949 |      2176 |      3638 |
|                  jbird                   |     16937 |     16143 |     15567 |     14783 |     14255 |     12199 |      6967 |     14518 |
|                    Δ                     |     12855 |     12240 |     11766 |     11128 |     11082 |      9250 |      4791 |     10880 |
|              Improvement %               |       315 |       314 |       310 |       304 |       349 |       314 |       220 |     10880 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       104 |       180 |       255 |       298 |       324 |       328 |      3638 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14518 |
|                    Δ                     |         0 |       -73 |      -149 |      -224 |      -267 |      -293 |      -297 |     10880 |
|              Improvement %               |         0 |        70 |        83 |        88 |        90 |        90 |        91 |     10880 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3638 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14518 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     10880 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10880 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3638 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14518 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |     10880 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10880 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3638 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |     10880 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |     10880 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3638 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14518 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |     10880 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |     10880 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8546 |      8577 |      8577 |      8577 |      8593 |      8618 |      8650 |      3638 |
|                  jbird                   |      1983 |      1983 |      1983 |      1983 |      1983 |      1999 |      2268 |     14518 |
|                    Δ                     |     -6563 |     -6594 |     -6594 |     -6594 |     -6610 |     -6619 |     -6382 |     10880 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        74 |     10880 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3638 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14518 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     10880 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |     10880 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10294 |     10527 |     10666 |     10977 |     12206 |     12906 |     12906 |        92 |
|                  jbird                   |      3619 |      3750 |      3844 |      3940 |      4000 |      4090 |      4296 |       260 |
|                    Δ                     |     -6675 |     -6777 |     -6822 |     -7037 |     -8206 |     -8816 |     -8610 |       168 |
|              Improvement %               |        65 |        64 |        64 |        64 |        67 |        68 |        67 |       168 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     10292 |     10519 |     10658 |     10977 |     12206 |     12896 |     12896 |        92 |
|                  jbird                   |      3621 |      3752 |      3842 |      3938 |      3994 |      4094 |      4289 |       260 |
|                    Δ                     |     -6671 |     -6767 |     -6816 |     -7039 |     -8212 |     -8802 |     -8607 |       168 |
|              Improvement %               |        65 |        64 |        64 |        64 |        67 |        68 |        67 |       168 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        97 |        95 |        94 |        91 |        82 |        77 |        77 |        92 |
|                  jbird                   |       276 |       267 |       260 |       254 |       250 |       245 |       233 |       260 |
|                    Δ                     |       179 |       172 |       166 |       163 |       168 |       168 |       156 |       168 |
|              Improvement %               |       185 |       181 |       177 |       179 |       205 |       218 |       203 |       168 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |       227 |       432 |       628 |       744 |       818 |       818 |        92 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       260 |
|                    Δ                     |        -3 |      -189 |      -394 |      -590 |      -706 |      -780 |      -780 |       168 |
|              Improvement %               |         8 |        83 |        91 |        94 |        95 |        95 |        95 |       168 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        92 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       260 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       168 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        92 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       260 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       168 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        92 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       260 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       168 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       168 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        92 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       260 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       168 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       168 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       318 |       318 |       318 |       318 |       318 |       322 |       322 |        92 |
|                  jbird                   |       132 |       132 |       132 |       132 |       132 |       133 |       133 |       260 |
|                    Δ                     |      -186 |      -186 |      -186 |      -186 |      -186 |      -189 |      -189 |       168 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        59 |        59 |       168 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        92 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       260 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       168 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       168 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        72 |        73 |        73 |        74 |        77 |        93 |       195 |     12876 |
|                  jbird                   |        20 |        21 |        21 |        22 |        23 |        32 |        65 |     40099 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -54 |       -61 |      -130 |     27223 |
|              Improvement %               |        72 |        71 |        71 |        70 |        70 |        66 |        67 |     27223 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        74 |        75 |        76 |        78 |        92 |       197 |     12876 |
|                  jbird                   |        22 |        22 |        23 |        23 |        24 |        34 |        57 |     40099 |
|                    Δ                     |       -51 |       -52 |       -52 |       -53 |       -54 |       -58 |      -140 |     27223 |
|              Improvement %               |        70 |        70 |        69 |        70 |        69 |        63 |        71 |     27223 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        13 |        13 |        11 |         5 |     12876 |
|                  jbird                   |        49 |        48 |        47 |        46 |        44 |        31 |        15 |     40099 |
|                    Δ                     |        35 |        34 |        33 |        33 |        31 |        20 |        10 |     27223 |
|              Improvement %               |       250 |       243 |       236 |       254 |       238 |       182 |       200 |     27223 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        54 |        77 |       101 |       115 |       123 |       124 |     12876 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     40099 |
|                    Δ                     |         0 |       -24 |       -47 |       -71 |       -85 |       -93 |       -94 |     27223 |
|              Improvement %               |         0 |        44 |        61 |        70 |        74 |        76 |        76 |     27223 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12876 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40099 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     27223 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27223 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12876 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40099 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     27223 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     27223 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       157 |     12876 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40099 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        13 |     27223 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -8 |     27223 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        18 |     12876 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40099 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        45 |     27223 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -250 |     27223 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1140 |      1141 |      1142 |      1149 |      1149 |      1164 |      1193 |     12876 |
|                  jbird                   |       557 |       557 |       557 |       558 |       558 |       568 |       596 |     40099 |
|                    Δ                     |      -583 |      -584 |      -585 |      -591 |      -591 |      -596 |      -597 |     27223 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        50 |     27223 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |     12876 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40099 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       166 |     27223 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -4150 |     27223 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       214 |       223 |       227 |       231 |       238 |       258 |       283 |      4319 |
|                  jbird                   |        50 |        52 |        53 |        53 |        55 |        66 |       103 |     17673 |
|                    Δ                     |      -164 |      -171 |      -174 |      -178 |      -183 |      -192 |      -180 |     13354 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        74 |        64 |     13354 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       215 |       224 |       228 |       233 |       240 |       255 |       286 |      4319 |
|                  jbird                   |        52 |        54 |        54 |        55 |        57 |        68 |       106 |     17673 |
|                    Δ                     |      -163 |      -170 |      -174 |      -178 |      -183 |      -187 |      -180 |     13354 |
|              Improvement %               |        76 |        76 |        76 |        76 |        76 |        73 |        63 |     13354 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4680 |      4495 |      4415 |      4323 |      4211 |      3871 |      3532 |      4319 |
|                  jbird                   |     19835 |     19231 |     19039 |     18735 |     18047 |     15111 |      9740 |     17673 |
|                    Δ                     |     15155 |     14736 |     14624 |     14412 |     13836 |     11240 |      6208 |     13354 |
|              Improvement %               |       324 |       328 |       331 |       333 |       329 |       290 |       176 |     13354 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       122 |       218 |       314 |       368 |       405 |       409 |      4319 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     17673 |
|                    Δ                     |         0 |       -91 |      -187 |      -283 |      -337 |      -374 |      -378 |     13354 |
|              Improvement %               |         0 |        75 |        86 |        90 |        92 |        92 |        92 |     13354 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      4319 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17673 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     13354 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13354 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      4319 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17673 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     13354 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13354 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      4319 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17673 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |     13354 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     13354 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      4319 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17673 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |     13354 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |     13354 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7026 |      7041 |      7041 |      7049 |      7062 |      7086 |      7197 |      4319 |
|                  jbird                   |      1626 |      1626 |      1626 |      1626 |      1626 |      1638 |      1815 |     17673 |
|                    Δ                     |     -5400 |     -5415 |     -5415 |     -5423 |     -5436 |     -5448 |     -5382 |     13354 |
|              Improvement %               |        77 |        77 |        77 |        77 |        77 |        77 |        75 |     13354 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      4319 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17673 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     13354 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |     13354 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       336 |       340 |       347 |       355 |       385 |       520 |      2882 |
|                  jbird                   |        41 |        43 |        43 |        44 |        47 |        57 |        92 |     21066 |
|                    Δ                     |      -287 |      -293 |      -297 |      -303 |      -308 |      -328 |      -428 |     18184 |
|              Improvement %               |        88 |        87 |        87 |        87 |        87 |        85 |        82 |     18184 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       330 |       338 |       342 |       349 |       357 |       382 |       522 |      2882 |
|                  jbird                   |        43 |        45 |        45 |        46 |        49 |        59 |        95 |     21066 |
|                    Δ                     |      -287 |      -293 |      -297 |      -303 |      -308 |      -323 |      -427 |     18184 |
|              Improvement %               |        87 |        87 |        87 |        87 |        86 |        85 |        82 |     18184 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3045 |      2975 |      2937 |      2883 |      2819 |      2601 |      1923 |      2882 |
|                  jbird                   |     24291 |     23407 |     23135 |     22879 |     21279 |     17535 |     10860 |     21066 |
|                    Δ                     |     21246 |     20432 |     20198 |     19996 |     18460 |     14934 |      8937 |     18184 |
|              Improvement %               |       698 |       687 |       688 |       694 |       655 |       574 |       465 |     18184 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       122 |       212 |       303 |       357 |       391 |       395 |      2882 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     21066 |
|                    Δ                     |         0 |       -92 |      -182 |      -273 |      -327 |      -361 |      -365 |     18184 |
|              Improvement %               |         0 |        75 |        86 |        90 |        92 |        92 |        92 |     18184 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2882 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21066 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     18184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18184 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2882 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21066 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     18184 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18184 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2882 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     21066 |
|                    Δ                     |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2666 |     -2667 |     18184 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     18184 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2882 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     21066 |
|                    Δ                     |        74 |        74 |        74 |        74 |        74 |        74 |        70 |     18184 |
|              Improvement %               |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -36 |     18184 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8700 |      8716 |      8716 |      8724 |      8741 |      8905 |      9134 |      2882 |
|                  jbird                   |      1134 |      1135 |      1135 |      1135 |      1135 |      1147 |      1206 |     21066 |
|                    Δ                     |     -7566 |     -7581 |     -7581 |     -7589 |     -7606 |     -7758 |     -7928 |     18184 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |     18184 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2882 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     21066 |
|                    Δ                     |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |      -578 |     18184 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     18184 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67416 |     70079 |     71551 |     73791 |     77503 |     92159 |    147083 |     13136 |
|                  jbird                   |      7458 |      7667 |      7711 |      7919 |      8127 |     12423 |     40625 |     90139 |
|                    Δ                     |    -59958 |    -62412 |    -63840 |    -65872 |    -69376 |    -79736 |   -106458 |     77003 |
|              Improvement %               |        89 |        89 |        89 |        89 |        90 |        87 |        72 |     77003 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     69041 |     71679 |     73215 |     75455 |     79231 |     91903 |    148958 |     13136 |
|                  jbird                   |      9000 |      9255 |      9335 |      9543 |      9791 |     14959 |     36875 |     90139 |
|                    Δ                     |    -60041 |    -62424 |    -63880 |    -65912 |    -69440 |    -76944 |   -112083 |     77003 |
|              Improvement %               |        87 |        87 |        87 |        87 |        88 |        84 |        75 |     77003 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        14 |        14 |        14 |        13 |        11 |         7 |     13136 |
|                  jbird                   |       134 |       130 |       130 |       126 |       123 |        81 |        25 |     90139 |
|                    Δ                     |       119 |       116 |       116 |       112 |       110 |        70 |        18 |     77003 |
|              Improvement %               |       793 |       829 |       829 |       800 |       846 |       636 |       257 |     77003 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       243 |       455 |       661 |       787 |       869 |       879 |     13136 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     90139 |
|                    Δ                     |         0 |      -213 |      -425 |      -631 |      -757 |      -839 |      -849 |     77003 |
|              Improvement %               |         0 |        88 |        93 |        95 |        96 |        97 |        97 |     77003 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     13136 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90139 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     77003 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77003 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     13136 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90139 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     77003 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77003 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        87 |     13136 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90139 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -8 |     77003 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         9 |     77003 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     13136 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     90139 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     77003 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     77003 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1856 |      1873 |      1881 |      1889 |      1904 |      1925 |      1949 |     13136 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       239 |     90139 |
|                    Δ                     |     -1651 |     -1668 |     -1676 |     -1684 |     -1699 |     -1715 |     -1710 |     77003 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |     77003 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         6 |     13136 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90139 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        73 |     77003 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1217 |     77003 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1756 |      1799 |      1823 |      1855 |      1904 |      1980 |      2224 |       544 |
|                  jbird                   |       624 |       634 |       641 |       653 |       669 |       704 |       794 |      1538 |
|                    Δ                     |     -1132 |     -1165 |     -1182 |     -1202 |     -1235 |     -1276 |     -1430 |       994 |
|              Improvement %               |        64 |        65 |        65 |        65 |        65 |        64 |        64 |       994 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1758 |      1800 |      1825 |      1853 |      1898 |      1982 |      2215 |       544 |
|                  jbird                   |       625 |       636 |       643 |       655 |       670 |       706 |       797 |      1538 |
|                    Δ                     |     -1133 |     -1164 |     -1182 |     -1198 |     -1228 |     -1276 |     -1418 |       994 |
|              Improvement %               |        64 |        65 |        65 |        65 |        65 |        64 |        64 |       994 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       570 |       556 |       549 |       539 |       526 |       505 |       450 |       544 |
|                  jbird                   |      1603 |      1577 |      1560 |      1532 |      1495 |      1421 |      1259 |      1538 |
|                    Δ                     |      1033 |      1021 |      1011 |       993 |       969 |       916 |       809 |       994 |
|              Improvement %               |       181 |       184 |       184 |       184 |       184 |       181 |       180 |       994 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       139 |       252 |       364 |       434 |       474 |       480 |       544 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      1538 |
|                    Δ                     |         0 |      -107 |      -220 |      -332 |      -402 |      -442 |      -448 |       994 |
|              Improvement %               |         0 |        77 |        87 |        91 |        93 |        93 |        93 |       994 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       544 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1538 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       544 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1538 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       544 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1538 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       994 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       994 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       544 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1538 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       994 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       994 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       544 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1538 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       994 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        62 |        62 |       994 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       544 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1538 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       994 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       994 |

<p>
</details>

