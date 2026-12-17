
## Comparing results between 'foundation' and 'jbird'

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
|                foundation                |      2637 |      2793 |      2828 |      2890 |      2968 |      3285 |      3523 |       349 |
|                  jbird                   |      1030 |      1140 |      1150 |      1162 |      1174 |      1306 |      1489 |       861 |
|                    Δ                     |     -1607 |     -1653 |     -1678 |     -1728 |     -1794 |     -1979 |     -2034 |       512 |
|              Improvement %               |        61 |        59 |        59 |        60 |        60 |        60 |        58 |       512 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2643 |      2798 |      2832 |      2896 |      2976 |      3291 |      3528 |       349 |
|                  jbird                   |      1034 |      1145 |      1155 |      1166 |      1179 |      1311 |      1503 |       861 |
|                    Δ                     |     -1609 |     -1653 |     -1677 |     -1730 |     -1797 |     -1980 |     -2025 |       512 |
|              Improvement %               |        61 |        59 |        59 |        60 |        60 |        60 |        57 |       512 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       358 |       354 |       346 |       337 |       304 |       284 |       349 |
|                  jbird                   |       971 |       878 |       870 |       861 |       852 |       766 |       672 |       861 |
|                    Δ                     |       592 |       520 |       516 |       515 |       515 |       462 |       388 |       512 |
|              Improvement %               |       156 |       145 |       146 |       149 |       153 |       152 |       137 |       512 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       185 |       334 |       486 |       579 |       629 |       636 |       349 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       861 |
|                    Δ                     |         1 |      -151 |      -300 |      -452 |      -545 |      -595 |      -602 |       512 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        94 |        95 |        95 |       512 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       349 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       512 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       512 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       349 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       512 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       512 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       349 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       861 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       512 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       512 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       349 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       861 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       512 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       512 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        65 |        65 |        65 |        65 |        65 |        66 |        67 |       349 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        27 |       861 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       512 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |       512 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       349 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       861 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       512 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       512 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2692 |      2898 |      2933 |      2970 |      3006 |      3064 |      3205 |       340 |
|                  jbird                   |      1110 |      1239 |      1248 |      1256 |      1270 |      1331 |      1377 |       796 |
|                    Δ                     |     -1582 |     -1659 |     -1685 |     -1714 |     -1736 |     -1733 |     -1828 |       456 |
|              Improvement %               |        59 |        57 |        57 |        58 |        58 |        57 |        57 |       456 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2698 |      2902 |      2935 |      2974 |      3011 |      3072 |      3209 |       340 |
|                  jbird                   |      1114 |      1244 |      1252 |      1262 |      1275 |      1335 |      1381 |       796 |
|                    Δ                     |     -1584 |     -1658 |     -1683 |     -1712 |     -1736 |     -1737 |     -1828 |       456 |
|              Improvement %               |        59 |        57 |        57 |        58 |        58 |        57 |        57 |       456 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       371 |       345 |       341 |       337 |       333 |       327 |       312 |       340 |
|                  jbird                   |       901 |       807 |       802 |       796 |       788 |       751 |       726 |       796 |
|                    Δ                     |       530 |       462 |       461 |       459 |       455 |       424 |       414 |       456 |
|              Improvement %               |       143 |       134 |       135 |       136 |       137 |       130 |       133 |       456 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |       176 |       323 |       472 |       562 |       617 |       623 |       340 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       796 |
|                    Δ                     |         1 |      -142 |      -289 |      -438 |      -528 |      -583 |      -589 |       456 |
|              Improvement %               |        -3 |        81 |        89 |        93 |        94 |        94 |        95 |       456 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       340 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       796 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       456 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       456 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       340 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       796 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       456 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       456 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       340 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       796 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       456 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       456 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       340 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       796 |
|                    Δ                     |      1079 |      1079 |      1079 |      1079 |      1079 |      1079 |      1075 |       456 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       456 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        67 |        68 |       340 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       796 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       456 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        59 |       456 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       340 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       796 |
|                    Δ                     |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |     10523 |       456 |
|              Improvement %               |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |   -116922 |       456 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       650 |       710 |       721 |       734 |       747 |       777 |       835 |      1369 |
|                  jbird                   |       261 |       288 |       291 |       295 |       299 |       315 |       396 |      3345 |
|                    Δ                     |      -389 |      -422 |      -430 |      -439 |      -448 |      -462 |      -439 |      1976 |
|              Improvement %               |        60 |        59 |        60 |        60 |        60 |        59 |        53 |      1976 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       654 |       714 |       726 |       738 |       752 |       781 |       838 |      1369 |
|                  jbird                   |       264 |       292 |       295 |       299 |       304 |       319 |       386 |      3345 |
|                    Δ                     |      -390 |      -422 |      -431 |      -439 |      -448 |      -462 |      -452 |      1976 |
|              Improvement %               |        60 |        59 |        59 |        59 |        60 |        59 |        54 |      1976 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1537 |      1409 |      1386 |      1363 |      1339 |      1288 |      1198 |      1369 |
|                  jbird                   |      3834 |      3479 |      3437 |      3395 |      3345 |      3181 |      2523 |      3345 |
|                    Δ                     |      2297 |      2070 |      2051 |      2032 |      2006 |      1893 |      1325 |      1976 |
|              Improvement %               |       149 |       147 |       148 |       149 |       150 |       147 |       111 |      1976 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       182 |       328 |       482 |       570 |       624 |       632 |      1369 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3345 |
|                    Δ                     |         0 |      -150 |      -296 |      -450 |      -538 |      -592 |      -600 |      1976 |
|              Improvement %               |         0 |        82 |        90 |        93 |        94 |        95 |        95 |      1976 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1369 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      1976 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1976 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1369 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      1976 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1976 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1369 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3345 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      1976 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      1976 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1369 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3345 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      1976 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      1976 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16210 |     16245 |     16261 |     16278 |     16302 |     16622 |     16961 |      1369 |
|                  jbird                   |      6531 |      6537 |      6537 |      6537 |      6545 |      6590 |      6849 |      3345 |
|                    Δ                     |     -9679 |     -9708 |     -9724 |     -9741 |     -9757 |    -10032 |    -10112 |      1976 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      1976 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1369 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3345 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      1976 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      1976 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       677 |       734 |       747 |       758 |       770 |       808 |       865 |      1325 |
|                  jbird                   |       279 |       309 |       313 |       317 |       321 |       337 |       381 |      3119 |
|                    Δ                     |      -398 |      -425 |      -434 |      -441 |      -449 |      -471 |      -484 |      1794 |
|              Improvement %               |        59 |        58 |        58 |        58 |        58 |        58 |        56 |      1794 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       682 |       738 |       751 |       762 |       774 |       812 |       869 |      1325 |
|                  jbird                   |       282 |       313 |       317 |       321 |       326 |       342 |       376 |      3119 |
|                    Δ                     |      -400 |      -425 |      -434 |      -441 |      -448 |      -470 |      -493 |      1794 |
|              Improvement %               |        59 |        58 |        58 |        58 |        58 |        58 |        57 |      1794 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1477 |      1363 |      1339 |      1320 |      1300 |      1238 |      1156 |      1325 |
|                  jbird                   |      3590 |      3237 |      3199 |      3161 |      3115 |      2969 |      2626 |      3119 |
|                    Δ                     |      2113 |      1874 |      1860 |      1841 |      1815 |      1731 |      1470 |      1794 |
|              Improvement %               |       143 |       137 |       139 |       139 |       140 |       140 |       127 |      1794 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       177 |       318 |       463 |       552 |       606 |       612 |      1325 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3119 |
|                    Δ                     |         0 |      -145 |      -286 |      -431 |      -520 |      -574 |      -580 |      1794 |
|              Improvement %               |         0 |        82 |        90 |        93 |        94 |        95 |        95 |      1794 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1325 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3119 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      1794 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1794 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1325 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3119 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      1794 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1794 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1325 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3119 |
|                    Δ                     |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1107 |     -1108 |      1794 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        30 |      1794 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1325 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3119 |
|                    Δ                     |       263 |       263 |       263 |       263 |       263 |       263 |       259 |      1794 |
|              Improvement %               |       -69 |       -69 |       -69 |       -69 |       -69 |       -69 |       -68 |      1794 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16461 |     16499 |     16515 |     16531 |     16564 |     16957 |     17304 |      1325 |
|                  jbird                   |      6846 |      6849 |      6853 |      6853 |      6861 |      6902 |      7163 |      3119 |
|                    Δ                     |     -9615 |     -9650 |     -9662 |     -9678 |     -9703 |    -10055 |    -10141 |      1794 |
|              Improvement %               |        58 |        58 |        59 |        59 |        59 |        59 |        59 |      1794 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1325 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3119 |
|                    Δ                     |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      2639 |      1794 |
|              Improvement %               |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |    -37700 |      1794 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1317 |      1394 |      1421 |      1446 |      1466 |      1552 |      1618 |       699 |
|                  jbird                   |       521 |       578 |       585 |       595 |       616 |       665 |       743 |      1674 |
|                    Δ                     |      -796 |      -816 |      -836 |      -851 |      -850 |      -887 |      -875 |       975 |
|              Improvement %               |        60 |        59 |        59 |        59 |        58 |        57 |        54 |       975 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1322 |      1398 |      1426 |      1450 |      1474 |      1555 |      1662 |       699 |
|                  jbird                   |       524 |       582 |       589 |       599 |       621 |       668 |       747 |      1674 |
|                    Δ                     |      -798 |      -816 |      -837 |      -851 |      -853 |      -887 |      -915 |       975 |
|              Improvement %               |        60 |        58 |        59 |        59 |        58 |        57 |        55 |       975 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       759 |       718 |       704 |       692 |       682 |       645 |       618 |       699 |
|                  jbird                   |      1920 |      1731 |      1710 |      1682 |      1624 |      1504 |      1346 |      1674 |
|                    Δ                     |      1161 |      1013 |      1006 |       990 |       942 |       859 |       728 |       975 |
|              Improvement %               |       153 |       141 |       143 |       143 |       138 |       133 |       118 |       975 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       182 |       331 |       485 |       579 |       633 |       641 |       699 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1674 |
|                    Δ                     |         1 |      -150 |      -299 |      -453 |      -547 |      -601 |      -609 |       975 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        94 |        95 |        95 |       975 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       699 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1674 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |       975 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       975 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       699 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1674 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |       975 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       975 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       699 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1674 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |       975 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |       975 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       699 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1674 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |       975 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |       975 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        33 |        33 |       699 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      1674 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -19 |       975 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        61 |        58 |       975 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       699 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1674 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |       975 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |       975 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1342 |      1450 |      1473 |      1488 |      1500 |      1573 |      9410 |       671 |
|                  jbird                   |       568 |       627 |       632 |       638 |       646 |       671 |       749 |      1562 |
|                    Δ                     |      -774 |      -823 |      -841 |      -850 |      -854 |      -902 |     -8661 |       891 |
|              Improvement %               |        58 |        57 |        57 |        57 |        57 |        57 |        92 |       891 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1345 |      1455 |      1477 |      1493 |      1506 |      1575 |      1742 |       671 |
|                  jbird                   |       571 |       631 |       635 |       642 |       651 |       677 |       744 |      1562 |
|                    Δ                     |      -774 |      -824 |      -842 |      -851 |      -855 |      -898 |      -998 |       891 |
|              Improvement %               |        58 |        57 |        57 |        57 |        57 |        57 |        57 |       891 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       745 |       690 |       679 |       672 |       667 |       636 |       106 |       671 |
|                  jbird                   |      1762 |      1596 |      1584 |      1569 |      1549 |      1490 |      1335 |      1562 |
|                    Δ                     |      1017 |       906 |       905 |       897 |       882 |       854 |      1229 |       891 |
|              Improvement %               |       137 |       131 |       133 |       133 |       132 |       134 |      1159 |       891 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       176 |       320 |       465 |       555 |       608 |       615 |       671 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1562 |
|                    Δ                     |         1 |      -144 |      -288 |      -433 |      -523 |      -576 |      -583 |       891 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        94 |        95 |        95 |       891 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       671 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1562 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |       891 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       891 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       671 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1562 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |       891 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       891 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       671 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1562 |
|                    Δ                     |     -2163 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |     -2164 |       891 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |       891 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       671 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1562 |
|                    Δ                     |       535 |       535 |       535 |       535 |       535 |       535 |       531 |       891 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -71 |       891 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       671 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1562 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       891 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        59 |        59 |       891 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       671 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1562 |
|                    Δ                     |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |      5267 |       891 |
|              Improvement %               |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |    -65838 |       891 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13845 |     14410 |     14508 |     14705 |     14795 |     14919 |     14919 |        69 |
|                  jbird                   |      5364 |      5743 |      5788 |      5833 |      5874 |      6009 |      6027 |       173 |
|                    Δ                     |     -8481 |     -8667 |     -8720 |     -8872 |     -8921 |     -8910 |     -8892 |       104 |
|              Improvement %               |        61 |        60 |        60 |        60 |        60 |        60 |        60 |       104 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13858 |     14426 |     14516 |     14713 |     14803 |     14932 |     14932 |        69 |
|                  jbird                   |      5368 |      5751 |      5796 |      5837 |      5878 |      6021 |      6031 |       173 |
|                    Δ                     |     -8490 |     -8675 |     -8720 |     -8876 |     -8925 |     -8911 |     -8901 |       104 |
|              Improvement %               |        61 |        60 |        60 |        60 |        60 |        60 |        60 |       104 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        72 |        69 |        69 |        68 |        68 |        67 |        67 |        69 |
|                  jbird                   |       186 |       174 |       173 |       172 |       170 |       166 |       166 |       173 |
|                    Δ                     |       114 |       105 |       104 |       104 |       102 |        99 |        99 |       104 |
|              Improvement %               |       158 |       152 |       151 |       153 |       150 |       148 |       148 |       104 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        46 |       193 |       336 |       486 |       580 |       632 |       632 |        69 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       173 |
|                    Δ                     |        -2 |      -148 |      -291 |      -441 |      -535 |      -587 |      -587 |       104 |
|              Improvement %               |         4 |        77 |        87 |        91 |        92 |        93 |        93 |       104 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        69 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       104 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        69 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       104 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       104 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        69 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       173 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       104 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       104 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        69 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       173 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |       104 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       104 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       323 |       323 |       323 |       323 |       324 |       325 |       325 |        69 |
|                  jbird                   |       130 |       130 |       130 |       130 |       130 |       131 |       132 |       173 |
|                    Δ                     |      -193 |      -193 |      -193 |      -193 |      -194 |      -194 |      -193 |       104 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |       104 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        69 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       173 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |       104 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |       104 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14025 |     14639 |     14868 |     15073 |     15647 |     16026 |     16026 |        67 |
|                  jbird                   |      5888 |      6181 |      6218 |      6263 |      6312 |      6443 |      6489 |       161 |
|                    Δ                     |     -8137 |     -8458 |     -8650 |     -8810 |     -9335 |     -9583 |     -9537 |        94 |
|              Improvement %               |        58 |        58 |        58 |        58 |        60 |        60 |        60 |        94 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14046 |     14664 |     14877 |     15090 |     15655 |     16036 |     16036 |        67 |
|                  jbird                   |      5893 |      6185 |      6226 |      6271 |      6316 |      6451 |      6504 |       161 |
|                    Δ                     |     -8153 |     -8479 |     -8651 |     -8819 |     -9339 |     -9585 |     -9532 |        94 |
|              Improvement %               |        58 |        58 |        58 |        58 |        60 |        60 |        59 |        94 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        71 |        68 |        67 |        66 |        64 |        62 |        62 |        67 |
|                  jbird                   |       170 |       162 |       161 |       160 |       158 |       155 |       154 |       161 |
|                    Δ                     |        99 |        94 |        94 |        94 |        94 |        93 |        92 |        94 |
|              Improvement %               |       139 |       138 |       140 |       142 |       147 |       150 |       148 |        94 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        46 |       184 |       326 |       480 |       565 |       616 |       616 |        67 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       161 |
|                    Δ                     |        -2 |      -139 |      -281 |      -435 |      -520 |      -571 |      -571 |        94 |
|              Improvement %               |         4 |        76 |        86 |        91 |        92 |        93 |        93 |        94 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        67 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       161 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |        94 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        67 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       161 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |        94 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        94 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        67 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       161 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        94 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |        94 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        67 |
|                  jbird                   |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |     12528 |       161 |
|                    Δ                     |      5296 |      5295 |      5295 |      5295 |      5295 |      5295 |      5295 |        94 |
|              Improvement %               |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |       -73 |        94 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       328 |       328 |       328 |       329 |       330 |       330 |        67 |
|                  jbird                   |       136 |       136 |       136 |       136 |       136 |       137 |       137 |       161 |
|                    Δ                     |      -192 |      -192 |      -192 |      -192 |      -193 |      -193 |      -193 |        94 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        58 |        58 |        94 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        67 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       161 |
|                    Δ                     |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |     52571 |        94 |
|              Improvement %               |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |   -477918 |        94 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       184 |       191 |       196 |       200 |       216 |      9217 |      5015 |
|                  jbird                   |        66 |        74 |        75 |        76 |        78 |        88 |       131 |     12126 |
|                    Δ                     |      -101 |      -110 |      -116 |      -120 |      -122 |      -128 |     -9086 |      7111 |
|              Improvement %               |        60 |        60 |        61 |        61 |        61 |        59 |        99 |      7111 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       170 |       188 |       195 |       200 |       205 |       220 |       401 |      5015 |
|                  jbird                   |        70 |        78 |        79 |        80 |        82 |        93 |       136 |     12126 |
|                    Δ                     |      -100 |      -110 |      -116 |      -120 |      -123 |      -127 |      -265 |      7111 |
|              Improvement %               |        59 |        59 |        59 |        60 |        60 |        58 |        66 |      7111 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5988 |      5443 |      5247 |      5111 |      4991 |      4639 |       108 |      5015 |
|                  jbird                   |     15038 |     13471 |     13311 |     13143 |     12807 |     11327 |      7641 |     12126 |
|                    Δ                     |      9050 |      8028 |      8064 |      8032 |      7816 |      6688 |      7533 |      7111 |
|              Improvement %               |       151 |       147 |       154 |       157 |       157 |       144 |      6975 |      7111 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       170 |       317 |       463 |       552 |       602 |       610 |      5015 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     12126 |
|                    Δ                     |         1 |      -139 |      -286 |      -432 |      -521 |      -571 |      -579 |      7111 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        94 |        95 |        95 |      7111 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5015 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12126 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      7111 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7111 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5015 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12126 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      7111 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7111 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5015 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     12126 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      7111 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      7111 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5015 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     12126 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      7111 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      7111 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4086 |      4112 |      4123 |      4133 |      4141 |      4198 |      4350 |      5015 |
|                  jbird                   |      1653 |      1660 |      1661 |      1661 |      1661 |      1691 |      1779 |     12126 |
|                    Δ                     |     -2433 |     -2452 |     -2462 |     -2472 |     -2480 |     -2507 |     -2571 |      7111 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |      7111 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5015 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     12126 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      7111 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      7111 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       173 |       188 |       195 |       200 |       206 |       224 |       249 |      4942 |
|                  jbird                   |        72 |        81 |        82 |        82 |        84 |        94 |       115 |     11267 |
|                    Δ                     |      -101 |      -107 |      -113 |      -118 |      -122 |      -130 |      -134 |      6325 |
|              Improvement %               |        58 |        57 |        58 |        59 |        59 |        58 |        54 |      6325 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       177 |       192 |       199 |       204 |       210 |       228 |       253 |      4942 |
|                  jbird                   |        76 |        85 |        86 |        86 |        88 |        98 |       120 |     11267 |
|                    Δ                     |      -101 |      -107 |      -113 |      -118 |      -122 |      -130 |      -133 |      6325 |
|              Improvement %               |        57 |        56 |        57 |        58 |        58 |        57 |        53 |      6325 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5782 |      5315 |      5131 |      4995 |      4867 |      4463 |      4013 |      4942 |
|                  jbird                   |     13817 |     12343 |     12239 |     12159 |     11887 |     10639 |      8708 |     11267 |
|                    Δ                     |      8035 |      7028 |      7108 |      7164 |      7020 |      6176 |      4695 |      6325 |
|              Improvement %               |       139 |       132 |       139 |       143 |       144 |       138 |       117 |      6325 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       169 |       315 |       457 |       545 |       595 |       602 |      4942 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     11267 |
|                    Δ                     |         1 |      -138 |      -284 |      -426 |      -514 |      -564 |      -571 |      6325 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        94 |        95 |        95 |      6325 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      4942 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11267 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      6325 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6325 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      4942 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11267 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      6325 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6325 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      4942 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     11267 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -317 |      6325 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      6325 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      4942 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     11267 |
|                    Δ                     |        58 |        58 |        58 |        58 |        58 |        58 |        54 |      6325 |
|              Improvement %               |       -55 |       -55 |       -55 |       -55 |       -55 |       -55 |       -49 |      6325 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4149 |      4176 |      4186 |      4198 |      4207 |      4297 |      4421 |      4942 |
|                  jbird                   |      1737 |      1738 |      1739 |      1739 |      1741 |      1768 |      1843 |     11267 |
|                    Δ                     |     -2412 |     -2438 |     -2447 |     -2459 |     -2466 |     -2529 |     -2578 |      6325 |
|              Improvement %               |        58 |        58 |        58 |        59 |        59 |        59 |        58 |      6325 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      4942 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     11267 |
|                    Δ                     |       665 |       665 |       665 |       665 |       665 |       665 |       665 |      6325 |
|              Improvement %               |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |    -13300 |      6325 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       289 |       321 |       328 |       345 |       363 |       378 |       412 |      2935 |
|                  jbird                   |        77 |        86 |        89 |        96 |       100 |       109 |       135 |     10269 |
|                    Δ                     |      -212 |      -235 |      -239 |      -249 |      -263 |      -269 |      -277 |      7334 |
|              Improvement %               |        73 |        73 |        73 |        72 |        72 |        71 |        67 |      7334 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       292 |       325 |       332 |       348 |       367 |       383 |       416 |      2935 |
|                  jbird                   |        80 |        90 |        93 |       100 |       103 |       114 |       141 |     10269 |
|                    Δ                     |      -212 |      -235 |      -239 |      -248 |      -264 |      -269 |      -275 |      7334 |
|              Improvement %               |        73 |        72 |        72 |        71 |        72 |        70 |        66 |      7334 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3458 |      3121 |      3053 |      2903 |      2757 |      2645 |      2428 |      2935 |
|                  jbird                   |     13029 |     11655 |     11207 |     10423 |     10047 |      9207 |      7394 |     10269 |
|                    Δ                     |      9571 |      8534 |      8154 |      7520 |      7290 |      6562 |      4966 |      7334 |
|              Improvement %               |       277 |       273 |       267 |       259 |       264 |       248 |       205 |      7334 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        91 |       152 |       212 |       247 |       270 |       272 |      2935 |
|                  jbird                   |        30 |        32 |        32 |        32 |        32 |        32 |        32 |     10269 |
|                    Δ                     |        -1 |       -59 |      -120 |      -180 |      -215 |      -238 |      -240 |      7334 |
|              Improvement %               |         3 |        65 |        79 |        85 |        87 |        88 |        88 |      7334 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      2935 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10269 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |      7334 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7334 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      2935 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10269 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |      7334 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7334 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      2935 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10269 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |        -1 |      7334 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         7 |      7334 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      2935 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     10269 |
|                    Δ                     |       677 |       677 |       677 |       677 |       677 |       677 |       673 |      7334 |
|              Improvement %               |      -193 |      -193 |      -193 |      -193 |      -193 |      -193 |      -190 |      7334 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8614 |      8643 |      8651 |      8651 |      8659 |      8684 |      8993 |      2935 |
|                  jbird                   |      1945 |      1946 |      1946 |      1946 |      1946 |      1955 |      2207 |     10269 |
|                    Δ                     |     -6669 |     -6697 |     -6705 |     -6705 |     -6713 |     -6729 |     -6786 |      7334 |
|              Improvement %               |        77 |        77 |        78 |        78 |        78 |        77 |        75 |      7334 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2935 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10269 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      7334 |
|              Improvement %               |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      7334 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12245 |     12599 |     12780 |     12993 |     13214 |     13329 |     13329 |        78 |
|                  jbird                   |      4118 |      4329 |      4370 |      4411 |      4465 |      4534 |      4543 |       229 |
|                    Δ                     |     -8127 |     -8270 |     -8410 |     -8582 |     -8749 |     -8795 |     -8786 |       151 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       151 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12240 |     12607 |     12788 |     13001 |     13230 |     13343 |     13343 |        78 |
|                  jbird                   |      4112 |      4338 |      4379 |      4420 |      4469 |      4538 |      4554 |       229 |
|                    Δ                     |     -8128 |     -8269 |     -8409 |     -8581 |     -8761 |     -8805 |     -8789 |       151 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       151 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        82 |        79 |        78 |        77 |        76 |        75 |        75 |        78 |
|                  jbird                   |       243 |       231 |       229 |       227 |       224 |       221 |       220 |       229 |
|                    Δ                     |       161 |       152 |       151 |       150 |       148 |       146 |       145 |       151 |
|              Improvement %               |       196 |       192 |       194 |       195 |       195 |       195 |       193 |       151 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        48 |       203 |       372 |       542 |       641 |       699 |       699 |        78 |
|                  jbird                   |        37 |        38 |        38 |        38 |        38 |        38 |        38 |       229 |
|                    Δ                     |       -11 |      -165 |      -334 |      -504 |      -603 |      -661 |      -661 |       151 |
|              Improvement %               |        23 |        81 |        90 |        93 |        94 |        95 |        95 |       151 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        78 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        78 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        78 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       229 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       151 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       151 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        78 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       229 |
|                    Δ                     |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |      -295 |       151 |
|              Improvement %               |         4 |         4 |         4 |         4 |         4 |         4 |         4 |       151 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       312 |       312 |       312 |       312 |       312 |       313 |       313 |        78 |
|                  jbird                   |       119 |       119 |       119 |       119 |       119 |       119 |       120 |       229 |
|                    Δ                     |      -193 |      -193 |      -193 |      -193 |      -193 |      -194 |      -193 |       151 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        62 |        62 |       151 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        78 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       229 |
|                    Δ                     |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |     55815 |       151 |
|              Improvement %               |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |    -21142 |       151 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        77 |        78 |        80 |        85 |        98 |       123 |     11602 |
|                  jbird                   |        23 |        26 |        26 |        27 |        27 |        33 |        97 |     29946 |
|                    Δ                     |       -52 |       -51 |       -52 |       -53 |       -58 |       -65 |       -26 |     18344 |
|              Improvement %               |        69 |        66 |        67 |        66 |        68 |        66 |        21 |     18344 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        79 |        81 |        82 |        83 |        89 |       103 |       120 |     11602 |
|                  jbird                   |        26 |        30 |        30 |        30 |        31 |        38 |        93 |     29946 |
|                    Δ                     |       -53 |       -51 |       -52 |       -53 |       -58 |       -65 |       -27 |     18344 |
|              Improvement %               |        67 |        63 |        63 |        64 |        65 |        63 |        22 |     18344 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        12 |        10 |         8 |     11602 |
|                  jbird                   |        43 |        38 |        38 |        38 |        37 |        31 |        10 |     29946 |
|                    Δ                     |        30 |        25 |        25 |        25 |        25 |        21 |         2 |     18344 |
|              Improvement %               |       231 |       192 |       192 |       192 |       208 |       210 |        25 |     18344 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |        52 |        73 |        94 |       107 |       115 |       116 |     11602 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     29946 |
|                    Δ                     |         0 |       -21 |       -42 |       -63 |       -76 |       -84 |       -85 |     18344 |
|              Improvement %               |         0 |        40 |        58 |        67 |        71 |        73 |        73 |     18344 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     11602 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29946 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     18344 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18344 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     11602 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29946 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     18344 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18344 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       155 |     11602 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     29946 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        15 |     18344 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     18344 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        17 |     11602 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     29946 |
|                    Δ                     |        50 |        50 |        50 |        50 |        50 |        50 |        46 |     18344 |
|              Improvement %               |      -385 |      -385 |      -385 |      -385 |      -385 |      -385 |      -271 |     18344 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1129 |      1142 |      1142 |      1149 |      1150 |      1169 |      1253 |     11602 |
|                  jbird                   |       552 |       566 |       566 |       566 |       566 |       577 |       610 |     29946 |
|                    Δ                     |      -577 |      -576 |      -576 |      -583 |      -584 |      -592 |      -643 |     18344 |
|              Improvement %               |        51 |        50 |        50 |        51 |        51 |        51 |        51 |     18344 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     11602 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     29946 |
|                    Δ                     |       168 |       168 |       168 |       168 |       168 |       168 |       168 |     18344 |
|              Improvement %               |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     -8400 |     18344 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       248 |       273 |       280 |       291 |       302 |       323 |       366 |      3446 |
|                  jbird                   |        61 |        67 |        71 |        72 |        74 |        83 |       109 |     13033 |
|                    Δ                     |      -187 |      -206 |      -209 |      -219 |      -228 |      -240 |      -257 |      9587 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        74 |        70 |      9587 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       252 |       277 |       284 |       294 |       306 |       326 |       370 |      3446 |
|                  jbird                   |        65 |        70 |        74 |        76 |        78 |        87 |       141 |     13033 |
|                    Δ                     |      -187 |      -207 |      -210 |      -218 |      -228 |      -239 |      -229 |      9587 |
|              Improvement %               |        74 |        75 |        74 |        74 |        75 |        73 |        62 |      9587 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4030 |      3663 |      3569 |      3445 |      3313 |      3101 |      2733 |      3446 |
|                  jbird                   |     16338 |     15007 |     14191 |     13855 |     13535 |     12111 |      9210 |     13033 |
|                    Δ                     |     12308 |     11344 |     10622 |     10410 |     10222 |      9010 |      6477 |      9587 |
|              Improvement %               |       305 |       310 |       298 |       302 |       309 |       291 |       237 |      9587 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       104 |       182 |       255 |       303 |       330 |       333 |      3446 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13033 |
|                    Δ                     |         0 |       -73 |      -151 |      -224 |      -272 |      -299 |      -302 |      9587 |
|              Improvement %               |         0 |        70 |        83 |        88 |        90 |        91 |        91 |      9587 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      3446 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13033 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |      9587 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9587 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      3446 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13033 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |      9587 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9587 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      3446 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     13033 |
|                    Δ                     |      -800 |      -800 |      -800 |      -800 |      -800 |      -800 |      -801 |      9587 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      9587 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      3446 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     13033 |
|                    Δ                     |       321 |       321 |       321 |       321 |       321 |       321 |       317 |      9587 |
|              Improvement %               |      -153 |      -153 |      -153 |      -153 |      -153 |      -153 |      -148 |      9587 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7083 |      7098 |      7098 |      7102 |      7111 |      7139 |      7383 |      3446 |
|                  jbird                   |      1556 |      1556 |      1556 |      1556 |      1556 |      1564 |      1739 |     13033 |
|                    Δ                     |     -5527 |     -5542 |     -5542 |     -5546 |     -5555 |     -5575 |     -5644 |      9587 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        78 |        76 |      9587 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      3446 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     13033 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |      9587 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      9587 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       412 |       417 |       421 |       427 |       453 |       492 |      2353 |
|                  jbird                   |        38 |        41 |        43 |        44 |        46 |        53 |       115 |     20101 |
|                    Δ                     |      -341 |      -371 |      -374 |      -377 |      -381 |      -400 |      -377 |     17748 |
|              Improvement %               |        90 |        90 |        90 |        90 |        89 |        88 |        77 |     17748 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       382 |       416 |       421 |       425 |       432 |       456 |       490 |      2353 |
|                  jbird                   |        41 |        44 |        47 |        48 |        50 |        58 |       119 |     20101 |
|                    Δ                     |      -341 |      -372 |      -374 |      -377 |      -382 |      -398 |      -371 |     17748 |
|              Improvement %               |        89 |        89 |        89 |        89 |        88 |        87 |        76 |     17748 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2641 |      2427 |      2401 |      2375 |      2343 |      2207 |      2034 |      2353 |
|                  jbird                   |     26432 |     24591 |     23199 |     22607 |     21903 |     18767 |      8664 |     20101 |
|                    Δ                     |     23791 |     22164 |     20798 |     20232 |     19560 |     16560 |      6630 |     17748 |
|              Improvement %               |       901 |       913 |       866 |       852 |       835 |       750 |       326 |     17748 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       104 |       179 |       255 |       299 |       325 |       328 |      2353 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     20101 |
|                    Δ                     |        -1 |       -73 |      -148 |      -224 |      -268 |      -294 |      -297 |     17748 |
|              Improvement %               |         3 |        70 |        83 |        88 |        90 |        90 |        91 |     17748 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2353 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20101 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     17748 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17748 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2353 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20101 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     17748 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17748 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2967 |      2967 |      2967 |      2967 |      2967 |      2967 |      2968 |      2353 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     20101 |
|                    Δ                     |     -2956 |     -2956 |     -2956 |     -2956 |     -2956 |     -2956 |     -2957 |     17748 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     17748 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       202 |       202 |       202 |       202 |       202 |       202 |       206 |      2353 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     20101 |
|                    Δ                     |        62 |        62 |        62 |        62 |        62 |        62 |        58 |     17748 |
|              Improvement %               |       -31 |       -31 |       -31 |       -31 |       -31 |       -31 |       -28 |     17748 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9057 |      9069 |      9077 |      9085 |      9101 |      9298 |      9491 |      2353 |
|                  jbird                   |       932 |       945 |       945 |       945 |       945 |       950 |      1015 |     20101 |
|                    Δ                     |     -8125 |     -8124 |     -8132 |     -8140 |     -8156 |     -8348 |     -8476 |     17748 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     17748 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       879 |       879 |       879 |       879 |       879 |       879 |       879 |      2353 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     20101 |
|                    Δ                     |      -868 |      -868 |      -868 |      -868 |      -868 |      -868 |      -868 |     17748 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     17748 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     70500 |     77695 |     81279 |     83583 |     86015 |     94783 |    242500 |     11364 |
|                  jbird                   |      8708 |      9879 |      9959 |     10047 |     10215 |     12503 |     33875 |     59780 |
|                    Δ                     |    -61792 |    -67816 |    -71320 |    -73536 |    -75800 |    -82280 |   -208625 |     48416 |
|              Improvement %               |        88 |        87 |        88 |        88 |        88 |        87 |        86 |     48416 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        81 |        85 |        87 |        90 |       100 |       206 |     11364 |
|                  jbird                   |        12 |        14 |        14 |        14 |        14 |        17 |        36 |     59780 |
|                    Δ                     |       -62 |       -67 |       -71 |       -73 |       -76 |       -83 |      -170 |     48416 |
|              Improvement %               |        84 |        83 |        84 |        84 |        84 |        83 |        83 |     48416 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        13 |        12 |        12 |        12 |        11 |         4 |     11364 |
|                  jbird                   |       115 |       101 |       100 |       100 |        98 |        80 |        30 |     59780 |
|                    Δ                     |       101 |        88 |        88 |        88 |        86 |        69 |        26 |     48416 |
|              Improvement %               |       721 |       677 |       733 |       733 |       717 |       627 |       650 |     48416 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        30 |       207 |       390 |       582 |       690 |       751 |       760 |     11364 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     59780 |
|                    Δ                     |         0 |      -176 |      -359 |      -551 |      -659 |      -720 |      -729 |     48416 |
|              Improvement %               |         0 |        85 |        92 |        95 |        96 |        96 |        96 |     48416 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     11364 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59780 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     48416 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     48416 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     11364 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59780 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     48416 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     48416 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        85 |     11364 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     59780 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -6 |     48416 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         7 |     48416 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     11364 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     59780 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     48416 |
|              Improvement %               |         0 |         1 |         1 |         1 |         1 |         1 |         7 |     48416 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1858 |      1874 |      1882 |      1889 |      1897 |      1916 |      1954 |     11364 |
|                  jbird                   |       195 |       208 |       208 |       208 |       208 |       212 |       246 |     59780 |
|                    Δ                     |     -1663 |     -1666 |     -1674 |     -1681 |     -1689 |     -1704 |     -1708 |     48416 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        87 |     48416 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     11364 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     59780 |
|                    Δ                     |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     48416 |
|              Improvement %               |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     -1875 |     48416 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1910 |      2048 |      2064 |      2081 |      2096 |      2161 |      2173 |       483 |
|                  jbird                   |       720 |       788 |       795 |       802 |       812 |       841 |       889 |      1245 |
|                    Δ                     |     -1190 |     -1260 |     -1269 |     -1279 |     -1284 |     -1320 |     -1284 |       762 |
|              Improvement %               |        62 |        62 |        61 |        61 |        61 |        61 |        59 |       762 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1914 |      2054 |      2068 |      2086 |      2103 |      2163 |      2177 |       483 |
|                  jbird                   |       724 |       792 |       799 |       806 |       817 |       842 |       893 |      1245 |
|                    Δ                     |     -1190 |     -1262 |     -1269 |     -1280 |     -1286 |     -1321 |     -1284 |       762 |
|              Improvement %               |        62 |        61 |        61 |        61 |        61 |        61 |        59 |       762 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       523 |       488 |       485 |       481 |       477 |       463 |       460 |       483 |
|                  jbird                   |      1388 |      1269 |      1259 |      1248 |      1233 |      1190 |      1125 |      1245 |
|                    Δ                     |       865 |       781 |       774 |       767 |       756 |       727 |       665 |       762 |
|              Improvement %               |       165 |       160 |       160 |       159 |       158 |       157 |       145 |       762 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |       127 |       232 |       330 |       389 |       429 |       429 |       483 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      1245 |
|                    Δ                     |         1 |       -94 |      -199 |      -297 |      -356 |      -396 |      -396 |       762 |
|              Improvement %               |        -3 |        74 |        86 |        90 |        92 |        92 |        92 |       762 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       483 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |       762 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       762 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       483 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |       762 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       762 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       483 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1245 |
|                    Δ                     |     -2589 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |     -2590 |       762 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       762 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       483 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1245 |
|                    Δ                     |       437 |       437 |       437 |       437 |       437 |       437 |       433 |       762 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -49 |       762 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       483 |
|                  jbird                   |        16 |        16 |        17 |        17 |        17 |        17 |        17 |      1245 |
|                    Δ                     |       -28 |       -28 |       -27 |       -27 |       -27 |       -28 |       -28 |       762 |
|              Improvement %               |        64 |        64 |        61 |        61 |        61 |        62 |        62 |       762 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       483 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1245 |
|                    Δ                     |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |      3544 |       762 |
|              Improvement %               |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |      -705 |       762 |

<p>
</details>

