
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
|                foundation                |      2592 |      2630 |      2644 |      2656 |      2675 |      3037 |      3254 |       376 |
|                  jbird                   |       836 |       856 |       874 |       899 |       909 |      1078 |      6767 |      1114 |
|                    Δ                     |     -1756 |     -1774 |     -1770 |     -1757 |     -1766 |     -1959 |      3513 |       738 |
|              Improvement %               |        68 |        67 |        67 |        66 |        66 |        65 |      -108 |       738 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2593 |      2632 |      2642 |      2656 |      2675 |      3045 |      3260 |       376 |
|                  jbird                   |       838 |       858 |       876 |       901 |       911 |      1079 |      1286 |      1114 |
|                    Δ                     |     -1755 |     -1774 |     -1766 |     -1755 |     -1764 |     -1966 |     -1974 |       738 |
|              Improvement %               |        68 |        67 |        67 |        66 |        66 |        65 |        61 |       738 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       386 |       380 |       378 |       377 |       374 |       329 |       307 |       376 |
|                  jbird                   |      1196 |      1169 |      1144 |      1112 |      1100 |       928 |       148 |      1114 |
|                    Δ                     |       810 |       789 |       766 |       735 |       726 |       599 |      -159 |       738 |
|              Improvement %               |       210 |       208 |       203 |       195 |       194 |       182 |       -52 |       738 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |       198 |       357 |       522 |       620 |       679 |       689 |       376 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |      1114 |
|                    Δ                     |         1 |      -161 |      -320 |      -485 |      -583 |      -642 |      -652 |       738 |
|              Improvement %               |        -3 |        81 |        90 |        93 |        94 |        95 |        95 |       738 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       376 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1114 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       738 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       738 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       376 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1114 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       738 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       738 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       376 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1114 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       738 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       738 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       376 |
|                  jbird                   |      4430 |      4430 |      4430 |      4430 |      4430 |      4430 |      4430 |      1114 |
|                    Δ                     |      2959 |      2959 |      2959 |      2959 |      2959 |      2959 |      2955 |       738 |
|              Improvement %               |      -201 |      -201 |      -201 |      -201 |      -201 |      -201 |      -200 |       738 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       376 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1114 |
|                    Δ                     |       -43 |       -43 |       -43 |       -43 |       -43 |       -43 |       -43 |       738 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |       738 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       376 |
|                  jbird                   |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |      1114 |
|                    Δ                     |     10527 |     10527 |     10527 |     10527 |     10527 |     10527 |     10527 |       738 |
|              Improvement %               |   -116967 |   -116967 |   -116967 |   -116967 |   -116967 |   -116967 |   -116967 |       738 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2643 |      2697 |      2714 |      2736 |      2750 |      2824 |      3160 |       367 |
|                  jbird                   |       973 |       988 |      1012 |      1054 |      1115 |      1148 |      1167 |       960 |
|                    Δ                     |     -1670 |     -1709 |     -1702 |     -1682 |     -1635 |     -1676 |     -1993 |       593 |
|              Improvement %               |        63 |        63 |        63 |        61 |        59 |        59 |        63 |       593 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2645 |      2699 |      2716 |      2736 |      2748 |      2830 |      3161 |       367 |
|                  jbird                   |       974 |       990 |      1009 |      1056 |      1115 |      1150 |      1172 |       960 |
|                    Δ                     |     -1671 |     -1709 |     -1707 |     -1680 |     -1633 |     -1680 |     -1989 |       593 |
|              Improvement %               |        63 |        63 |        63 |        61 |        59 |        59 |        63 |       593 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       378 |       371 |       369 |       366 |       364 |       354 |       316 |       367 |
|                  jbird                   |      1028 |      1012 |       988 |       949 |       897 |       871 |       857 |       960 |
|                    Δ                     |       650 |       641 |       619 |       583 |       533 |       517 |       541 |       593 |
|              Improvement %               |       172 |       173 |       168 |       159 |       146 |       146 |       171 |       593 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |       192 |       351 |       509 |       602 |       667 |       667 |       367 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |       960 |
|                    Δ                     |         1 |      -155 |      -314 |      -472 |      -565 |      -630 |      -630 |       593 |
|              Improvement %               |        -3 |        81 |        89 |        93 |        94 |        94 |        94 |       593 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1398064 |   1398783 |   1398783 |   1398783 |   1398783 |   1398783 |   1402160 |       367 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       960 |
|                    Δ                     |  -1398064 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1398783 |  -1402160 |       593 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       593 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14799 |       367 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       960 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |       593 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       593 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       367 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       960 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       593 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       593 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1471 |      1471 |      1471 |      1471 |      1471 |      1471 |      1475 |       367 |
|                  jbird                   |      4627 |      4627 |      4627 |      4627 |      4627 |      4627 |      4627 |       960 |
|                    Δ                     |      3156 |      3156 |      3156 |      3156 |      3156 |      3156 |      3152 |       593 |
|              Improvement %               |      -215 |      -215 |      -215 |      -215 |      -215 |      -215 |      -214 |       593 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        67 |        67 |        67 |        67 |        67 |        67 |       367 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       960 |
|                    Δ                     |       -43 |       -43 |       -43 |       -43 |       -43 |       -43 |       -43 |       593 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |       593 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         9 |         9 |         9 |         9 |         9 |         9 |         9 |       367 |
|                  jbird                   |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |       960 |
|                    Δ                     |     10527 |     10527 |     10527 |     10527 |     10527 |     10527 |     10527 |       593 |
|              Improvement %               |   -116967 |   -116967 |   -116967 |   -116967 |   -116967 |   -116967 |   -116967 |       593 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       642 |       661 |       669 |       682 |       695 |       724 |      1112 |      1476 |
|                  jbird                   |       213 |       227 |       231 |       242 |       260 |       272 |      6070 |      4152 |
|                    Δ                     |      -429 |      -434 |      -438 |      -440 |      -435 |      -452 |      4958 |      2676 |
|              Improvement %               |        67 |        66 |        65 |        65 |        63 |        62 |      -446 |      2676 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       643 |       663 |       671 |       684 |       696 |       726 |      1033 |      1476 |
|                  jbird                   |       215 |       228 |       232 |       244 |       262 |       272 |       297 |      4152 |
|                    Δ                     |      -428 |      -435 |      -439 |      -440 |      -434 |      -454 |      -736 |      2676 |
|              Improvement %               |        67 |        66 |        65 |        64 |        62 |        63 |        71 |      2676 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1558 |      1513 |      1495 |      1465 |      1438 |      1381 |       899 |      1476 |
|                  jbird                   |      4688 |      4415 |      4339 |      4127 |      3841 |      3685 |       165 |      4152 |
|                    Δ                     |      3130 |      2902 |      2844 |      2662 |      2403 |      2304 |      -734 |      2676 |
|              Improvement %               |       201 |       192 |       190 |       182 |       167 |       167 |       -82 |      2676 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       194 |       351 |       520 |       619 |       677 |       677 |      1476 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      4152 |
|                    Δ                     |         1 |      -160 |      -317 |      -486 |      -585 |      -643 |      -643 |      2676 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        95 |        95 |        95 |      2676 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1476 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4152 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2676 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2676 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1476 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4152 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2676 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2676 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1476 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      4152 |
|                    Δ                     |     -1103 |     -1103 |     -1103 |     -1103 |     -1103 |     -1103 |     -1104 |      2676 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      2676 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1476 |
|                  jbird                   |      1130 |      1130 |      1130 |      1130 |      1130 |      1130 |      1130 |      4152 |
|                    Δ                     |       751 |       751 |       751 |       751 |       751 |       751 |       747 |      2676 |
|              Improvement %               |      -198 |      -198 |      -198 |      -198 |      -198 |      -198 |      -195 |      2676 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16461 |     16499 |     16515 |     16540 |     16654 |     16712 |     16786 |      1476 |
|                  jbird                   |      5797 |      5800 |      5800 |      5800 |      5800 |      5816 |      5876 |      4152 |
|                    Δ                     |    -10664 |    -10699 |    -10715 |    -10740 |    -10854 |    -10896 |    -10910 |      2676 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |      2676 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1476 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      4152 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2676 |
|              Improvement %               |    -37757 |    -37757 |    -37757 |    -37757 |    -37757 |    -37757 |    -37757 |      2676 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       652 |       675 |       686 |       697 |       712 |       748 |      1158 |      1443 |
|                  jbird                   |       244 |       258 |       259 |       265 |       280 |       289 |       320 |      3742 |
|                    Δ                     |      -408 |      -417 |      -427 |      -432 |      -432 |      -459 |      -838 |      2299 |
|              Improvement %               |        63 |        62 |        62 |        62 |        61 |        61 |        72 |      2299 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       654 |       677 |       688 |       699 |       713 |       745 |      1020 |      1443 |
|                  jbird                   |       246 |       260 |       261 |       268 |       281 |       290 |       311 |      3742 |
|                    Δ                     |      -408 |      -417 |      -427 |      -431 |      -432 |      -455 |      -709 |      2299 |
|              Improvement %               |        62 |        62 |        62 |        62 |        61 |        61 |        70 |      2299 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1533 |      1482 |      1459 |      1435 |      1405 |      1338 |       863 |      1443 |
|                  jbird                   |      4092 |      3877 |      3855 |      3769 |      3575 |      3461 |      3123 |      3742 |
|                    Δ                     |      2559 |      2395 |      2396 |      2334 |      2170 |      2123 |      2260 |      2299 |
|              Improvement %               |       167 |       162 |       164 |       163 |       154 |       159 |       262 |      2299 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       186 |       347 |       510 |       602 |       661 |       661 |      1443 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      3742 |
|                    Δ                     |         1 |      -152 |      -313 |      -476 |      -568 |      -627 |      -627 |      2299 |
|              Improvement %               |        -3 |        82 |        90 |        93 |        94 |        95 |        95 |      2299 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |      1443 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3742 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2299 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2299 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3747 |      1443 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3742 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |      2299 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2299 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3753 |      3753 |      3753 |      3753 |      3753 |      3753 |      3754 |      1443 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      3742 |
|                    Δ                     |     -1103 |     -1103 |     -1103 |     -1103 |     -1103 |     -1103 |     -1104 |      2299 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      2299 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       379 |       379 |       379 |       379 |       379 |       379 |       383 |      1443 |
|                  jbird                   |      1179 |      1179 |      1179 |      1179 |      1179 |      1179 |      1179 |      3742 |
|                    Δ                     |       800 |       800 |       800 |       800 |       800 |       800 |       796 |      2299 |
|              Improvement %               |      -211 |      -211 |      -211 |      -211 |      -211 |      -211 |      -208 |      2299 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     16707 |     16761 |     16769 |     16794 |     16908 |     16957 |     17036 |      1443 |
|                  jbird                   |      6047 |      6054 |      6054 |      6054 |      6054 |      6070 |      6145 |      3742 |
|                    Δ                     |    -10660 |    -10707 |    -10715 |    -10740 |    -10854 |    -10887 |    -10891 |      2299 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |      2299 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1443 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      3742 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2299 |
|              Improvement %               |    -37757 |    -37757 |    -37757 |    -37757 |    -37757 |    -37757 |    -37757 |      2299 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1284 |      1316 |      1331 |      1352 |      1393 |      1457 |      1495 |       744 |
|                  jbird                   |       430 |       440 |       446 |       457 |       462 |       482 |       491 |      2209 |
|                    Δ                     |      -854 |      -876 |      -885 |      -895 |      -931 |      -975 |     -1004 |      1465 |
|              Improvement %               |        67 |        67 |        66 |        66 |        67 |        67 |        67 |      1465 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1286 |      1318 |      1332 |      1351 |      1395 |      1458 |      1497 |       744 |
|                  jbird                   |       431 |       442 |       447 |       458 |       463 |       478 |       495 |      2209 |
|                    Δ                     |      -855 |      -876 |      -885 |      -893 |      -932 |      -980 |     -1002 |      1465 |
|              Improvement %               |        66 |        66 |        66 |        66 |        67 |        67 |        67 |      1465 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       779 |       760 |       752 |       740 |       718 |       687 |       669 |       744 |
|                  jbird                   |      2328 |      2273 |      2245 |      2191 |      2165 |      2077 |      2035 |      2209 |
|                    Δ                     |      1549 |      1513 |      1493 |      1451 |      1447 |      1390 |      1366 |      1465 |
|              Improvement %               |       199 |       199 |       199 |       196 |       202 |       202 |       204 |      1465 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       188 |       355 |       516 |       618 |       674 |       683 |       744 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      2209 |
|                    Δ                     |         0 |      -153 |      -320 |      -481 |      -583 |      -639 |      -648 |      1465 |
|              Improvement %               |         0 |        81 |        90 |        93 |        94 |        95 |        95 |      1465 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       744 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1465 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1465 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       744 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1465 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1465 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       744 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      2209 |
|                    Δ                     |     -2159 |     -2160 |     -2160 |     -2160 |     -2160 |     -2160 |     -2160 |      1465 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1465 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       744 |
|                  jbird                   |      2224 |      2224 |      2224 |      2224 |      2224 |      2224 |      2224 |      2209 |
|                    Δ                     |      1481 |      1481 |      1481 |      1481 |      1481 |      1481 |      1477 |      1465 |
|              Improvement %               |      -199 |      -199 |      -199 |      -199 |      -199 |      -199 |      -198 |      1465 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       744 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      2209 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |      1465 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |      1465 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       744 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      2209 |
|                    Δ                     |      5271 |      5271 |      5271 |      5271 |      5271 |      5271 |      5271 |      1465 |
|              Improvement %               |    -65888 |    -65888 |    -65888 |    -65888 |    -65888 |    -65888 |    -65888 |      1465 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1324 |      1348 |      1358 |      1370 |      1386 |      1418 |      1468 |       733 |
|                  jbird                   |       491 |       499 |       505 |       526 |       533 |       551 |       579 |      1940 |
|                    Δ                     |      -833 |      -849 |      -853 |      -844 |      -853 |      -867 |      -889 |      1207 |
|              Improvement %               |        63 |        63 |        63 |        62 |        62 |        61 |        61 |      1207 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1325 |      1350 |      1360 |      1371 |      1385 |      1416 |      1467 |       733 |
|                  jbird                   |       492 |       500 |       507 |       527 |       535 |       547 |       573 |      1940 |
|                    Δ                     |      -833 |      -850 |      -853 |      -844 |      -850 |      -869 |      -894 |      1207 |
|              Improvement %               |        63 |        63 |        63 |        62 |        61 |        61 |        61 |      1207 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       756 |       742 |       737 |       730 |       722 |       705 |       681 |       733 |
|                  jbird                   |      2038 |      2006 |      1980 |      1903 |      1877 |      1816 |      1727 |      1940 |
|                    Δ                     |      1282 |      1264 |      1243 |      1173 |      1155 |      1111 |      1046 |      1207 |
|              Improvement %               |       170 |       170 |       169 |       161 |       160 |       158 |       154 |      1207 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       187 |       351 |       511 |       610 |       666 |       675 |       733 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1940 |
|                    Δ                     |         0 |      -152 |      -316 |      -476 |      -575 |      -631 |      -640 |      1207 |
|              Improvement %               |         0 |        81 |        90 |        93 |        94 |        95 |        95 |      1207 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    702512 |    702975 |    702975 |    702975 |    702975 |    702975 |    706608 |       733 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1940 |
|                    Δ                     |   -702512 |   -702975 |   -702975 |   -702975 |   -702975 |   -702975 |   -706608 |      1207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1207 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7431 |       733 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1940 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |      1207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1207 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7438 |      7439 |      7439 |      7439 |      7439 |      7439 |      7439 |       733 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      1940 |
|                    Δ                     |     -2159 |     -2160 |     -2160 |     -2160 |     -2160 |     -2160 |     -2160 |      1207 |
|              Improvement %               |        29 |        29 |        29 |        29 |        29 |        29 |        29 |      1207 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       743 |       743 |       743 |       743 |       743 |       743 |       747 |       733 |
|                  jbird                   |      2323 |      2323 |      2323 |      2323 |      2323 |      2323 |      2323 |      1940 |
|                    Δ                     |      1580 |      1580 |      1580 |      1580 |      1580 |      1580 |      1576 |      1207 |
|              Improvement %               |      -213 |      -213 |      -213 |      -213 |      -213 |      -213 |      -211 |      1207 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        33 |        33 |        33 |        34 |        34 |        34 |       733 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      1940 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -22 |       -22 |       -22 |      1207 |
|              Improvement %               |        64 |        64 |        64 |        64 |        65 |        65 |        65 |      1207 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       733 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      1940 |
|                    Δ                     |      5271 |      5271 |      5271 |      5271 |      5271 |      5271 |      5271 |      1207 |
|              Improvement %               |    -65888 |    -65888 |    -65888 |    -65888 |    -65888 |    -65888 |    -65888 |      1207 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12983 |     13124 |     13173 |     13222 |     13304 |     13437 |     13437 |        76 |
|                  jbird                   |      4292 |      4375 |      4542 |      4727 |      4780 |      4911 |      5070 |       219 |
|                    Δ                     |     -8691 |     -8749 |     -8631 |     -8495 |     -8524 |     -8526 |     -8367 |       143 |
|              Improvement %               |        67 |        67 |        66 |        64 |        64 |        63 |        62 |       143 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12980 |     13115 |     13173 |     13214 |     13287 |     13425 |     13425 |        76 |
|                  jbird                   |      4294 |      4379 |      4547 |      4731 |      4780 |      4903 |      5073 |       219 |
|                    Δ                     |     -8686 |     -8736 |     -8626 |     -8483 |     -8507 |     -8522 |     -8352 |       143 |
|              Improvement %               |        67 |        67 |        65 |        64 |        64 |        63 |        62 |       143 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        77 |        76 |        76 |        76 |        75 |        74 |        74 |        76 |
|                  jbird                   |       233 |       229 |       220 |       212 |       209 |       204 |       197 |       219 |
|                    Δ                     |       156 |       153 |       144 |       136 |       134 |       130 |       123 |       143 |
|              Improvement %               |       203 |       201 |       189 |       179 |       179 |       176 |       166 |       143 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        42 |       206 |       363 |       530 |       639 |       696 |       696 |        76 |
|                  jbird                   |        49 |        51 |        51 |        51 |        51 |        51 |        51 |       219 |
|                    Δ                     |         7 |      -155 |      -312 |      -479 |      -588 |      -645 |      -645 |       143 |
|              Improvement %               |       -17 |        75 |        86 |        90 |        92 |        93 |        93 |       143 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        76 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       143 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       143 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        76 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       143 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       143 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        76 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       219 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       143 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       143 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        76 |
|                  jbird                   |     21830 |     21830 |     21830 |     21830 |     21830 |     21830 |     21830 |       219 |
|                    Δ                     |     14598 |     14597 |     14597 |     14597 |     14597 |     14597 |     14597 |       143 |
|              Improvement %               |      -202 |      -202 |      -202 |      -202 |      -202 |      -202 |      -202 |       143 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       328 |       329 |       329 |       329 |       329 |       329 |       329 |        76 |
|                  jbird                   |       115 |       115 |       115 |       115 |       115 |       115 |       115 |       219 |
|                    Δ                     |      -213 |      -214 |      -214 |      -214 |      -214 |      -214 |      -214 |       143 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |       143 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        76 |
|                  jbird                   |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |       219 |
|                    Δ                     |     52575 |     52575 |     52575 |     52575 |     52575 |     52575 |     52575 |       143 |
|              Improvement %               |   -477955 |   -477955 |   -477955 |   -477955 |   -477955 |   -477955 |   -477955 |       143 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13357 |     13459 |     13525 |     13582 |     13640 |     13933 |     13933 |        74 |
|                  jbird                   |      4885 |      4952 |      5038 |      5140 |      5243 |      5382 |      5408 |       198 |
|                    Δ                     |     -8472 |     -8507 |     -8487 |     -8442 |     -8397 |     -8551 |     -8525 |       124 |
|              Improvement %               |        63 |        63 |        63 |        62 |        62 |        61 |        61 |       124 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     13352 |     13459 |     13517 |     13574 |     13640 |     13934 |     13934 |        74 |
|                  jbird                   |      4886 |      4956 |      5038 |      5136 |      5247 |      5378 |      5408 |       198 |
|                    Δ                     |     -8466 |     -8503 |     -8479 |     -8438 |     -8393 |     -8556 |     -8526 |       124 |
|              Improvement %               |        63 |        63 |        63 |        62 |        62 |        61 |        61 |       124 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        74 |        74 |        74 |        73 |        72 |        72 |        74 |
|                  jbird                   |       205 |       202 |       199 |       195 |       191 |       186 |       185 |       198 |
|                    Δ                     |       130 |       128 |       125 |       121 |       118 |       114 |       113 |       124 |
|              Improvement %               |       173 |       173 |       169 |       164 |       162 |       158 |       157 |       124 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        50 |       201 |       353 |       517 |       616 |       674 |       674 |        74 |
|                  jbird                   |        49 |        51 |        51 |        51 |        51 |        51 |        51 |       198 |
|                    Δ                     |        -1 |      -150 |      -302 |      -466 |      -565 |      -623 |      -623 |       124 |
|              Improvement %               |         2 |        75 |        86 |        90 |        92 |        92 |        92 |       124 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   6962480 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |   6962608 |        74 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |
|                    Δ                     |  -6962480 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |  -6962608 |       124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     73742 |     73743 |     73743 |     73743 |     73743 |     73743 |     73743 |        74 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |
|                    Δ                     |    -73742 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |    -73743 |       124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        74 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       198 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       124 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        28 |       124 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7232 |      7233 |      7233 |      7233 |      7233 |      7233 |      7233 |        74 |
|                  jbird                   |     22813 |     22813 |     22813 |     22813 |     22813 |     22813 |     22813 |       198 |
|                    Δ                     |     15581 |     15580 |     15580 |     15580 |     15580 |     15580 |     15580 |       124 |
|              Improvement %               |      -215 |      -215 |      -215 |      -215 |      -215 |      -215 |      -215 |       124 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       333 |       334 |       334 |       334 |       334 |       334 |       334 |        74 |
|                  jbird                   |       120 |       120 |       120 |       120 |       120 |       120 |       121 |       198 |
|                    Δ                     |      -213 |      -214 |      -214 |      -214 |      -214 |      -214 |      -213 |       124 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |       124 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        74 |
|                  jbird                   |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |       198 |
|                    Δ                     |     52575 |     52575 |     52575 |     52575 |     52575 |     52575 |     52575 |       124 |
|              Improvement %               |   -477955 |   -477955 |   -477955 |   -477955 |   -477955 |   -477955 |   -477955 |       124 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       159 |       169 |       171 |       173 |       178 |       197 |       222 |      5696 |
|                  jbird                   |        56 |        57 |        59 |        59 |        61 |        66 |        94 |     16101 |
|                    Δ                     |      -103 |      -112 |      -112 |      -114 |      -117 |      -131 |      -128 |     10405 |
|              Improvement %               |        65 |        66 |        65 |        66 |        66 |        66 |        58 |     10405 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       160 |       171 |       172 |       175 |       179 |       194 |       214 |      5696 |
|                  jbird                   |        57 |        59 |        60 |        61 |        62 |        69 |        84 |     16101 |
|                    Δ                     |      -103 |      -112 |      -112 |      -114 |      -117 |      -125 |      -130 |     10405 |
|              Improvement %               |        64 |        65 |        65 |        65 |        65 |        64 |        61 |     10405 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6294 |      5923 |      5863 |      5779 |      5635 |      5087 |      4494 |      5696 |
|                  jbird                   |     17937 |     17439 |     17055 |     16879 |     16511 |     15135 |     10648 |     16101 |
|                    Δ                     |     11643 |     11516 |     11192 |     11100 |     10876 |     10048 |      6154 |     10405 |
|              Improvement %               |       185 |       194 |       191 |       192 |       193 |       198 |       137 |     10405 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       195 |       364 |       522 |       629 |       690 |       690 |      5696 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     16101 |
|                    Δ                     |         0 |      -161 |      -330 |      -488 |      -595 |      -656 |      -656 |     10405 |
|              Improvement %               |         0 |        83 |        91 |        93 |        95 |        95 |        95 |     10405 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5696 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16101 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     10405 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10405 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5696 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16101 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |     10405 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10405 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5696 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     16101 |
|                    Δ                     |      -312 |      -312 |      -312 |      -312 |      -312 |      -312 |      -313 |     10405 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |     10405 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5696 |
|                  jbird                   |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     16101 |
|                    Δ                     |       202 |       202 |       202 |       202 |       202 |       202 |       198 |     10405 |
|              Improvement %               |      -191 |      -191 |      -191 |      -191 |      -191 |      -191 |      -180 |     10405 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4141 |      4176 |      4184 |      4198 |      4215 |      4354 |      4401 |      5696 |
|                  jbird                   |      1484 |      1485 |      1486 |      1486 |      1486 |      1493 |      1521 |     16101 |
|                    Δ                     |     -2657 |     -2691 |     -2698 |     -2712 |     -2729 |     -2861 |     -2880 |     10405 |
|              Improvement %               |        64 |        64 |        64 |        65 |        65 |        66 |        65 |     10405 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5696 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     16101 |
|                    Δ                     |       669 |       669 |       669 |       669 |       669 |       669 |       669 |     10405 |
|              Improvement %               |    -13380 |    -13380 |    -13380 |    -13380 |    -13380 |    -13380 |    -13380 |     10405 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       160 |       172 |       174 |       178 |       183 |       202 |       227 |      5573 |
|                  jbird                   |        61 |        65 |        67 |        68 |        69 |        76 |       100 |     14210 |
|                    Δ                     |       -99 |      -107 |      -107 |      -110 |      -114 |      -126 |      -127 |      8637 |
|              Improvement %               |        62 |        62 |        61 |        62 |        62 |        62 |        56 |      8637 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       162 |       174 |       176 |       180 |       185 |       198 |       220 |      5573 |
|                  jbird                   |        62 |        67 |        69 |        70 |        71 |        78 |        93 |     14210 |
|                    Δ                     |      -100 |      -107 |      -107 |      -110 |      -114 |      -120 |      -127 |      8637 |
|              Improvement %               |        62 |        61 |        61 |        61 |        62 |        61 |        58 |      8637 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6231 |      5819 |      5743 |      5619 |      5471 |      4947 |      4396 |      5573 |
|                  jbird                   |     16427 |     15319 |     14911 |     14695 |     14535 |     13191 |     10013 |     14210 |
|                    Δ                     |     10196 |      9500 |      9168 |      9076 |      9064 |      8244 |      5617 |      8637 |
|              Improvement %               |       164 |       163 |       160 |       162 |       166 |       167 |       128 |      8637 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       192 |       351 |       517 |       613 |       668 |       679 |      5573 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     14210 |
|                    Δ                     |         0 |      -158 |      -317 |      -483 |      -579 |      -634 |      -645 |      8637 |
|              Improvement %               |         0 |        82 |        90 |        93 |        94 |        95 |        95 |      8637 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      5573 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14210 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      8637 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8637 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       981 |       981 |       981 |       981 |       981 |       981 |       982 |      5573 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14210 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -982 |      8637 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8637 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       986 |       986 |       986 |       986 |       986 |       986 |       987 |      5573 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     14210 |
|                    Δ                     |      -312 |      -312 |      -312 |      -312 |      -312 |      -312 |      -313 |      8637 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      8637 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       106 |       106 |       106 |       106 |       106 |       106 |       110 |      5573 |
|                  jbird                   |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     14210 |
|                    Δ                     |       202 |       202 |       202 |       202 |       202 |       202 |       198 |      8637 |
|              Improvement %               |      -191 |      -191 |      -191 |      -191 |      -191 |      -191 |      -180 |      8637 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4206 |      4239 |      4248 |      4264 |      4280 |      4415 |      4472 |      5573 |
|                  jbird                   |      1547 |      1548 |      1548 |      1548 |      1548 |      1559 |      1578 |     14210 |
|                    Δ                     |     -2659 |     -2691 |     -2700 |     -2716 |     -2732 |     -2856 |     -2894 |      8637 |
|              Improvement %               |        63 |        63 |        64 |        64 |        64 |        65 |        65 |      8637 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         5 |         5 |         5 |         5 |         5 |         5 |         5 |      5573 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     14210 |
|                    Δ                     |       669 |       669 |       669 |       669 |       669 |       669 |       669 |      8637 |
|              Improvement %               |    -13380 |    -13380 |    -13380 |    -13380 |    -13380 |    -13380 |    -13380 |      8637 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       267 |       273 |       276 |       280 |       284 |       303 |       320 |      3559 |
|                  jbird                   |        50 |        56 |        57 |        59 |        60 |        72 |       256 |     16419 |
|                    Δ                     |      -217 |      -217 |      -219 |      -221 |      -224 |      -231 |       -64 |     12860 |
|              Improvement %               |        81 |        79 |        79 |        79 |        79 |        76 |        20 |     12860 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       268 |       275 |       278 |       281 |       286 |       297 |       312 |      3559 |
|                  jbird                   |        52 |        57 |        59 |        60 |        62 |        71 |       263 |     16419 |
|                    Δ                     |      -216 |      -218 |      -219 |      -221 |      -224 |      -226 |       -49 |     12860 |
|              Improvement %               |        81 |        79 |        79 |        79 |        78 |        76 |        16 |     12860 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3751 |      3661 |      3621 |      3577 |      3519 |      3301 |      3121 |      3559 |
|                  jbird                   |     19900 |     17983 |     17535 |     17087 |     16623 |     13847 |      3899 |     16419 |
|                    Δ                     |     16149 |     14322 |     13914 |     13510 |     13104 |     10546 |       778 |     12860 |
|              Improvement %               |       431 |       391 |       384 |       378 |       372 |       319 |        25 |     12860 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       103 |       177 |       252 |       295 |       321 |       325 |      3559 |
|                  jbird                   |        33 |        34 |        35 |        35 |        35 |        35 |        35 |     16419 |
|                    Δ                     |         0 |       -69 |      -142 |      -217 |      -260 |      -286 |      -290 |     12860 |
|              Improvement %               |         0 |        67 |        80 |        86 |        88 |        89 |        89 |     12860 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |      3559 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16419 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     12860 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12860 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         3 |      3559 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16419 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -3 |     12860 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12860 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      3559 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16419 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -6 |     12860 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        43 |     12860 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       350 |       350 |       350 |       350 |       350 |       350 |       354 |      3559 |
|                  jbird                   |       551 |       551 |       551 |       551 |       551 |       551 |       551 |     16419 |
|                    Δ                     |       201 |       201 |       201 |       201 |       201 |       201 |       197 |     12860 |
|              Improvement %               |       -57 |       -57 |       -57 |       -57 |       -57 |       -57 |       -56 |     12860 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8545 |      8577 |      8577 |      8577 |      8593 |      8741 |      8770 |      3559 |
|                  jbird                   |      1586 |      1586 |      1586 |      1586 |      1586 |      1602 |      1865 |     16419 |
|                    Δ                     |     -6959 |     -6991 |     -6991 |     -6991 |     -7007 |     -7139 |     -6905 |     12860 |
|              Improvement %               |        81 |        82 |        82 |        82 |        82 |        82 |        79 |     12860 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      3559 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16419 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     12860 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     12860 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11292 |     11551 |     11641 |     11821 |     11911 |     12375 |     12375 |        86 |
|                  jbird                   |      3502 |      3572 |      3668 |      3717 |      3764 |      3869 |      3911 |       274 |
|                    Δ                     |     -7790 |     -7979 |     -7973 |     -8104 |     -8147 |     -8506 |     -8464 |       188 |
|              Improvement %               |        69 |        69 |        68 |        69 |        68 |        69 |        68 |       188 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11284 |     11551 |     11633 |     11813 |     11903 |     12374 |     12374 |        86 |
|                  jbird                   |      3503 |      3572 |      3668 |      3719 |      3766 |      3860 |      3904 |       274 |
|                    Δ                     |     -7781 |     -7979 |     -7965 |     -8094 |     -8137 |     -8514 |     -8470 |       188 |
|              Improvement %               |        69 |        69 |        68 |        69 |        68 |        69 |        68 |       188 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        89 |        87 |        86 |        85 |        84 |        81 |        81 |        86 |
|                  jbird                   |       286 |       280 |       273 |       269 |       266 |       258 |       256 |       274 |
|                    Δ                     |       197 |       193 |       187 |       184 |       182 |       177 |       175 |       188 |
|              Improvement %               |       221 |       222 |       217 |       216 |       217 |       219 |       216 |       188 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        42 |       227 |       400 |       591 |       701 |       776 |       776 |        86 |
|                  jbird                   |        42 |        44 |        44 |        44 |        44 |        44 |        44 |       274 |
|                    Δ                     |         0 |      -183 |      -356 |      -547 |      -657 |      -732 |      -732 |       188 |
|              Improvement %               |         0 |        81 |        89 |        93 |        94 |        94 |        94 |       188 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   5790800 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |   5790928 |        86 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |  -5790800 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |  -5790928 |       188 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       188 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    167131 |    167132 |    167132 |    167132 |    167132 |    167132 |    167132 |        86 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |   -167131 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |   -167132 |       188 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       188 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       167 |       167 |       167 |       167 |       167 |       167 |       167 |        86 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |      -111 |       188 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       188 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |      6894 |        86 |
|                  jbird                   |     11118 |     11118 |     11118 |     11118 |     11118 |     11118 |     11118 |       274 |
|                    Δ                     |      4224 |      4224 |      4224 |      4224 |      4224 |      4224 |      4224 |       188 |
|              Improvement %               |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       188 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       330 |       331 |       331 |       331 |       331 |       333 |       333 |        86 |
|                  jbird                   |       115 |       116 |       116 |       116 |       116 |       116 |       116 |       274 |
|                    Δ                     |      -215 |      -215 |      -215 |      -215 |      -215 |      -217 |      -217 |       188 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |       188 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       264 |       264 |       264 |       264 |       264 |       264 |       264 |        86 |
|                  jbird                   |     56087 |     56087 |     56087 |     56087 |     56087 |     56087 |     56087 |       274 |
|                    Δ                     |     55823 |     55823 |     55823 |     55823 |     55823 |     55823 |     55823 |       188 |
|              Improvement %               |    -21145 |    -21145 |    -21145 |    -21145 |    -21145 |    -21145 |    -21145 |       188 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        73 |        78 |        79 |        80 |        81 |        94 |       112 |     12193 |
|                  jbird                   |        21 |        22 |        23 |        23 |        24 |        26 |        53 |     38148 |
|                    Δ                     |       -52 |       -56 |       -56 |       -57 |       -57 |       -68 |       -59 |     25955 |
|              Improvement %               |        71 |        72 |        71 |        71 |        70 |        72 |        53 |     25955 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        80 |        80 |        81 |        83 |        94 |       111 |     12193 |
|                  jbird                   |        22 |        24 |        24 |        25 |        26 |        28 |        51 |     38148 |
|                    Δ                     |       -53 |       -56 |       -56 |       -56 |       -57 |       -66 |       -60 |     25955 |
|              Improvement %               |        71 |        70 |        70 |        69 |        69 |        70 |        54 |     25955 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        13 |        13 |        13 |        12 |        11 |         9 |     12193 |
|                  jbird                   |        48 |        45 |        44 |        43 |        42 |        39 |        19 |     38148 |
|                    Δ                     |        34 |        32 |        31 |        30 |        30 |        28 |        10 |     25955 |
|              Improvement %               |       243 |       246 |       238 |       231 |       250 |       255 |       111 |     25955 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        55 |        78 |        99 |       114 |       122 |       122 |     12193 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     38148 |
|                    Δ                     |         0 |       -22 |       -45 |       -66 |       -81 |       -89 |       -89 |     25955 |
|              Improvement %               |         0 |        40 |        58 |        67 |        71 |        73 |        73 |     25955 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |     12193 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38148 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     25955 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25955 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       152 |       152 |       152 |       152 |       152 |       152 |       153 |     12193 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38148 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -153 |     25955 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25955 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       154 |       154 |       154 |       154 |       154 |       154 |       155 |     12193 |
|                  jbird                   |       169 |       169 |       169 |       169 |       169 |       169 |       169 |     38148 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        14 |     25955 |
|              Improvement %               |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |        -9 |     25955 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        13 |        13 |        13 |        13 |        13 |        13 |        17 |     12193 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     38148 |
|                    Δ                     |       251 |       251 |       251 |       251 |       251 |       251 |       247 |     25955 |
|              Improvement %               |     -1931 |     -1931 |     -1931 |     -1931 |     -1931 |     -1931 |     -1453 |     25955 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1152 |      1152 |      1153 |      1160 |      1160 |      1176 |      1321 |     12193 |
|                  jbird                   |       578 |       579 |       579 |       579 |       579 |       588 |       613 |     38148 |
|                    Δ                     |      -574 |      -573 |      -574 |      -581 |      -581 |      -588 |      -708 |     25955 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        54 |     25955 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         2 |     12193 |
|                  jbird                   |       169 |       169 |       169 |       169 |       169 |       169 |       169 |     38148 |
|                    Δ                     |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     25955 |
|              Improvement %               |     -8350 |     -8350 |     -8350 |     -8350 |     -8350 |     -8350 |     -8350 |     25955 |

<p>
</details>

### Parse (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1746 |      1790 |      1825 |      1868 |      1897 |      1934 |      1978 |       545 |
|                  jbird                   |      1168 |      1198 |      1220 |      1264 |      1289 |      1394 |      1498 |       808 |
|                    Δ                     |      -578 |      -592 |      -605 |      -604 |      -608 |      -540 |      -480 |       263 |
|              Improvement %               |        33 |        33 |        33 |        32 |        32 |        28 |        24 |       263 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1748 |      1791 |      1826 |      1866 |      1898 |      1939 |      1981 |       545 |
|                  jbird                   |      1170 |      1200 |      1221 |      1265 |      1290 |      1400 |      1501 |       808 |
|                    Δ                     |      -578 |      -591 |      -605 |      -601 |      -608 |      -539 |      -480 |       263 |
|              Improvement %               |        33 |        33 |        33 |        32 |        32 |        28 |        24 |       263 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       573 |       559 |       548 |       536 |       527 |       517 |       506 |       545 |
|                  jbird                   |       856 |       835 |       820 |       791 |       776 |       718 |       668 |       808 |
|                    Δ                     |       283 |       276 |       272 |       255 |       249 |       201 |       162 |       263 |
|              Improvement %               |        49 |        49 |        50 |        48 |        47 |        39 |        32 |       263 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       183 |       335 |       481 |       574 |       626 |       635 |       545 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       808 |
|                    Δ                     |         2 |      -145 |      -297 |      -443 |      -536 |      -588 |      -597 |       263 |
|              Improvement %               |        -6 |        79 |        89 |        92 |        93 |        94 |        94 |       263 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    877408 |    877567 |    877567 |    877567 |    877567 |    877567 |    881504 |       545 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       808 |
|                    Δ                     |   -877408 |   -877567 |   -877567 |   -877567 |   -877567 |   -877567 |   -881504 |       263 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       263 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9368 |      9369 |      9369 |      9369 |      9369 |      9369 |      9369 |       545 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       808 |
|                    Δ                     |     -9368 |     -9369 |     -9369 |     -9369 |     -9369 |     -9369 |     -9369 |       263 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       263 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9412 |      9413 |      9413 |      9413 |      9413 |      9413 |      9413 |       545 |
|                  jbird                   |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |       808 |
|                    Δ                     |     -3743 |     -3744 |     -3744 |     -3744 |     -3744 |     -3744 |     -3744 |       263 |
|              Improvement %               |        40 |        40 |        40 |        40 |        40 |        40 |        40 |       263 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1276 |      1276 |      1276 |      1276 |      1276 |      1276 |      1280 |       545 |
|                  jbird                   |      4904 |      4904 |      4904 |      4904 |      4904 |      4904 |      4904 |       808 |
|                    Δ                     |      3628 |      3628 |      3628 |      3628 |      3628 |      3628 |      3624 |       263 |
|              Improvement %               |      -284 |      -284 |      -284 |      -284 |      -284 |      -284 |      -283 |       263 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        46 |       545 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        26 |       808 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       263 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        43 |       263 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       545 |
|                  jbird                   |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |       808 |
|                    Δ                     |      5625 |      5625 |      5625 |      5625 |      5625 |      5625 |      5625 |       263 |
|              Improvement %               |    -12784 |    -12784 |    -12784 |    -12784 |    -12784 |    -12784 |    -12784 |       263 |

<p>
</details>

### Parse (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2635 |      2753 |      2800 |      2830 |      2861 |      2908 |      2950 |       358 |
|                  jbird                   |       287 |       313 |       324 |       335 |       349 |       413 |       504 |      3023 |
|                    Δ                     |     -2348 |     -2440 |     -2476 |     -2495 |     -2512 |     -2495 |     -2446 |      2665 |
|              Improvement %               |        89 |        89 |        88 |        88 |        88 |        86 |        83 |      2665 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2636 |      2753 |      2798 |      2830 |      2863 |      2908 |      2953 |       358 |
|                  jbird                   |       288 |       314 |       325 |       337 |       349 |       415 |       497 |      3023 |
|                    Δ                     |     -2348 |     -2439 |     -2473 |     -2493 |     -2514 |     -2493 |     -2456 |      2665 |
|              Improvement %               |        89 |        89 |        88 |        88 |        88 |        86 |        83 |      2665 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       380 |       363 |       357 |       353 |       350 |       344 |       339 |       358 |
|                  jbird                   |      3488 |      3201 |      3093 |      2983 |      2867 |      2421 |      1982 |      3023 |
|                    Δ                     |      3108 |      2838 |      2736 |      2630 |      2517 |      2077 |      1643 |      2665 |
|              Improvement %               |       818 |       782 |       766 |       745 |       719 |       604 |       485 |      2665 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        57 |        82 |       108 |       123 |       131 |       132 |       358 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      3023 |
|                    Δ                     |         0 |       -23 |       -48 |       -74 |       -89 |       -97 |       -98 |      2665 |
|              Improvement %               |         0 |        40 |        59 |        69 |        72 |        74 |        74 |      2665 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    233392 |    233471 |    233471 |    233471 |    233471 |    233471 |    237488 |       358 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3023 |
|                    Δ                     |   -233392 |   -233471 |   -233471 |   -233471 |   -233471 |   -233471 |   -237488 |      2665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2665 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1440 |      1440 |      1440 |      1440 |      1440 |      1440 |      1441 |       358 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3023 |
|                    Δ                     |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1441 |      2665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2665 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     22224 |     22225 |     22225 |     22225 |     22225 |     22225 |     22225 |       358 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      3023 |
|                    Δ                     |    -21316 |    -21317 |    -21317 |    -21317 |    -21317 |    -21317 |    -21317 |      2665 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2665 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1070 |      1071 |      1071 |      1071 |      1071 |      1071 |      1074 |       358 |
|                  jbird                   |      1012 |      1012 |      1012 |      1012 |      1012 |      1012 |      1012 |      3023 |
|                    Δ                     |       -58 |       -59 |       -59 |       -59 |       -59 |       -59 |       -62 |      2665 |
|              Improvement %               |         5 |         6 |         6 |         6 |         6 |         6 |         6 |      2665 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     63322 |     63373 |     63373 |     63406 |     63439 |     63570 |     63589 |       358 |
|                  jbird                   |      6981 |      6984 |      6984 |      6984 |      6984 |      7000 |      7066 |      3023 |
|                    Δ                     |    -56341 |    -56389 |    -56389 |    -56422 |    -56455 |    -56570 |    -56523 |      2665 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      2665 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20784 |     20784 |     20784 |     20784 |     20784 |     20784 |     20784 |       358 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      3023 |
|                    Δ                     |    -19876 |    -19876 |    -19876 |    -19876 |    -19876 |    -19876 |    -19876 |      2665 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2665 |

<p>
</details>

### Parse (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2164 |      2214 |      2234 |      2259 |      2286 |      2370 |      2395 |       446 |
|                  jbird                   |      1493 |      1514 |      1532 |      1546 |      1562 |      1657 |      1745 |       650 |
|                    Δ                     |      -671 |      -700 |      -702 |      -713 |      -724 |      -713 |      -650 |       204 |
|              Improvement %               |        31 |        32 |        31 |        32 |        32 |        30 |        27 |       204 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2166 |      2214 |      2234 |      2259 |      2286 |      2370 |      2398 |       446 |
|                  jbird                   |      1494 |      1517 |      1532 |      1547 |      1562 |      1658 |      1737 |       650 |
|                    Δ                     |      -672 |      -697 |      -702 |      -712 |      -724 |      -712 |      -661 |       204 |
|              Improvement %               |        31 |        31 |        31 |        32 |        32 |        30 |        28 |       204 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       462 |       452 |       448 |       443 |       438 |       422 |       418 |       446 |
|                  jbird                   |       670 |       660 |       653 |       647 |       640 |       604 |       573 |       650 |
|                    Δ                     |       208 |       208 |       205 |       204 |       202 |       182 |       155 |       204 |
|              Improvement %               |        45 |        46 |        46 |        46 |        46 |        43 |        37 |       204 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       146 |       262 |       382 |       452 |       494 |       494 |       446 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |       650 |
|                    Δ                     |         2 |      -109 |      -225 |      -345 |      -415 |      -457 |      -457 |       204 |
|              Improvement %               |        -6 |        75 |        86 |        90 |        92 |        93 |        93 |       204 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    830672 |    830975 |    830975 |    830975 |    830975 |    830975 |    834768 |       446 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       650 |
|                    Δ                     |   -830672 |   -830975 |   -830975 |   -830975 |   -830975 |   -830975 |   -834768 |       204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       204 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9291 |      9292 |      9292 |      9292 |      9292 |      9292 |      9292 |       446 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       650 |
|                    Δ                     |     -9291 |     -9292 |     -9292 |     -9292 |     -9292 |     -9292 |     -9292 |       204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       204 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      9299 |      9300 |      9300 |      9300 |      9300 |      9300 |      9300 |       446 |
|                  jbird                   |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |       650 |
|                    Δ                     |     -1222 |     -1223 |     -1223 |     -1223 |     -1223 |     -1223 |     -1223 |       204 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       204 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       871 |       871 |       871 |       871 |       871 |       871 |       875 |       446 |
|                  jbird                   |      3375 |      3375 |      3375 |      3375 |      3375 |      3375 |      3375 |       650 |
|                    Δ                     |      2504 |      2504 |      2504 |      2504 |      2504 |      2504 |      2500 |       204 |
|              Improvement %               |      -287 |      -287 |      -287 |      -287 |      -287 |      -287 |      -286 |       204 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        49 |        49 |        49 |        49 |        49 |        50 |        50 |       446 |
|                  jbird                   |        29 |        29 |        29 |        29 |        29 |        30 |        30 |       650 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       204 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        40 |        40 |       204 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       446 |
|                  jbird                   |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |       650 |
|                    Δ                     |      8069 |      8069 |      8069 |      8069 |      8069 |      8069 |      8069 |       204 |
|              Improvement %               |   -100862 |   -100862 |   -100862 |   -100862 |   -100862 |   -100862 |   -100862 |       204 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       227 |       237 |       241 |       248 |       272 |       303 |      6178 |      3977 |
|                  jbird                   |        35 |        39 |        39 |        41 |        41 |        47 |        73 |     23207 |
|                    Δ                     |      -192 |      -198 |      -202 |      -207 |      -231 |      -256 |     -6105 |     19230 |
|              Improvement %               |        85 |        84 |        84 |        83 |        85 |        84 |        99 |     19230 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       229 |       239 |       243 |       249 |       274 |       304 |       374 |      3977 |
|                  jbird                   |        37 |        41 |        41 |        42 |        43 |        49 |        74 |     23207 |
|                    Δ                     |      -192 |      -198 |      -202 |      -207 |      -231 |      -255 |      -300 |     19230 |
|              Improvement %               |        84 |        83 |        83 |        83 |        84 |        84 |        80 |     19230 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4407 |      4219 |      4155 |      4041 |      3677 |      3307 |       162 |      3977 |
|                  jbird                   |     28504 |     25679 |     25407 |     24703 |     24527 |     21327 |     13730 |     23207 |
|                    Δ                     |     24097 |     21460 |     21252 |     20662 |     20850 |     18020 |     13568 |     19230 |
|              Improvement %               |       547 |       509 |       511 |       511 |       567 |       545 |      8375 |     19230 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       118 |       205 |       293 |       346 |       378 |       383 |      3977 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     23207 |
|                    Δ                     |         0 |       -85 |      -172 |      -260 |      -313 |      -345 |      -350 |     19230 |
|              Improvement %               |         0 |        72 |        84 |        89 |        90 |        91 |        91 |     19230 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |      3977 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23207 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     19230 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19230 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       802 |       802 |       802 |       802 |       802 |       802 |       803 |      3977 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23207 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -803 |     19230 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19230 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       812 |       812 |       812 |       812 |       812 |       812 |       813 |      3977 |
|                  jbird                   |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     23207 |
|                    Δ                     |      -805 |      -805 |      -805 |      -805 |      -805 |      -805 |      -806 |     19230 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     19230 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       210 |       210 |       210 |       210 |       210 |       210 |       214 |      3977 |
|                  jbird                   |       317 |       317 |       317 |       317 |       317 |       317 |       317 |     23207 |
|                    Δ                     |       107 |       107 |       107 |       107 |       107 |       107 |       103 |     19230 |
|              Improvement %               |       -51 |       -51 |       -51 |       -51 |       -51 |       -51 |       -48 |     19230 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7063 |      7082 |      7082 |      7090 |      7098 |      7250 |      7286 |      3977 |
|                  jbird                   |      1040 |      1040 |      1040 |      1040 |      1040 |      1043 |      1182 |     23207 |
|                    Δ                     |     -6023 |     -6042 |     -6042 |     -6050 |     -6058 |     -6207 |     -6104 |     19230 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        86 |        84 |     19230 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |      3977 |
|                  jbird                   |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     23207 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     19230 |
|              Improvement %               |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     19230 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       354 |       365 |       368 |       376 |       381 |       400 |      6133 |      2655 |
|                  jbird                   |        24 |        26 |        27 |        27 |        28 |        30 |        72 |     33009 |
|                    Δ                     |      -330 |      -339 |      -341 |      -349 |      -353 |      -370 |     -6061 |     30354 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        92 |        99 |     30354 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       355 |       366 |       369 |       377 |       383 |       398 |       466 |      2655 |
|                  jbird                   |        26 |        28 |        29 |        29 |        29 |        32 |        71 |     33009 |
|                    Δ                     |      -329 |      -338 |      -340 |      -348 |      -354 |      -366 |      -395 |     30354 |
|              Improvement %               |        93 |        92 |        92 |        92 |        92 |        92 |        85 |     30354 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2827 |      2743 |      2721 |      2665 |      2623 |      2501 |       163 |      2655 |
|                  jbird                   |     40957 |     37919 |     37119 |     36767 |     36159 |     33663 |     13905 |     33009 |
|                    Δ                     |     38130 |     35176 |     34398 |     34102 |     33536 |     31162 |     13742 |     30354 |
|              Improvement %               |      1349 |      1282 |      1264 |      1280 |      1279 |      1246 |      8431 |     30354 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       114 |       199 |       284 |       335 |       365 |       370 |      2655 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     33009 |
|                    Δ                     |         0 |       -81 |      -166 |      -251 |      -302 |      -332 |      -337 |     30354 |
|              Improvement %               |         0 |        71 |        83 |        88 |        90 |        91 |        91 |     30354 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |      2655 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33009 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     30354 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30354 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2089 |      2655 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33009 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     30354 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30354 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2677 |      2677 |      2677 |      2677 |      2677 |      2678 |      2655 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     33009 |
|                    Δ                     |     -2665 |     -2665 |     -2665 |     -2665 |     -2665 |     -2665 |     -2666 |     30354 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     30354 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       190 |       190 |       190 |       190 |       190 |       190 |       194 |      2655 |
|                  jbird                   |       198 |       198 |       198 |       198 |       198 |       198 |       198 |     33009 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         4 |     30354 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -2 |     30354 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      8938 |      8954 |      8962 |      8962 |      8978 |      9126 |      9282 |      2655 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       737 |     33009 |
|                    Δ                     |     -8256 |     -8272 |     -8280 |     -8280 |     -8296 |     -8444 |     -8545 |     30354 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        93 |        92 |     30354 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       589 |       589 |       589 |       589 |       589 |       589 |       589 |      2655 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     33009 |
|                    Δ                     |      -577 |      -577 |      -577 |      -577 |      -577 |      -577 |      -577 |     30354 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     30354 |

<p>
</details>

### Parse (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4583 |      5083 |      5127 |      5251 |      6003 |      7003 |     37041 |    115682 |
|                  jbird                   |      5416 |      5627 |      5711 |      5751 |      5875 |      6295 |     33750 |    111915 |
|                    Δ                     |       833 |       544 |       584 |       500 |      -128 |      -708 |     -3291 |     -3767 |
|              Improvement %               |       -18 |       -11 |       -11 |       -10 |         2 |        10 |         9 |     -3767 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6125 |      6751 |      6835 |      6959 |      7711 |      8791 |     80624 |    115682 |
|                  jbird                   |      6959 |      7251 |      7335 |      7375 |      7503 |      8127 |     32292 |    111915 |
|                    Δ                     |       834 |       500 |       500 |       416 |      -208 |      -664 |    -48332 |     -3767 |
|              Improvement %               |       -14 |        -7 |        -7 |        -6 |         3 |         8 |        60 |     -3767 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       218 |       197 |       195 |       191 |       167 |       143 |        27 |    115682 |
|                  jbird                   |       185 |       178 |       175 |       174 |       170 |       159 |        30 |    111915 |
|                    Δ                     |       -33 |       -19 |       -20 |       -17 |         3 |        16 |         3 |     -3767 |
|              Improvement %               |       -15 |       -10 |       -10 |        -9 |         2 |        11 |        11 |     -3767 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       101 |       166 |       235 |       273 |       298 |       302 |    115682 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    111915 |
|                    Δ                     |         0 |       -68 |      -133 |      -202 |      -240 |      -265 |      -269 |     -3767 |
|              Improvement %               |         0 |        67 |        80 |        86 |        88 |        89 |        89 |     -3767 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1792 |      1792 |      1792 |      1792 |      1792 |      1792 |      5888 |    115682 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    111915 |
|                    Δ                     |     -1792 |     -1792 |     -1792 |     -1792 |     -1792 |     -1792 |     -5888 |     -3767 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3767 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        25 |    115682 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    111915 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -23 |       -23 |       -25 |     -3767 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3767 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        25 |        25 |        25 |        25 |        25 |        28 |    115682 |
|                  jbird                   |        50 |        50 |        50 |        50 |        50 |        50 |        50 |    111915 |
|                    Δ                     |        25 |        25 |        25 |        25 |        25 |        25 |        22 |     -3767 |
|              Improvement %               |      -100 |      -100 |      -100 |      -100 |      -100 |      -100 |       -79 |     -3767 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        14 |    115682 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |    111915 |
|                    Δ                     |        24 |        24 |        24 |        24 |        24 |        24 |        20 |     -3767 |
|              Improvement %               |      -240 |      -240 |      -240 |      -240 |      -240 |      -240 |      -143 |     -3767 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       107 |       107 |       107 |       107 |       115 |       116 |       308 |    115682 |
|                  jbird                   |       139 |       139 |       139 |       139 |       139 |       140 |       158 |    111915 |
|                    Δ                     |        32 |        32 |        32 |        32 |        24 |        24 |      -150 |     -3767 |
|              Improvement %               |       -30 |       -30 |       -30 |       -30 |       -21 |       -21 |        49 |     -3767 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |    115682 |
|                  jbird                   |        50 |        50 |        50 |        50 |        50 |        50 |        50 |    111915 |
|                    Δ                     |        48 |        48 |        48 |        48 |        48 |        48 |        46 |     -3767 |
|              Improvement %               |     -2400 |     -2400 |     -2400 |     -2400 |     -2400 |     -2400 |     -1150 |     -3767 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     67958 |     75391 |     77311 |     79615 |     82751 |    101311 |    128458 |     12202 |
|                  jbird                   |      7417 |      8003 |      8043 |      8167 |      8335 |      8751 |     38167 |     88308 |
|                    Δ                     |    -60541 |    -67388 |    -69268 |    -71448 |    -74416 |    -92560 |    -90291 |     76106 |
|              Improvement %               |        89 |        89 |        90 |        90 |        90 |        91 |        70 |     76106 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     69416 |     76991 |     78911 |     81215 |     84543 |     97919 |    160083 |     12202 |
|                  jbird                   |      8916 |      9583 |      9671 |      9799 |      9959 |     10543 |     39749 |     88308 |
|                    Δ                     |    -60500 |    -67408 |    -69240 |    -71416 |    -74584 |    -87376 |   -120334 |     76106 |
|              Improvement %               |        87 |        88 |        88 |        88 |        88 |        89 |        75 |     76106 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        13 |        13 |        13 |        12 |        10 |         8 |     12202 |
|                  jbird                   |       135 |       125 |       124 |       122 |       120 |       114 |        26 |     88308 |
|                    Δ                     |       120 |       112 |       111 |       109 |       108 |       104 |        18 |     76106 |
|              Improvement %               |       800 |       862 |       854 |       838 |       900 |      1040 |       225 |     76106 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       228 |       419 |       617 |       736 |       815 |       815 |     12202 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     88308 |
|                    Δ                     |         0 |      -194 |      -385 |      -583 |      -702 |      -781 |      -781 |     76106 |
|              Improvement %               |         0 |        85 |        92 |        94 |        95 |        96 |        96 |     76106 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |     12202 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88308 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     76106 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76106 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        80 |        80 |        80 |        80 |        80 |        80 |        81 |     12202 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88308 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -81 |     76106 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76106 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        84 |        84 |        84 |        84 |        84 |        84 |        85 |     12202 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     88308 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -5 |     76106 |
|              Improvement %               |         5 |         5 |         5 |         5 |         5 |         5 |         6 |     76106 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        67 |        68 |        68 |        68 |        68 |        68 |        72 |     12202 |
|                  jbird                   |       191 |       191 |       191 |       191 |       191 |       191 |       191 |     88308 |
|                    Δ                     |       124 |       123 |       123 |       123 |       123 |       123 |       119 |     76106 |
|              Improvement %               |      -185 |      -181 |      -181 |      -181 |      -181 |      -181 |      -165 |     76106 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1858 |      1875 |      1882 |      1890 |      1904 |      2043 |      2103 |     12202 |
|                  jbird                   |       203 |       203 |       203 |       203 |       203 |       203 |       246 |     88308 |
|                    Δ                     |     -1655 |     -1672 |     -1679 |     -1687 |     -1701 |     -1840 |     -1857 |     76106 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        88 |     76106 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     12202 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     88308 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     76106 |
|              Improvement %               |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     -1900 |     76106 |

<p>
</details>

### Parse (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2834 |      2949 |      2992 |      3041 |      3174 |      3236 |      3283 |       332 |
|                  jbird                   |      1800 |      1848 |      1873 |      1918 |      1963 |      2023 |      2086 |       529 |
|                    Δ                     |     -1034 |     -1101 |     -1119 |     -1123 |     -1211 |     -1213 |     -1197 |       197 |
|              Improvement %               |        36 |        37 |        37 |        37 |        38 |        37 |        36 |       197 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2836 |      2951 |      2990 |      3041 |      3176 |      3244 |      3285 |       332 |
|                  jbird                   |      1801 |      1850 |      1874 |      1920 |      1966 |      2023 |      2079 |       529 |
|                    Δ                     |     -1035 |     -1101 |     -1116 |     -1121 |     -1210 |     -1221 |     -1206 |       197 |
|              Improvement %               |        36 |        37 |        37 |        37 |        38 |        38 |        37 |       197 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       353 |       339 |       334 |       329 |       315 |       309 |       305 |       332 |
|                  jbird                   |       556 |       541 |       534 |       521 |       510 |       494 |       479 |       529 |
|                    Δ                     |       203 |       202 |       200 |       192 |       195 |       185 |       174 |       197 |
|              Improvement %               |        58 |        60 |        60 |        58 |        62 |        60 |        57 |       197 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |       169 |       317 |       462 |       539 |       593 |       602 |       332 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       529 |
|                    Δ                     |         4 |      -128 |      -276 |      -421 |      -498 |      -552 |      -561 |       197 |
|              Improvement %               |       -11 |        76 |        87 |        91 |        92 |        93 |        93 |       197 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |   1335360 |   1336319 |   1336319 |   1336319 |   1336319 |   1336319 |   1339456 |       332 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                    Δ                     |  -1335360 |  -1336319 |  -1336319 |  -1336319 |  -1336319 |  -1336319 |  -1339456 |       197 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     15130 |     15131 |     15131 |     15131 |     15131 |     15131 |     15131 |       332 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                    Δ                     |    -15130 |    -15131 |    -15131 |    -15131 |    -15131 |    -15131 |    -15131 |       197 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       332 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       529 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1344 |      1345 |      1345 |      1345 |      1345 |      1345 |      1348 |       332 |
|                  jbird                   |      7578 |      7578 |      7578 |      7578 |      7578 |      7578 |      7578 |       529 |
|                    Δ                     |      6234 |      6233 |      6233 |      6233 |      6233 |      6233 |      6230 |       197 |
|              Improvement %               |      -464 |      -463 |      -463 |      -463 |      -463 |      -463 |      -462 |       197 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        77 |        77 |       332 |
|                  jbird                   |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       529 |
|                    Δ                     |       -34 |       -34 |       -34 |       -34 |       -34 |       -35 |       -35 |       197 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |       197 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       332 |
|                  jbird                   |     14916 |     14916 |     14916 |     14916 |     14916 |     14916 |     14916 |       529 |
|                    Δ                     |     14914 |     14914 |     14914 |     14914 |     14914 |     14914 |     14914 |       197 |
|              Improvement %               |   -745700 |   -745700 |   -745700 |   -745700 |   -745700 |   -745700 |   -745700 |       197 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1908 |      1965 |      2008 |      2080 |      2128 |      2302 |      2365 |       491 |
|                  jbird                   |       593 |       617 |       621 |       626 |       645 |       666 |       734 |      1593 |
|                    Δ                     |     -1315 |     -1348 |     -1387 |     -1454 |     -1483 |     -1636 |     -1631 |      1102 |
|              Improvement %               |        69 |        69 |        69 |        70 |        70 |        71 |        69 |      1102 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1910 |      1966 |      2008 |      2082 |      2130 |      2304 |      2367 |       491 |
|                  jbird                   |       595 |       618 |       623 |       628 |       643 |       666 |       736 |      1593 |
|                    Δ                     |     -1315 |     -1348 |     -1385 |     -1454 |     -1487 |     -1638 |     -1631 |      1102 |
|              Improvement %               |        69 |        69 |        69 |        70 |        70 |        71 |        69 |      1102 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       524 |       509 |       498 |       481 |       470 |       435 |       423 |       491 |
|                  jbird                   |      1686 |      1622 |      1611 |      1597 |      1552 |      1503 |      1362 |      1593 |
|                    Δ                     |      1162 |      1113 |      1113 |      1116 |      1082 |      1068 |       939 |      1102 |
|              Improvement %               |       222 |       219 |       223 |       232 |       230 |       246 |       222 |      1102 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |       136 |       238 |       334 |       395 |       438 |       438 |       491 |
|                  jbird                   |        35 |        36 |        36 |        36 |        36 |        36 |        36 |      1593 |
|                    Δ                     |         1 |      -100 |      -202 |      -298 |      -359 |      -402 |      -402 |      1102 |
|              Improvement %               |        -3 |        74 |        85 |        89 |        91 |        92 |        92 |      1102 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    669235 |    669695 |    669695 |    669695 |    669695 |    669695 |    673331 |       491 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1593 |
|                    Δ                     |   -669235 |   -669695 |   -669695 |   -669695 |   -669695 |   -669695 |   -673331 |      1102 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1102 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       491 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1593 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1102 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1102 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6636 |      6637 |      6637 |      6637 |      6637 |      6637 |      6637 |       491 |
|                  jbird                   |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      1593 |
|                    Δ                     |     -2546 |     -2547 |     -2547 |     -2547 |     -2547 |     -2547 |     -2547 |      1102 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |      1102 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       882 |       882 |       882 |       882 |       882 |       882 |       886 |       491 |
|                  jbird                   |      3261 |      3261 |      3261 |      3261 |      3261 |      3261 |      3261 |      1593 |
|                    Δ                     |      2379 |      2379 |      2379 |      2379 |      2379 |      2379 |      2375 |      1102 |
|              Improvement %               |      -270 |      -270 |      -270 |      -270 |      -270 |      -270 |      -268 |      1102 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        45 |        45 |        45 |        45 |        45 |        45 |        45 |       491 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1593 |
|                    Δ                     |       -31 |       -31 |       -31 |       -31 |       -31 |       -31 |       -30 |      1102 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        67 |      1102 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       503 |       503 |       503 |       503 |       503 |       503 |       503 |       491 |
|                  jbird                   |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      1593 |
|                    Δ                     |      3587 |      3587 |      3587 |      3587 |      3587 |      3587 |      3587 |      1102 |
|              Improvement %               |      -713 |      -713 |      -713 |      -713 |      -713 |      -713 |      -713 |      1102 |

<p>
</details>

### Parse (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       475 |       515 |       521 |       529 |       540 |       560 |       587 |      1899 |
|                  jbird                   |       132 |       143 |       147 |       150 |       156 |       175 |       254 |      6604 |
|                    Δ                     |      -343 |      -372 |      -374 |      -379 |      -384 |      -385 |      -333 |      4705 |
|              Improvement %               |        72 |        72 |        72 |        72 |        71 |        69 |        57 |      4705 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       476 |       516 |       523 |       531 |       540 |       559 |       579 |      1899 |
|                  jbird                   |       134 |       144 |       148 |       151 |       158 |       173 |       251 |      6604 |
|                    Δ                     |      -342 |      -372 |      -375 |      -380 |      -382 |      -386 |      -328 |      4705 |
|              Improvement %               |        72 |        72 |        72 |        72 |        71 |        69 |        57 |      4705 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2107 |      1944 |      1919 |      1891 |      1852 |      1787 |      1703 |      1899 |
|                  jbird                   |      7561 |      7015 |      6827 |      6683 |      6403 |      5731 |      3936 |      6604 |
|                    Δ                     |      5454 |      5071 |      4908 |      4792 |      4551 |      3944 |      2233 |      4705 |
|              Improvement %               |       259 |       261 |       256 |       253 |       246 |       221 |       131 |      4705 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |       159 |       290 |       422 |       509 |       549 |       557 |      1899 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      6604 |
|                    Δ                     |         0 |      -125 |      -256 |      -388 |      -475 |      -515 |      -523 |      4705 |
|              Improvement %               |         0 |        79 |        88 |        92 |        93 |        94 |        94 |      4705 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |    233392 |    233471 |    233471 |    233471 |    233471 |    233471 |    237488 |      1899 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6604 |
|                    Δ                     |   -233392 |   -233471 |   -233471 |   -233471 |   -233471 |   -233471 |   -237488 |      4705 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4705 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1440 |      1440 |      1440 |      1440 |      1440 |      1440 |      1441 |      1899 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6604 |
|                    Δ                     |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1440 |     -1441 |      4705 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4705 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1447 |      1447 |      1447 |      1447 |      1447 |      1447 |      1448 |      1899 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      6604 |
|                    Δ                     |      -539 |      -539 |      -539 |      -539 |      -539 |      -539 |      -540 |      4705 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |      4705 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       258 |       258 |       258 |       258 |       258 |       258 |       262 |      1899 |
|                  jbird                   |       766 |       766 |       766 |       766 |       766 |       766 |       766 |      6604 |
|                    Δ                     |       508 |       508 |       508 |       508 |       508 |       508 |       504 |      4705 |
|              Improvement %               |      -197 |      -197 |      -197 |      -197 |      -197 |      -197 |      -192 |      4705 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11318 |     11362 |     11379 |     11395 |     11420 |     11559 |     11581 |      1899 |
|                  jbird                   |      3429 |      3430 |      3430 |      3430 |      3430 |      3447 |      3472 |      6604 |
|                    Δ                     |     -7889 |     -7932 |     -7949 |     -7965 |     -7990 |     -8112 |     -8109 |      4705 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        70 |        70 |      4705 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1899 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      6604 |
|                    Δ                     |       901 |       901 |       901 |       901 |       901 |       901 |       901 |      4705 |
|              Improvement %               |    -12871 |    -12871 |    -12871 |    -12871 |    -12871 |    -12871 |    -12871 |      4705 |

<p>
</details>

