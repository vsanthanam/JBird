
## Comparing results between 'swiftyjson' and 'jbird'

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
|                swiftyjson                |      9505 |      9830 |      9904 |      9994 |     10060 |     11280 |     11971 |       101 |
|                  jbird                   |      1030 |      1140 |      1150 |      1162 |      1174 |      1306 |      1489 |       861 |
|                    Δ                     |     -8475 |     -8690 |     -8754 |     -8832 |     -8886 |     -9974 |    -10482 |       760 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        88 |       760 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9515 |      9839 |      9912 |     10011 |     10068 |     11289 |     11976 |       101 |
|                  jbird                   |      1034 |      1145 |      1155 |      1166 |      1179 |      1311 |      1503 |       861 |
|                    Δ                     |     -8481 |     -8694 |     -8757 |     -8845 |     -8889 |     -9978 |    -10473 |       760 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        87 |       760 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       102 |       101 |       100 |        99 |        89 |        84 |       101 |
|                  jbird                   |       971 |       878 |       870 |       861 |       852 |       766 |       672 |       861 |
|                    Δ                     |       866 |       776 |       769 |       761 |       753 |       677 |       588 |       760 |
|              Improvement %               |       825 |       761 |       761 |       761 |       761 |       761 |       700 |       760 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        80 |       123 |       166 |       193 |       207 |       210 |       101 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       861 |
|                    Δ                     |        -1 |       -46 |       -89 |      -132 |      -159 |      -173 |      -176 |       760 |
|              Improvement %               |         3 |        58 |        72 |        80 |        82 |        84 |        84 |       760 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       101 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       760 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       760 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       101 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       760 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       760 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       101 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       861 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       760 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       760 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       101 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       861 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       760 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       760 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       243 |       243 |       243 |       243 |       243 |       248 |       248 |       101 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        27 |       861 |
|                    Δ                     |      -217 |      -217 |      -217 |      -217 |      -217 |      -222 |      -221 |       760 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       760 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       101 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       861 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       760 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       760 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9849 |     10387 |     10510 |     10641 |     10813 |     11247 |     11247 |        96 |
|                  jbird                   |      1110 |      1239 |      1248 |      1256 |      1270 |      1331 |      1377 |       796 |
|                    Δ                     |     -8739 |     -9148 |     -9262 |     -9385 |     -9543 |     -9916 |     -9870 |       700 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        88 |       700 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9853 |     10396 |     10527 |     10650 |     10822 |     11252 |     11252 |        96 |
|                  jbird                   |      1114 |      1244 |      1252 |      1262 |      1275 |      1335 |      1381 |       796 |
|                    Δ                     |     -8739 |     -9152 |     -9275 |     -9388 |     -9547 |     -9917 |     -9871 |       700 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        88 |       700 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       102 |        96 |        95 |        94 |        93 |        89 |        89 |        96 |
|                  jbird                   |       901 |       807 |       802 |       796 |       788 |       751 |       726 |       796 |
|                    Δ                     |       799 |       711 |       707 |       702 |       695 |       662 |       637 |       700 |
|              Improvement %               |       783 |       741 |       744 |       747 |       747 |       744 |       716 |       700 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        74 |       118 |       158 |       186 |       200 |       200 |        96 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       796 |
|                    Δ                     |        -1 |       -40 |       -84 |      -124 |      -152 |      -166 |      -166 |       700 |
|              Improvement %               |         3 |        54 |        71 |        78 |        82 |        83 |        83 |       700 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |        96 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       796 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14800 |     14800 |        96 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       796 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |    -14800 |       700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        96 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       796 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       700 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       700 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |        96 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       796 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       700 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       700 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       249 |       249 |       249 |       249 |       249 |       262 |       262 |        96 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       796 |
|                    Δ                     |      -222 |      -222 |      -222 |      -222 |      -222 |      -235 |      -234 |       700 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       700 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |        96 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       796 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       700 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       700 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2436 |      2607 |      2628 |      2654 |      2687 |      2820 |      2861 |       379 |
|                  jbird                   |       261 |       288 |       291 |       295 |       299 |       315 |       396 |      3345 |
|                    Δ                     |     -2175 |     -2319 |     -2337 |     -2359 |     -2388 |     -2505 |     -2465 |      2966 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        86 |      2966 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2447 |      2611 |      2634 |      2658 |      2691 |      2824 |      2870 |       379 |
|                  jbird                   |       264 |       292 |       295 |       299 |       304 |       319 |       386 |      3345 |
|                    Δ                     |     -2183 |     -2319 |     -2339 |     -2359 |     -2387 |     -2505 |     -2484 |      2966 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        87 |      2966 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       410 |       384 |       381 |       377 |       372 |       355 |       350 |       379 |
|                  jbird                   |      3834 |      3479 |      3437 |      3395 |      3345 |      3181 |      2523 |      3345 |
|                    Δ                     |      3424 |      3095 |      3056 |      3018 |      2973 |      2826 |      2173 |      2966 |
|              Improvement %               |       835 |       806 |       802 |       801 |       799 |       796 |       621 |      2966 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        72 |       116 |       156 |       182 |       196 |       198 |       379 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3345 |
|                    Δ                     |         0 |       -40 |       -84 |      -124 |      -150 |      -164 |      -166 |      2966 |
|              Improvement %               |         0 |        56 |        72 |        79 |        82 |        84 |        84 |      2966 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2966 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2966 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       379 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      2966 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2966 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       379 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3345 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      2966 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      2966 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       379 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3345 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      2966 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      2966 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     62325 |     62390 |     62423 |     62423 |     62456 |     65765 |     65789 |       379 |
|                  jbird                   |      6531 |      6537 |      6537 |      6537 |      6545 |      6590 |      6849 |      3345 |
|                    Δ                     |    -55794 |    -55853 |    -55886 |    -55886 |    -55911 |    -59175 |    -58940 |      2966 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      2966 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       379 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3345 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      2966 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      2966 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2345 |      2507 |      2523 |      2550 |      2578 |      2644 |      2700 |       395 |
|                  jbird                   |       279 |       309 |       313 |       317 |       321 |       337 |       381 |      3119 |
|                    Δ                     |     -2066 |     -2198 |     -2210 |     -2233 |     -2257 |     -2307 |     -2319 |      2724 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        87 |        86 |      2724 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2354 |      2511 |      2527 |      2554 |      2583 |      2648 |      2704 |       395 |
|                  jbird                   |       282 |       313 |       317 |       321 |       326 |       342 |       376 |      3119 |
|                    Δ                     |     -2072 |     -2198 |     -2210 |     -2233 |     -2257 |     -2306 |     -2328 |      2724 |
|              Improvement %               |        88 |        88 |        87 |        87 |        87 |        87 |        86 |      2724 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       426 |       399 |       397 |       392 |       388 |       378 |       370 |       395 |
|                  jbird                   |      3590 |      3237 |      3199 |      3161 |      3115 |      2969 |      2626 |      3119 |
|                    Δ                     |      3164 |      2838 |      2802 |      2769 |      2727 |      2591 |      2256 |      2724 |
|              Improvement %               |       743 |       711 |       706 |       706 |       703 |       685 |       610 |      2724 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        74 |       119 |       162 |       188 |       205 |       205 |       395 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3119 |
|                    Δ                     |         0 |       -42 |       -87 |      -130 |      -156 |      -173 |      -173 |      2724 |
|              Improvement %               |         0 |        57 |        73 |        80 |        83 |        84 |        84 |      2724 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3119 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      2724 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2724 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       395 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3119 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      2724 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2724 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       395 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3119 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      2724 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      2724 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       395 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3119 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      2724 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      2724 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     60980 |     61047 |     61047 |     61080 |     61112 |     62292 |     62538 |       395 |
|                  jbird                   |      6846 |      6849 |      6853 |      6853 |      6861 |      6902 |      7163 |      3119 |
|                    Δ                     |    -54134 |    -54198 |    -54194 |    -54227 |    -54251 |    -55390 |    -55375 |      2724 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      2724 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       395 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3119 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      2724 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      2724 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4582 |      4801 |      5009 |      5108 |      5145 |      5632 |      5721 |       201 |
|                  jbird                   |       521 |       578 |       585 |       595 |       616 |       665 |       743 |      1674 |
|                    Δ                     |     -4061 |     -4223 |     -4424 |     -4513 |     -4529 |     -4967 |     -4978 |      1473 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        87 |      1473 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4587 |      4809 |      5014 |      5116 |      5153 |      5636 |      5735 |       201 |
|                  jbird                   |       524 |       582 |       589 |       599 |       621 |       668 |       747 |      1674 |
|                    Δ                     |     -4063 |     -4227 |     -4425 |     -4517 |     -4532 |     -4968 |     -4988 |      1473 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        88 |        87 |      1473 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       218 |       208 |       200 |       196 |       194 |       178 |       175 |       201 |
|                  jbird                   |      1920 |      1731 |      1710 |      1682 |      1624 |      1504 |      1346 |      1674 |
|                    Δ                     |      1702 |      1523 |      1510 |      1486 |      1430 |      1326 |      1171 |      1473 |
|              Improvement %               |       781 |       732 |       755 |       758 |       737 |       745 |       669 |      1473 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        77 |       120 |       165 |       189 |       207 |       207 |       201 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1674 |
|                    Δ                     |         0 |       -45 |       -88 |      -133 |      -157 |      -175 |      -175 |      1473 |
|              Improvement %               |         0 |        58 |        73 |        81 |        83 |        85 |        85 |      1473 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       201 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1674 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1473 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1473 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       201 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1674 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1473 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1473 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       201 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1674 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1473 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1473 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       201 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1674 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1473 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1473 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       122 |       122 |       122 |       122 |       122 |       127 |       129 |       201 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      1674 |
|                    Δ                     |      -109 |      -109 |      -109 |      -109 |      -109 |      -114 |      -115 |      1473 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |      1473 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       201 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1674 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1473 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1473 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4797 |      5132 |      5165 |      5206 |      5247 |      5796 |      5975 |       193 |
|                  jbird                   |       568 |       627 |       632 |       638 |       646 |       671 |       749 |      1562 |
|                    Δ                     |     -4229 |     -4505 |     -4533 |     -4568 |     -4601 |     -5125 |     -5226 |      1369 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |      1369 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4801 |      5136 |      5173 |      5214 |      5255 |      5800 |      5980 |       193 |
|                  jbird                   |       571 |       631 |       635 |       642 |       651 |       677 |       744 |      1562 |
|                    Δ                     |     -4230 |     -4505 |     -4538 |     -4572 |     -4604 |     -5123 |     -5236 |      1369 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        88 |      1369 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       208 |       195 |       194 |       192 |       191 |       173 |       167 |       193 |
|                  jbird                   |      1762 |      1596 |      1584 |      1569 |      1549 |      1490 |      1335 |      1562 |
|                    Δ                     |      1554 |      1401 |      1390 |      1377 |      1358 |      1317 |      1168 |      1369 |
|              Improvement %               |       747 |       718 |       716 |       717 |       711 |       761 |       699 |      1369 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        75 |       116 |       158 |       184 |       200 |       200 |       193 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1562 |
|                    Δ                     |         0 |       -43 |       -84 |      -126 |      -152 |      -168 |      -168 |      1369 |
|              Improvement %               |         0 |        57 |        72 |        80 |        83 |        84 |        84 |      1369 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       193 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1562 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1369 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       193 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1562 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1369 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1369 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       193 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1562 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1369 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1369 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       193 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1562 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1369 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1369 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       125 |       125 |       125 |       125 |       125 |       132 |       132 |       193 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1562 |
|                    Δ                     |      -111 |      -111 |      -111 |      -111 |      -111 |      -118 |      -118 |      1369 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1369 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       193 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1562 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1369 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1369 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     51653 |     52101 |     52396 |     52625 |     52789 |     52935 |     52935 |        20 |
|                  jbird                   |      5364 |      5743 |      5788 |      5833 |      5874 |      6009 |      6027 |       173 |
|                    Δ                     |    -46289 |    -46358 |    -46608 |    -46792 |    -46915 |    -46926 |    -46908 |       153 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        89 |       153 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     51687 |     52134 |     52429 |     52658 |     52855 |     52962 |     52962 |        20 |
|                  jbird                   |      5368 |      5751 |      5796 |      5837 |      5878 |      6021 |      6031 |       173 |
|                    Δ                     |    -46319 |    -46383 |    -46633 |    -46821 |    -46977 |    -46941 |    -46931 |       153 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        89 |       153 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        20 |
|                  jbird                   |       186 |       174 |       173 |       172 |       170 |       166 |       166 |       173 |
|                    Δ                     |       167 |       155 |       154 |       153 |       151 |       147 |       147 |       153 |
|              Improvement %               |       879 |       816 |       811 |       805 |       795 |       774 |       774 |       153 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |        92 |       136 |       179 |       205 |       222 |       222 |        20 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       173 |
|                    Δ                     |       -13 |       -47 |       -91 |      -134 |      -160 |      -177 |      -177 |       153 |
|              Improvement %               |        23 |        51 |        67 |        75 |        78 |        80 |        80 |       153 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        20 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       153 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       153 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        20 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       153 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       153 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        20 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       173 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       153 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       153 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        20 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       173 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       153 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       153 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1260 |      1260 |      1260 |      1261 |      1261 |      1262 |      1262 |        20 |
|                  jbird                   |       130 |       130 |       130 |       130 |       130 |       131 |       132 |       173 |
|                    Δ                     |     -1130 |     -1130 |     -1130 |     -1131 |     -1131 |     -1131 |     -1130 |       153 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       153 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        20 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       173 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       153 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       153 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     53561 |     53969 |     54198 |     54690 |     55345 |     55619 |     55619 |        19 |
|                  jbird                   |      5888 |      6181 |      6218 |      6263 |      6312 |      6443 |      6489 |       161 |
|                    Δ                     |    -47673 |    -47788 |    -47980 |    -48427 |    -49033 |    -49176 |    -49130 |       142 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |       142 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     53577 |     54002 |     54231 |     54690 |     55378 |     55662 |     55662 |        19 |
|                  jbird                   |      5893 |      6185 |      6226 |      6271 |      6316 |      6451 |      6504 |       161 |
|                    Δ                     |    -47684 |    -47817 |    -48005 |    -48419 |    -49062 |    -49211 |    -49158 |       142 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        88 |       142 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        19 |        19 |        18 |        18 |        18 |        18 |        18 |        19 |
|                  jbird                   |       170 |       162 |       161 |       160 |       158 |       155 |       154 |       161 |
|                    Δ                     |       151 |       143 |       143 |       142 |       140 |       137 |       136 |       142 |
|              Improvement %               |       795 |       753 |       794 |       789 |       778 |       761 |       756 |       142 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |        93 |       136 |       179 |       205 |       214 |       214 |        19 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       161 |
|                    Δ                     |       -13 |       -48 |       -91 |      -134 |      -160 |      -169 |      -169 |       142 |
|              Improvement %               |        23 |        52 |        67 |        75 |        78 |        79 |        79 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        19 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       161 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        19 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       161 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        19 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       161 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       142 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       142 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        19 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       161 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       142 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       142 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1300 |      1300 |      1300 |      1301 |      1302 |      1302 |      1302 |        19 |
|                  jbird                   |       136 |       136 |       136 |       136 |       136 |       137 |       137 |       161 |
|                    Δ                     |     -1164 |     -1164 |     -1164 |     -1165 |     -1166 |     -1165 |     -1165 |       142 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        89 |       142 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        19 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       161 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       142 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       142 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       612 |       669 |       675 |       683 |       693 |       731 |       776 |      1461 |
|                  jbird                   |        66 |        74 |        75 |        76 |        78 |        88 |       131 |     12126 |
|                    Δ                     |      -546 |      -595 |      -600 |      -607 |      -615 |      -643 |      -645 |     10665 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        83 |     10665 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       616 |       673 |       679 |       687 |       698 |       735 |       785 |      1461 |
|                  jbird                   |        70 |        78 |        79 |        80 |        82 |        93 |       136 |     12126 |
|                    Δ                     |      -546 |      -595 |      -600 |      -607 |      -616 |      -642 |      -649 |     10665 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        87 |        83 |     10665 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1633 |      1495 |      1482 |      1465 |      1443 |      1369 |      1288 |      1461 |
|                  jbird                   |     15038 |     13471 |     13311 |     13143 |     12807 |     11327 |      7641 |     12126 |
|                    Δ                     |     13405 |     11976 |     11829 |     11678 |     11364 |      9958 |      6353 |     10665 |
|              Improvement %               |       821 |       801 |       798 |       797 |       788 |       727 |       493 |     10665 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        71 |       114 |       158 |       184 |       199 |       201 |      1461 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     12126 |
|                    Δ                     |         0 |       -40 |       -83 |      -127 |      -153 |      -168 |      -170 |     10665 |
|              Improvement %               |         0 |        56 |        73 |        80 |        83 |        84 |        85 |     10665 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1461 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12126 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     10665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10665 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1461 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12126 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     10665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10665 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1461 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     12126 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     10665 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     10665 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1461 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     12126 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     10665 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     10665 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     16077 |     16114 |     16122 |     16138 |     16155 |     16957 |     16989 |      1461 |
|                  jbird                   |      1653 |      1660 |      1661 |      1661 |      1661 |      1691 |      1779 |     12126 |
|                    Δ                     |    -14424 |    -14454 |    -14461 |    -14477 |    -14494 |    -15266 |    -15210 |     10665 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     10665 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1461 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     12126 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     10665 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     10665 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       591 |       642 |       648 |       653 |       664 |       702 |       756 |      1524 |
|                  jbird                   |        72 |        81 |        82 |        82 |        84 |        94 |       115 |     11267 |
|                    Δ                     |      -519 |      -561 |      -566 |      -571 |      -580 |      -608 |      -641 |      9743 |
|              Improvement %               |        88 |        87 |        87 |        87 |        87 |        87 |        85 |      9743 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       595 |       645 |       652 |       658 |       668 |       705 |       761 |      1524 |
|                  jbird                   |        76 |        85 |        86 |        86 |        88 |        98 |       120 |     11267 |
|                    Δ                     |      -519 |      -560 |      -566 |      -572 |      -580 |      -607 |      -641 |      9743 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        86 |        84 |      9743 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1691 |      1560 |      1545 |      1531 |      1508 |      1424 |      1323 |      1524 |
|                  jbird                   |     13817 |     12343 |     12239 |     12159 |     11887 |     10639 |      8708 |     11267 |
|                    Δ                     |     12126 |     10783 |     10694 |     10628 |     10379 |      9215 |      7385 |      9743 |
|              Improvement %               |       717 |       691 |       692 |       694 |       688 |       647 |       558 |      9743 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        74 |       120 |       162 |       189 |       205 |       207 |      1524 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     11267 |
|                    Δ                     |         0 |       -43 |       -89 |      -131 |      -158 |      -174 |      -176 |      9743 |
|              Improvement %               |         0 |        58 |        74 |        81 |        84 |        85 |        85 |      9743 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1524 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11267 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |      9743 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9743 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1524 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11267 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |      9743 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9743 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1524 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     11267 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |      9743 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |      9743 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1524 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     11267 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |      9743 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |      9743 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15265 |     15303 |     15311 |     15319 |     15335 |     16146 |     16190 |      1524 |
|                  jbird                   |      1737 |      1738 |      1739 |      1739 |      1741 |      1768 |      1843 |     11267 |
|                    Δ                     |    -13528 |    -13565 |    -13572 |    -13580 |    -13594 |    -14378 |    -14347 |      9743 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      9743 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1524 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     11267 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |      9743 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      9743 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2666 |      2865 |      2892 |      2916 |      2941 |      3037 |      3127 |       345 |
|                  jbird                   |        77 |        86 |        89 |        96 |       100 |       109 |       135 |     10269 |
|                    Δ                     |     -2589 |     -2779 |     -2803 |     -2820 |     -2841 |     -2928 |     -2992 |      9924 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        96 |      9924 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2683 |      2869 |      2898 |      2920 |      2947 |      3043 |      3133 |       345 |
|                  jbird                   |        80 |        90 |        93 |       100 |       103 |       114 |       141 |     10269 |
|                    Δ                     |     -2603 |     -2779 |     -2805 |     -2820 |     -2844 |     -2929 |     -2992 |      9924 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        95 |      9924 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       375 |       349 |       346 |       343 |       340 |       329 |       320 |       345 |
|                  jbird                   |     13029 |     11655 |     11207 |     10423 |     10047 |      9207 |      7394 |     10269 |
|                    Δ                     |     12654 |     11306 |     10861 |     10080 |      9707 |      8878 |      7074 |      9924 |
|              Improvement %               |      3374 |      3240 |      3139 |      2939 |      2855 |      2698 |      2211 |      9924 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        39 |        46 |        53 |        57 |        60 |        60 |       345 |
|                  jbird                   |        30 |        32 |        32 |        32 |        32 |        32 |        32 |     10269 |
|                    Δ                     |        -1 |        -7 |       -14 |       -21 |       -25 |       -28 |       -28 |      9924 |
|              Improvement %               |         3 |        18 |        30 |        40 |        44 |        47 |        47 |      9924 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       345 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10269 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |      9924 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9924 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       345 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10269 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |      9924 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9924 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       345 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10269 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |      9924 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |      9924 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       345 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     10269 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |      9924 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |      9924 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     76718 |     76808 |     76808 |     76808 |     76808 |     77791 |     81890 |       345 |
|                  jbird                   |      1945 |      1946 |      1946 |      1946 |      1946 |      1955 |      2207 |     10269 |
|                    Δ                     |    -74773 |    -74862 |    -74862 |    -74862 |    -74862 |    -75836 |    -79683 |      9924 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      9924 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       345 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10269 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      9924 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      9924 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     65442 |     66060 |     66257 |     67174 |     67895 |     70436 |     70436 |        15 |
|                  jbird                   |      4118 |      4329 |      4370 |      4411 |      4465 |      4534 |      4543 |       229 |
|                    Δ                     |    -61324 |    -61731 |    -61887 |    -62763 |    -63430 |    -65902 |    -65893 |       214 |
|              Improvement %               |        94 |        93 |        93 |        93 |        93 |        94 |        94 |       214 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     65464 |     66126 |     66290 |     67240 |     67961 |     70478 |     70478 |        15 |
|                  jbird                   |      4112 |      4338 |      4379 |      4420 |      4469 |      4538 |      4554 |       229 |
|                    Δ                     |    -61352 |    -61788 |    -61911 |    -62820 |    -63492 |    -65940 |    -65924 |       214 |
|              Improvement %               |        94 |        93 |        93 |        93 |        93 |        94 |        94 |       214 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        14 |        14 |        15 |
|                  jbird                   |       243 |       231 |       229 |       227 |       224 |       221 |       220 |       229 |
|                    Δ                     |       228 |       216 |       214 |       212 |       209 |       207 |       206 |       214 |
|              Improvement %               |      1520 |      1440 |      1427 |      1413 |      1393 |      1479 |      1471 |       214 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |        83 |       117 |       151 |       168 |       177 |       177 |        15 |
|                  jbird                   |        37 |        38 |        38 |        38 |        38 |        38 |        38 |       229 |
|                    Δ                     |       -20 |       -45 |       -79 |      -113 |      -130 |      -139 |      -139 |       214 |
|              Improvement %               |        35 |        54 |        68 |        75 |        77 |        79 |        79 |       214 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        15 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       214 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        15 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       214 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        15 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       229 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       214 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       214 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        15 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       229 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       214 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       214 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1723 |      1723 |      1723 |      1723 |      1723 |      1723 |      1723 |        15 |
|                  jbird                   |       119 |       119 |       119 |       119 |       119 |       119 |       120 |       229 |
|                    Δ                     |     -1604 |     -1604 |     -1604 |     -1604 |     -1604 |     -1604 |     -1603 |       214 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       214 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        15 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       229 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       214 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       214 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       143 |       148 |       153 |       162 |       165 |       180 |       206 |      6166 |
|                  jbird                   |        23 |        26 |        26 |        27 |        27 |        33 |        97 |     29946 |
|                    Δ                     |      -120 |      -122 |      -127 |      -135 |      -138 |      -147 |      -109 |     23780 |
|              Improvement %               |        84 |        82 |        83 |        83 |        84 |        82 |        53 |     23780 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       146 |       151 |       157 |       166 |       169 |       184 |       213 |      6166 |
|                  jbird                   |        26 |        30 |        30 |        30 |        31 |        38 |        93 |     29946 |
|                    Δ                     |      -120 |      -121 |      -127 |      -136 |      -138 |      -146 |      -120 |     23780 |
|              Improvement %               |        82 |        80 |        81 |        82 |        82 |        79 |        56 |     23780 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6989 |      6767 |      6539 |      6159 |      6055 |      5555 |      4850 |      6166 |
|                  jbird                   |     43243 |     38431 |     37919 |     37567 |     37183 |     30543 |     10283 |     29946 |
|                    Δ                     |     36254 |     31664 |     31380 |     31408 |     31128 |     24988 |      5433 |     23780 |
|              Improvement %               |       519 |       468 |       480 |       510 |       514 |       450 |       112 |     23780 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        42 |        53 |        65 |        72 |        76 |        76 |      6166 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     29946 |
|                    Δ                     |         0 |       -11 |       -22 |       -34 |       -41 |       -45 |       -45 |     23780 |
|              Improvement %               |         0 |        26 |        42 |        52 |        57 |        59 |        59 |     23780 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      6166 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29946 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     23780 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23780 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      6166 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29946 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     23780 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23780 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      6166 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     29946 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     23780 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     23780 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      6166 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     29946 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     23780 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     23780 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2992 |      2994 |      2994 |      3002 |      3002 |      3133 |      3176 |      6166 |
|                  jbird                   |       552 |       566 |       566 |       566 |       566 |       577 |       610 |     29946 |
|                    Δ                     |     -2440 |     -2428 |     -2428 |     -2436 |     -2436 |     -2556 |     -2566 |     23780 |
|              Improvement %               |        82 |        81 |        81 |        81 |        81 |        82 |        81 |     23780 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      6166 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     29946 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     23780 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     23780 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1794 |      1926 |      1942 |      1957 |      1977 |      2067 |      2317 |       513 |
|                  jbird                   |        61 |        67 |        71 |        72 |        74 |        83 |       109 |     13033 |
|                    Δ                     |     -1733 |     -1859 |     -1871 |     -1885 |     -1903 |     -1984 |     -2208 |     12520 |
|              Improvement %               |        97 |        97 |        96 |        96 |        96 |        96 |        95 |     12520 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1798 |      1930 |      1946 |      1962 |      1983 |      2079 |      2324 |       513 |
|                  jbird                   |        65 |        70 |        74 |        76 |        78 |        87 |       141 |     13033 |
|                    Δ                     |     -1733 |     -1860 |     -1872 |     -1886 |     -1905 |     -1992 |     -2183 |     12520 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        94 |     12520 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       558 |       519 |       515 |       511 |       506 |       484 |       432 |       513 |
|                  jbird                   |     16338 |     15007 |     14191 |     13855 |     13535 |     12111 |      9210 |     13033 |
|                    Δ                     |     15780 |     14488 |     13676 |     13344 |     13029 |     11627 |      8778 |     12520 |
|              Improvement %               |      2828 |      2792 |      2656 |      2611 |      2575 |      2402 |      2032 |     12520 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        42 |        53 |        65 |        72 |        76 |        76 |       513 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13033 |
|                    Δ                     |        -1 |       -11 |       -22 |       -34 |       -41 |       -45 |       -45 |     12520 |
|              Improvement %               |         3 |        26 |        42 |        52 |        57 |        59 |        59 |     12520 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       513 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13033 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     12520 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12520 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       513 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13033 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     12520 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12520 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       513 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     13033 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     12520 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     12520 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       513 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     13033 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     12520 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     12520 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     48709 |     48759 |     48759 |     48759 |     48792 |     49447 |     51836 |       513 |
|                  jbird                   |      1556 |      1556 |      1556 |      1556 |      1556 |      1564 |      1739 |     13033 |
|                    Δ                     |    -47153 |    -47203 |    -47203 |    -47203 |    -47236 |    -47883 |    -50097 |     12520 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     12520 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       513 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     13033 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     12520 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12520 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1172 |      1269 |      1280 |      1298 |      1336 |      1524 |      1553 |       770 |
|                  jbird                   |        38 |        41 |        43 |        44 |        46 |        53 |       115 |     20101 |
|                    Δ                     |     -1134 |     -1228 |     -1237 |     -1254 |     -1290 |     -1471 |     -1438 |     19331 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        93 |     19331 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1175 |      1273 |      1284 |      1303 |      1340 |      1528 |      1558 |       770 |
|                  jbird                   |        41 |        44 |        47 |        48 |        50 |        58 |       119 |     20101 |
|                    Δ                     |     -1134 |     -1229 |     -1237 |     -1255 |     -1290 |     -1470 |     -1439 |     19331 |
|              Improvement %               |        97 |        97 |        96 |        96 |        96 |        96 |        92 |     19331 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       853 |       788 |       781 |       771 |       748 |       656 |       644 |       770 |
|                  jbird                   |     26432 |     24591 |     23199 |     22607 |     21903 |     18767 |      8664 |     20101 |
|                    Δ                     |     25579 |     23803 |     22418 |     21836 |     21155 |     18111 |      8020 |     19331 |
|              Improvement %               |      2999 |      3021 |      2870 |      2832 |      2828 |      2761 |      1245 |     19331 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        55 |        79 |       104 |       118 |       127 |       128 |       770 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     20101 |
|                    Δ                     |        -1 |       -24 |       -48 |       -73 |       -87 |       -96 |       -97 |     19331 |
|              Improvement %               |         3 |        44 |        61 |        70 |        74 |        76 |        76 |     19331 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       770 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20101 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     19331 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19331 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       770 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20101 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     19331 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19331 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2971 |      2971 |      2971 |      2971 |      2971 |      2971 |      2973 |       770 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     20101 |
|                    Δ                     |     -2960 |     -2960 |     -2960 |     -2960 |     -2960 |     -2960 |     -2962 |     19331 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     19331 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       380 |       380 |       380 |       380 |       380 |       380 |       384 |       770 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     20101 |
|                    Δ                     |      -116 |      -116 |      -116 |      -116 |      -116 |      -116 |      -120 |     19331 |
|              Improvement %               |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     19331 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     30769 |     30786 |     30802 |     30818 |     30851 |     32621 |     32811 |       770 |
|                  jbird                   |       932 |       945 |       945 |       945 |       945 |       950 |      1015 |     20101 |
|                    Δ                     |    -29837 |    -29841 |    -29857 |    -29873 |    -29906 |    -31671 |    -31796 |     19331 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     19331 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       883 |       883 |       883 |       883 |       883 |       883 |       883 |       770 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     20101 |
|                    Δ                     |      -872 |      -872 |      -872 |      -872 |      -872 |      -872 |      -872 |     19331 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     19331 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     94958 |    100543 |    107007 |    110015 |    112511 |    123263 |    231209 |      8840 |
|                  jbird                   |      8708 |      9879 |      9959 |     10047 |     10215 |     12503 |     33875 |     59780 |
|                    Δ                     |    -86250 |    -90664 |    -97048 |    -99968 |   -102296 |   -110760 |   -197334 |     50940 |
|              Improvement %               |        91 |        90 |        91 |        91 |        91 |        90 |        85 |     50940 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        98 |       104 |       111 |       114 |       116 |       129 |       218 |      8840 |
|                  jbird                   |        12 |        14 |        14 |        14 |        14 |        17 |        36 |     59780 |
|                    Δ                     |       -86 |       -90 |       -97 |      -100 |      -102 |      -112 |      -182 |     50940 |
|              Improvement %               |        88 |        87 |        87 |        88 |        88 |        87 |        83 |     50940 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10531 |      9951 |      9351 |      9095 |      8895 |      8115 |      4325 |      8840 |
|                  jbird                   |    114837 |    101311 |    100479 |     99583 |     97983 |     80063 |     29520 |     59780 |
|                    Δ                     |    104306 |     91360 |     91128 |     90488 |     89088 |     71948 |     25195 |     50940 |
|              Improvement %               |       990 |       918 |       975 |       995 |      1002 |       887 |       583 |     50940 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |       168 |       316 |       460 |       544 |       595 |       602 |      8840 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     59780 |
|                    Δ                     |         0 |      -137 |      -285 |      -429 |      -513 |      -564 |      -571 |     50940 |
|              Improvement %               |         0 |        82 |        90 |        93 |        94 |        95 |        95 |     50940 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      8840 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59780 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     50940 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     50940 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      8840 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59780 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     50940 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     50940 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      8840 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     59780 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     50940 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     50940 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      8840 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     59780 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     50940 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     50940 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2546 |      2564 |      2570 |      2578 |      2589 |      2626 |      2743 |      8840 |
|                  jbird                   |       195 |       208 |       208 |       208 |       208 |       212 |       246 |     59780 |
|                    Δ                     |     -2351 |     -2356 |     -2362 |     -2370 |     -2381 |     -2414 |     -2497 |     50940 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     50940 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      8840 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     59780 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     50940 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     50940 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8611 |      8929 |      8995 |      9077 |      9150 |      9748 |      9826 |       111 |
|                  jbird                   |       720 |       788 |       795 |       802 |       812 |       841 |       889 |      1245 |
|                    Δ                     |     -7891 |     -8141 |     -8200 |     -8275 |     -8338 |     -8907 |     -8937 |      1134 |
|              Improvement %               |        92 |        91 |        91 |        91 |        91 |        91 |        91 |      1134 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8620 |      8937 |      9003 |      9085 |      9167 |      9748 |      9839 |       111 |
|                  jbird                   |       724 |       792 |       799 |       806 |       817 |       842 |       893 |      1245 |
|                    Δ                     |     -7896 |     -8145 |     -8204 |     -8279 |     -8350 |     -8906 |     -8946 |      1134 |
|              Improvement %               |        92 |        91 |        91 |        91 |        91 |        91 |        91 |      1134 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       116 |       112 |       111 |       110 |       109 |       103 |       102 |       111 |
|                  jbird                   |      1388 |      1269 |      1259 |      1248 |      1233 |      1190 |      1125 |      1245 |
|                    Δ                     |      1272 |      1157 |      1148 |      1138 |      1124 |      1087 |      1023 |      1134 |
|              Improvement %               |      1097 |      1033 |      1034 |      1035 |      1031 |      1055 |      1003 |      1134 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        57 |        80 |       103 |       116 |       125 |       125 |       111 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      1245 |
|                    Δ                     |        -1 |       -24 |       -47 |       -70 |       -83 |       -92 |       -92 |      1134 |
|              Improvement %               |         3 |        42 |        59 |        68 |        72 |        74 |        74 |      1134 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       111 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1134 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       111 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1134 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       111 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1245 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1134 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1134 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       111 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1245 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1134 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1134 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       190 |       190 |       190 |       190 |       190 |       199 |       199 |       111 |
|                  jbird                   |        16 |        16 |        17 |        17 |        17 |        17 |        17 |      1245 |
|                    Δ                     |      -174 |      -174 |      -173 |      -173 |      -173 |      -182 |      -182 |      1134 |
|              Improvement %               |        92 |        92 |        91 |        91 |        91 |        91 |        91 |      1134 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       111 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1245 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1134 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1134 |

<p>
</details>

