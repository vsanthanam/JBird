
## Comparing results between 'swiftyjson' and 'jbird'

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
|                swiftyjson                |      8871 |      9191 |      9257 |      9355 |      9519 |     10936 |     11751 |       108 |
|                  jbird                   |       922 |       965 |       987 |      1009 |      1034 |      1286 |      7604 |       987 |
|                    Δ                     |     -7949 |     -8226 |     -8270 |     -8346 |     -8485 |     -9650 |     -4147 |       879 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        88 |        35 |       879 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8870 |      9191 |      9249 |      9355 |      9519 |     10936 |     11760 |       108 |
|                  jbird                   |       923 |       967 |       989 |      1010 |      1034 |      1281 |      1428 |       987 |
|                    Δ                     |     -7947 |     -8224 |     -8260 |     -8345 |     -8485 |     -9655 |    -10332 |       879 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        88 |        88 |       879 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       113 |       109 |       108 |       107 |       105 |        91 |        85 |       108 |
|                  jbird                   |      1085 |      1037 |      1013 |       991 |       968 |       778 |       132 |       987 |
|                    Δ                     |       972 |       928 |       905 |       884 |       863 |       687 |        47 |       879 |
|              Improvement %               |       860 |       851 |       838 |       826 |       822 |       755 |        55 |       879 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        36 |        80 |       127 |       175 |       203 |       220 |       220 |       108 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       987 |
|                    Δ                     |        -3 |       -47 |       -94 |      -142 |      -170 |      -187 |      -187 |       879 |
|              Improvement %               |         8 |        59 |        74 |        81 |        84 |        85 |        85 |       879 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       108 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       987 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       879 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       879 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       108 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       987 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       879 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       879 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       108 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       987 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       879 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       879 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       108 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       987 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       879 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       879 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       258 |       258 |       258 |       258 |       258 |       263 |       264 |       108 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       987 |
|                    Δ                     |      -232 |      -232 |      -232 |      -232 |      -232 |      -237 |      -238 |       879 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       879 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       108 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       987 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       879 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       879 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8638 |      8921 |      9003 |      9191 |      9445 |     10215 |     10251 |       110 |
|                  jbird                   |       977 |      1038 |      1064 |      1086 |      1103 |      1162 |      1201 |       931 |
|                    Δ                     |     -7661 |     -7883 |     -7939 |     -8105 |     -8342 |     -9053 |     -9050 |       821 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        89 |        88 |       821 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8638 |      8921 |      9003 |      9183 |      9437 |     10207 |     10251 |       110 |
|                  jbird                   |       979 |      1040 |      1065 |      1089 |      1105 |      1163 |      1203 |       931 |
|                    Δ                     |     -7659 |     -7881 |     -7938 |     -8094 |     -8332 |     -9044 |     -9048 |       821 |
|              Improvement %               |        89 |        88 |        88 |        88 |        88 |        89 |        88 |       821 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       116 |       112 |       111 |       109 |       104 |        98 |        98 |       110 |
|                  jbird                   |      1023 |       964 |       940 |       921 |       907 |       861 |       832 |       931 |
|                    Δ                     |       907 |       852 |       829 |       812 |       803 |       763 |       734 |       821 |
|              Improvement %               |       782 |       761 |       747 |       745 |       772 |       779 |       749 |       821 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        34 |        81 |       128 |       178 |       207 |       222 |       225 |       110 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       931 |
|                    Δ                     |        -1 |       -48 |       -95 |      -145 |      -174 |      -189 |      -192 |       821 |
|              Improvement %               |         3 |        59 |        74 |        81 |        84 |        85 |        85 |       821 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       110 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       931 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |       821 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       821 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       110 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       931 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |       821 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       821 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       110 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       931 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       821 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |       821 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       110 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       931 |
|                    Δ                     |     -2013 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |     -2014 |       821 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       821 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       248 |       248 |       248 |       248 |       248 |       261 |       261 |       110 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       931 |
|                    Δ                     |      -221 |      -221 |      -221 |      -221 |      -221 |      -234 |      -233 |       821 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       821 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       110 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       931 |
|                    Δ                     |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |      4183 |       821 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       821 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2207 |      2304 |      2349 |      2388 |      2429 |      2609 |      2688 |       425 |
|                  jbird                   |       228 |       241 |       247 |       253 |       262 |       283 |       495 |      3939 |
|                    Δ                     |     -1979 |     -2063 |     -2102 |     -2135 |     -2167 |     -2326 |     -2193 |      3514 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        82 |      3514 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2209 |      2302 |      2349 |      2388 |      2431 |      2611 |      2690 |       425 |
|                  jbird                   |       230 |       242 |       249 |       255 |       264 |       284 |       497 |      3939 |
|                    Δ                     |     -1979 |     -2060 |     -2100 |     -2133 |     -2167 |     -2327 |     -2193 |      3514 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        82 |      3514 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       453 |       434 |       426 |       419 |       412 |       383 |       372 |       425 |
|                  jbird                   |      4386 |      4159 |      4053 |      3949 |      3815 |      3537 |      2022 |      3939 |
|                    Δ                     |      3933 |      3725 |      3627 |      3530 |      3403 |      3154 |      1650 |      3514 |
|              Improvement %               |       868 |       858 |       851 |       842 |       826 |       823 |       444 |      3514 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        78 |       124 |       171 |       199 |       216 |       219 |       425 |
|                  jbird                   |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      3939 |
|                    Δ                     |         0 |       -47 |       -92 |      -139 |      -167 |      -184 |      -187 |      3514 |
|              Improvement %               |         0 |        60 |        74 |        81 |        84 |        85 |        85 |      3514 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       425 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3939 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3514 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3514 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       425 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3939 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3514 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3514 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       425 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3939 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3514 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3514 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       425 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3939 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3514 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3514 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     63352 |     63439 |     63439 |     63472 |     63504 |     66814 |     66900 |       425 |
|                  jbird                   |      6437 |      6443 |      6443 |      6447 |      6455 |      6500 |      6644 |      3939 |
|                    Δ                     |    -56915 |    -56996 |    -56996 |    -57025 |    -57049 |    -60314 |    -60256 |      3514 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3514 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       425 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3939 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3514 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3514 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2258 |      2359 |      2408 |      2447 |      2482 |      2628 |      2725 |       415 |
|                  jbird                   |       248 |       264 |       270 |       276 |       281 |       305 |       434 |      3644 |
|                    Δ                     |     -2010 |     -2095 |     -2138 |     -2171 |     -2201 |     -2323 |     -2291 |      3229 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        84 |      3229 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2260 |      2357 |      2410 |      2445 |      2482 |      2630 |      2728 |       415 |
|                  jbird                   |       250 |       265 |       272 |       278 |       283 |       302 |       436 |      3644 |
|                    Δ                     |     -2010 |     -2092 |     -2138 |     -2167 |     -2199 |     -2328 |     -2292 |      3229 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        84 |      3229 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       443 |       424 |       415 |       409 |       403 |       381 |       367 |       415 |
|                  jbird                   |      4030 |      3795 |      3705 |      3629 |      3557 |      3277 |      2304 |      3644 |
|                    Δ                     |      3587 |      3371 |      3290 |      3220 |      3154 |      2896 |      1937 |      3229 |
|              Improvement %               |       810 |       795 |       793 |       787 |       783 |       760 |       528 |      3229 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        76 |       122 |       169 |       196 |       213 |       215 |       415 |
|                  jbird                   |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      3644 |
|                    Δ                     |         0 |       -45 |       -90 |      -137 |      -164 |      -181 |      -183 |      3229 |
|              Improvement %               |         0 |        59 |        74 |        81 |        84 |        85 |        85 |      3229 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       415 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3644 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |      3229 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3229 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       415 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3644 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |      3229 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3229 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       415 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3644 |
|                    Δ                     |     -2695 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |     -2697 |      3229 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      3229 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       415 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3644 |
|                    Δ                     |      -510 |      -511 |      -511 |      -511 |      -511 |      -511 |      -514 |      3229 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3229 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     65646 |     65700 |     65733 |     65765 |     65798 |     69140 |     69148 |       415 |
|                  jbird                   |      6751 |      6754 |      6758 |      6758 |      6771 |      6816 |      6949 |      3644 |
|                    Δ                     |    -58895 |    -58946 |    -58975 |    -59007 |    -59027 |    -62324 |    -62199 |      3229 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      3229 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       415 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3644 |
|                    Δ                     |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      1051 |      3229 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      3229 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4380 |      4518 |      4588 |      4665 |      4739 |      5018 |      5083 |       217 |
|                  jbird                   |       450 |       475 |       486 |       498 |       508 |       534 |       625 |      2038 |
|                    Δ                     |     -3930 |     -4043 |     -4102 |     -4167 |     -4231 |     -4484 |     -4458 |      1821 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        88 |      1821 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4385 |      4518 |      4588 |      4669 |      4739 |      5018 |      5086 |       217 |
|                  jbird                   |       451 |       477 |       488 |       499 |       509 |       532 |       627 |      2038 |
|                    Δ                     |     -3934 |     -4041 |     -4100 |     -4170 |     -4230 |     -4486 |     -4459 |      1821 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        88 |      1821 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       228 |       221 |       218 |       214 |       211 |       199 |       197 |       217 |
|                  jbird                   |      2225 |      2107 |      2059 |      2010 |      1969 |      1873 |      1600 |      2038 |
|                    Δ                     |      1997 |      1886 |      1841 |      1796 |      1758 |      1674 |      1403 |      1821 |
|              Improvement %               |       876 |       853 |       844 |       839 |       833 |       841 |       712 |      1821 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        79 |       127 |       174 |       204 |       219 |       221 |       217 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2038 |
|                    Δ                     |         0 |       -47 |       -95 |      -142 |      -172 |      -187 |      -189 |      1821 |
|              Improvement %               |         0 |        59 |        75 |        82 |        84 |        85 |        86 |      1821 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       217 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1821 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1821 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       217 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1821 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1821 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       217 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2038 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1821 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1821 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       217 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2038 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1821 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1821 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       126 |       126 |       126 |       126 |       126 |       132 |       132 |       217 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2038 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -119 |      -119 |      1821 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      1821 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       217 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2038 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1821 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1821 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4246 |      4424 |      4526 |      4723 |      4960 |      5083 |      5415 |       218 |
|                  jbird                   |       497 |       519 |       532 |       542 |       554 |       579 |       683 |      1866 |
|                    Δ                     |     -3749 |     -3905 |     -3994 |     -4181 |     -4406 |     -4504 |     -4732 |      1648 |
|              Improvement %               |        88 |        88 |        88 |        89 |        89 |        89 |        87 |      1648 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4244 |      4420 |      4530 |      4727 |      4960 |      5083 |      5413 |       218 |
|                  jbird                   |       498 |       521 |       535 |       544 |       554 |       580 |       685 |      1866 |
|                    Δ                     |     -3746 |     -3899 |     -3995 |     -4183 |     -4406 |     -4503 |     -4728 |      1648 |
|              Improvement %               |        88 |        88 |        88 |        88 |        89 |        89 |        87 |      1648 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       236 |       226 |       221 |       212 |       202 |       197 |       185 |       218 |
|                  jbird                   |      2013 |      1926 |      1878 |      1845 |      1806 |      1729 |      1464 |      1866 |
|                    Δ                     |      1777 |      1700 |      1657 |      1633 |      1604 |      1532 |      1279 |      1648 |
|              Improvement %               |       753 |       752 |       750 |       770 |       794 |       778 |       691 |      1648 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        79 |       127 |       176 |       204 |       219 |       222 |       218 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1866 |
|                    Δ                     |         0 |       -47 |       -95 |      -144 |      -172 |      -187 |      -190 |      1648 |
|              Improvement %               |         0 |        59 |        75 |        82 |        84 |        85 |        86 |      1648 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1866 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      1648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1648 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1866 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      1648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1648 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       218 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1866 |
|                    Δ                     |     -5335 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |     -5337 |      1648 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1648 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       218 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1866 |
|                    Δ                     |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |     -1011 |      1648 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      1648 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       123 |       123 |       123 |       123 |       123 |       130 |       130 |       218 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1866 |
|                    Δ                     |      -110 |      -110 |      -110 |      -110 |      -109 |      -116 |      -116 |      1648 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      1648 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       218 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1866 |
|                    Δ                     |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      2095 |      1648 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |      1648 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44313 |     44564 |     44761 |     45056 |     45351 |     45463 |     45463 |        23 |
|                  jbird                   |      4583 |      4780 |      4850 |      4932 |      4985 |      5095 |      5175 |       206 |
|                    Δ                     |    -39730 |    -39784 |    -39911 |    -40124 |    -40366 |    -40368 |    -40288 |       183 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        89 |       183 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44294 |     44532 |     44728 |     45056 |     45318 |     45440 |     45440 |        23 |
|                  jbird                   |      4580 |      4788 |      4850 |      4932 |      4989 |      5087 |      5181 |       206 |
|                    Δ                     |    -39714 |    -39744 |    -39878 |    -40124 |    -40329 |    -40353 |    -40259 |       183 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        89 |        89 |       183 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        22 |        22 |        22 |        22 |        22 |        22 |        23 |
|                  jbird                   |       218 |       209 |       206 |       203 |       201 |       196 |       193 |       206 |
|                    Δ                     |       195 |       187 |       184 |       181 |       179 |       174 |       171 |       183 |
|              Improvement %               |       848 |       850 |       836 |       823 |       814 |       791 |       777 |       183 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       153 |       205 |       231 |       248 |       248 |        23 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       206 |
|                    Δ                     |       -13 |       -56 |      -108 |      -160 |      -186 |      -203 |      -203 |       183 |
|              Improvement %               |        23 |        55 |        71 |        78 |        81 |        82 |        82 |       183 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       183 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        23 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       183 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       206 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       183 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       183 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        23 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       206 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       183 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       183 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1238 |      1238 |      1238 |      1239 |      1239 |      1240 |      1240 |        23 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       206 |
|                    Δ                     |     -1110 |     -1110 |     -1110 |     -1111 |     -1111 |     -1111 |     -1110 |       183 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |       183 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        23 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       206 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       183 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       183 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44810 |     45253 |     46399 |     47055 |     49381 |     54609 |     54609 |        22 |
|                  jbird                   |      4870 |      5128 |      5202 |      5284 |      5349 |      5538 |      5598 |       192 |
|                    Δ                     |    -39940 |    -40125 |    -41197 |    -41771 |    -44032 |    -49071 |    -49011 |       170 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |       170 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     44797 |     45220 |     46399 |     47055 |     48923 |     52677 |     52677 |        22 |
|                  jbird                   |      4872 |      5128 |      5206 |      5284 |      5349 |      5530 |      5593 |       192 |
|                    Δ                     |    -39925 |    -40092 |    -41193 |    -41771 |    -43574 |    -47147 |    -47084 |       170 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        89 |       170 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        22 |        21 |        20 |        18 |        18 |        22 |
|                  jbird                   |       205 |       195 |       192 |       189 |       187 |       181 |       179 |       192 |
|                    Δ                     |       183 |       173 |       170 |       168 |       167 |       163 |       161 |       170 |
|              Improvement %               |       832 |       786 |       773 |       800 |       835 |       906 |       894 |       170 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |       101 |       144 |       196 |       222 |       240 |       240 |        22 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       192 |
|                    Δ                     |       -13 |       -56 |       -99 |      -151 |      -177 |      -195 |      -195 |       170 |
|              Improvement %               |        23 |        55 |        69 |        77 |        80 |        81 |        81 |       170 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |       170 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |       170 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       170 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       105 |       105 |       105 |       105 |       105 |       105 |       105 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       192 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       -52 |       170 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       170 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |        22 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       192 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       170 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       170 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1232 |      1233 |      1233 |      1234 |      1235 |      1237 |      1237 |        22 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       192 |
|                    Δ                     |     -1097 |     -1098 |     -1098 |     -1099 |     -1100 |     -1101 |     -1101 |       170 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |       170 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        22 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       192 |
|                    Δ                     |        21 |        21 |        21 |        21 |        21 |        21 |        21 |       170 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       170 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       545 |       582 |       595 |       611 |       631 |       858 |      1314 |      1645 |
|                  jbird                   |        58 |        61 |        63 |        64 |        66 |        81 |       119 |     15072 |
|                    Δ                     |      -487 |      -521 |      -532 |      -547 |      -565 |      -777 |     -1195 |     13427 |
|              Improvement %               |        89 |        90 |        89 |        90 |        90 |        91 |        91 |     13427 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       547 |       583 |       596 |       612 |       631 |       817 |      1186 |      1645 |
|                  jbird                   |        60 |        62 |        64 |        66 |        68 |        80 |       121 |     15072 |
|                    Δ                     |      -487 |      -521 |      -532 |      -546 |      -563 |      -737 |     -1065 |     13427 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        90 |        90 |     13427 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1834 |      1721 |      1682 |      1637 |      1586 |      1166 |       761 |      1645 |
|                  jbird                   |     17241 |     16511 |     15983 |     15615 |     15159 |     12383 |      8400 |     15072 |
|                    Δ                     |     15407 |     14790 |     14301 |     13978 |     13573 |     11217 |      7639 |     13427 |
|              Improvement %               |       840 |       859 |       850 |       854 |       856 |       962 |      1004 |     13427 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        78 |       125 |       175 |       203 |       220 |       222 |      1645 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15072 |
|                    Δ                     |         0 |       -47 |       -94 |      -144 |      -172 |      -189 |      -191 |     13427 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |     13427 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1645 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15072 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     13427 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13427 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1645 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15072 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     13427 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13427 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1645 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15072 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     13427 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     13427 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1645 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15072 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     13427 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     13427 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15684 |     15712 |     15729 |     15745 |     15778 |     16572 |     16617 |      1645 |
|                  jbird                   |      1628 |      1629 |      1632 |      1633 |      1633 |      1651 |      1688 |     15072 |
|                    Δ                     |    -14056 |    -14083 |    -14097 |    -14112 |    -14145 |    -14921 |    -14929 |     13427 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     13427 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1645 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15072 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     13427 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     13427 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       540 |       582 |       598 |       609 |       626 |       699 |       824 |      1658 |
|                  jbird                   |        63 |        66 |        69 |        70 |        73 |        87 |       109 |     13734 |
|                    Δ                     |      -477 |      -516 |      -529 |      -539 |      -553 |      -612 |      -715 |     12076 |
|              Improvement %               |        88 |        89 |        88 |        89 |        88 |        88 |        87 |     12076 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       542 |       584 |       600 |       611 |       626 |       701 |       818 |      1658 |
|                  jbird                   |        65 |        68 |        71 |        72 |        75 |        87 |       105 |     13734 |
|                    Δ                     |      -477 |      -516 |      -529 |      -539 |      -551 |      -614 |      -713 |     12076 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        87 |     12076 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1853 |      1719 |      1674 |      1641 |      1599 |      1430 |      1213 |      1658 |
|                  jbird                   |     15894 |     15079 |     14575 |     14215 |     13639 |     11567 |      9174 |     13734 |
|                    Δ                     |     14041 |     13360 |     12901 |     12574 |     12040 |     10137 |      7961 |     12076 |
|              Improvement %               |       758 |       777 |       771 |       766 |       753 |       709 |       656 |     12076 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        78 |       126 |       175 |       204 |       222 |       224 |      1658 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13734 |
|                    Δ                     |         0 |       -47 |       -95 |      -144 |      -173 |      -191 |      -193 |     12076 |
|              Improvement %               |         0 |        60 |        75 |        82 |        85 |        86 |        86 |     12076 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1658 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13734 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     12076 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12076 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1658 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13734 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     12076 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12076 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1658 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13734 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     12076 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     12076 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1658 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13734 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -138 |     12076 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        46 |     12076 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15808 |     15843 |     15852 |     15868 |     15892 |     16278 |     16758 |      1658 |
|                  jbird                   |      1707 |      1708 |      1711 |      1712 |      1712 |      1730 |      1782 |     13734 |
|                    Δ                     |    -14101 |    -14135 |    -14141 |    -14156 |    -14180 |    -14548 |    -14976 |     12076 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     12076 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1658 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13734 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     12076 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     12076 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2222 |      2423 |      2486 |      2560 |      2605 |      2722 |      2835 |       401 |
|                  jbird                   |        58 |        64 |        68 |        70 |        73 |        85 |       130 |     14010 |
|                    Δ                     |     -2164 |     -2359 |     -2418 |     -2490 |     -2532 |     -2637 |     -2705 |     13609 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        95 |     13609 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2224 |      2423 |      2484 |      2564 |      2607 |      2722 |      2835 |       401 |
|                  jbird                   |        61 |        66 |        69 |        72 |        75 |        86 |       132 |     14010 |
|                    Δ                     |     -2163 |     -2357 |     -2415 |     -2492 |     -2532 |     -2636 |     -2703 |     13609 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        95 |     13609 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       450 |       413 |       402 |       391 |       384 |       368 |       353 |       401 |
|                  jbird                   |     17131 |     15535 |     14831 |     14199 |     13703 |     11735 |      7717 |     14010 |
|                    Δ                     |     16681 |     15122 |     14429 |     13808 |     13319 |     11367 |      7364 |     13609 |
|              Improvement %               |      3707 |      3662 |      3589 |      3531 |      3468 |      3089 |      2086 |     13609 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        39 |        48 |        56 |        61 |        64 |        64 |       401 |
|                  jbird                   |        30 |        32 |        32 |        32 |        32 |        32 |        32 |     14010 |
|                    Δ                     |         0 |        -7 |       -16 |       -24 |       -29 |       -32 |       -32 |     13609 |
|              Improvement %               |         0 |        18 |        33 |        43 |        48 |        50 |        50 |     13609 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       401 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14010 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     13609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13609 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       401 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14010 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     13609 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13609 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       401 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14010 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -6 |     13609 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        32 |     13609 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       401 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14010 |
|                    Δ                     |        37 |        37 |        37 |        37 |        37 |        37 |        33 |     13609 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -3 |     13609 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     76097 |     76153 |     76153 |     76218 |     76218 |     81002 |     81280 |       401 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1955 |      1971 |      2205 |     14010 |
|                    Δ                     |    -74142 |    -74198 |    -74198 |    -74263 |    -74263 |    -79031 |    -79075 |     13609 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        98 |        97 |     13609 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       401 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14010 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     13609 |
|              Improvement %               |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13609 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57068 |     57639 |     57803 |     58130 |     61440 |     63832 |     63832 |        18 |
|                  jbird                   |      3329 |      3535 |      3600 |      3680 |      3758 |      3865 |      3885 |       277 |
|                    Δ                     |    -53739 |    -54104 |    -54203 |    -54450 |    -57682 |    -59967 |    -59947 |       259 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       259 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57034 |     57639 |     57770 |     58163 |     61440 |     63826 |     63826 |        18 |
|                  jbird                   |      3331 |      3535 |      3602 |      3682 |      3760 |      3871 |      3887 |       277 |
|                    Δ                     |    -53703 |    -54104 |    -54168 |    -54481 |    -57680 |    -59955 |    -59939 |       259 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       259 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        18 |        17 |        17 |        17 |        16 |        16 |        16 |        18 |
|                  jbird                   |       300 |       283 |       278 |       272 |       266 |       259 |       257 |       277 |
|                    Δ                     |       282 |       266 |       261 |       255 |       250 |       243 |       241 |       259 |
|              Improvement %               |      1567 |      1565 |      1535 |      1500 |      1562 |      1519 |      1506 |       259 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        56 |        91 |       126 |       168 |       194 |       202 |       202 |        18 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       277 |
|                    Δ                     |       -20 |       -53 |       -88 |      -130 |      -156 |      -164 |      -164 |       259 |
|              Improvement %               |        36 |        58 |        70 |        77 |        80 |        81 |        81 |       259 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       277 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       259 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       259 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        18 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       277 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       259 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       259 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       277 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       259 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       259 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        18 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       277 |
|                    Δ                     |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |    -14583 |       259 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |       259 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1730 |      1731 |      1731 |      1731 |      1732 |      1732 |      1732 |        18 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       277 |
|                    Δ                     |     -1614 |     -1615 |     -1615 |     -1614 |     -1615 |     -1615 |     -1615 |       259 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |       259 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        18 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       277 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       259 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       259 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       114 |       119 |       133 |       139 |       148 |       168 |       200 |      7398 |
|                  jbird                   |        20 |        21 |        21 |        22 |        22 |        29 |        74 |     40162 |
|                    Δ                     |       -94 |       -98 |      -112 |      -117 |      -126 |      -139 |      -126 |     32764 |
|              Improvement %               |        82 |        82 |        84 |        84 |        85 |        83 |        63 |     32764 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       116 |       121 |       135 |       141 |       149 |       170 |       198 |      7398 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        32 |        76 |     40162 |
|                    Δ                     |       -94 |       -99 |      -112 |      -117 |      -125 |      -138 |      -122 |     32764 |
|              Improvement %               |        81 |        82 |        83 |        83 |        84 |        81 |        62 |     32764 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8756 |      8407 |      7547 |      7195 |      6779 |      5943 |      5013 |      7398 |
|                  jbird                   |     50105 |     48799 |     46975 |     46079 |     45311 |     34559 |     13468 |     40162 |
|                    Δ                     |     41349 |     40392 |     39428 |     38884 |     38532 |     28616 |      8455 |     32764 |
|              Improvement %               |       472 |       480 |       522 |       540 |       568 |       482 |       169 |     32764 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        44 |        57 |        71 |        79 |        84 |        85 |      7398 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40162 |
|                    Δ                     |         0 |       -13 |       -26 |       -40 |       -48 |       -53 |       -54 |     32764 |
|              Improvement %               |         0 |        30 |        46 |        56 |        61 |        63 |        64 |     32764 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      7398 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40162 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     32764 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32764 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      7398 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40162 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     32764 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     32764 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      7398 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40162 |
|                    Δ                     |      -286 |      -286 |      -286 |      -286 |      -286 |      -286 |      -289 |     32764 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     32764 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      7398 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40162 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     32764 |
|              Improvement %               |         2 |         2 |         2 |         2 |         2 |         2 |         7 |     32764 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3028 |      3029 |      3035 |      3037 |      3041 |      3156 |      3212 |      7398 |
|                  jbird                   |       556 |       557 |       557 |       558 |       558 |       567 |       603 |     40162 |
|                    Δ                     |     -2472 |     -2472 |     -2478 |     -2479 |     -2483 |     -2589 |     -2609 |     32764 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        81 |     32764 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      7398 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40162 |
|                    Δ                     |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |      -134 |     32764 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |     32764 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1389 |      1484 |      1528 |      1565 |      1617 |      1758 |      1823 |       652 |
|                  jbird                   |        52 |        55 |        56 |        58 |        60 |        70 |       113 |     16597 |
|                    Δ                     |     -1337 |     -1429 |     -1472 |     -1507 |     -1557 |     -1688 |     -1710 |     15945 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        94 |     15945 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1390 |      1486 |      1528 |      1566 |      1619 |      1760 |      1825 |       652 |
|                  jbird                   |        53 |        57 |        58 |        59 |        61 |        71 |       116 |     16597 |
|                    Δ                     |     -1337 |     -1429 |     -1470 |     -1507 |     -1558 |     -1689 |     -1709 |     15945 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        94 |     15945 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       720 |       674 |       655 |       639 |       619 |       569 |       549 |       652 |
|                  jbird                   |     19386 |     18063 |     17743 |     17311 |     16815 |     14247 |      8856 |     16597 |
|                    Δ                     |     18666 |     17389 |     17088 |     16672 |     16196 |     13678 |      8307 |     15945 |
|              Improvement %               |      2592 |      2580 |      2609 |      2609 |      2616 |      2404 |      1513 |     15945 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        45 |        59 |        74 |        83 |        87 |        88 |       652 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16597 |
|                    Δ                     |         0 |       -14 |       -28 |       -43 |       -52 |       -56 |       -57 |     15945 |
|              Improvement %               |         0 |        31 |        47 |        58 |        63 |        64 |        65 |     15945 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       652 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16597 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     15945 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15945 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       652 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16597 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     15945 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15945 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       652 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16597 |
|                    Δ                     |      -804 |      -804 |      -804 |      -804 |      -804 |      -804 |      -806 |     15945 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     15945 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       652 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16597 |
|                    Δ                     |       -44 |       -44 |       -44 |       -44 |       -44 |       -44 |       -48 |     15945 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     15945 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     46582 |     46629 |     46629 |     46662 |     46694 |     49578 |     49732 |       652 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1755 |     16597 |
|                    Δ                     |    -45020 |    -45066 |    -45066 |    -45099 |    -45131 |    -48000 |    -47977 |     15945 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        96 |     15945 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       652 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16597 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     15945 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     15945 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1009 |      1071 |      1098 |      1122 |      1148 |      1276 |      1349 |       904 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        93 |     26604 |
|                    Δ                     |      -977 |     -1038 |     -1064 |     -1087 |     -1112 |     -1230 |     -1256 |     25700 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     25700 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1011 |      1072 |      1099 |      1124 |      1149 |      1279 |      1351 |       904 |
|                  jbird                   |        34 |        35 |        36 |        36 |        38 |        48 |        96 |     26604 |
|                    Δ                     |      -977 |     -1037 |     -1063 |     -1088 |     -1111 |     -1231 |     -1255 |     25700 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |        93 |     25700 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       991 |       934 |       911 |       891 |       871 |       784 |       741 |       904 |
|                  jbird                   |     31291 |     30159 |     29455 |     28959 |     27919 |     21615 |     10748 |     26604 |
|                    Δ                     |     30300 |     29225 |     28544 |     28068 |     27048 |     20831 |     10007 |     25700 |
|              Improvement %               |      3058 |      3129 |      3133 |      3150 |      3105 |      2657 |      1350 |     25700 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |        59 |        88 |       117 |       133 |       145 |       145 |       904 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26604 |
|                    Δ                     |         0 |       -28 |       -57 |       -86 |      -102 |      -114 |      -114 |     25700 |
|              Improvement %               |         0 |        47 |        65 |        74 |        77 |        79 |        79 |     25700 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       904 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26604 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     25700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25700 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       904 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26604 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     25700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25700 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       904 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26604 |
|                    Δ                     |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2670 |     -2672 |     25700 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     25700 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       904 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26604 |
|                    Δ                     |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |      -108 |     25700 |
|              Improvement %               |        28 |        28 |        28 |        28 |        28 |        28 |        29 |     25700 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     29863 |     29884 |     29901 |     29917 |     29950 |     31703 |     31915 |       904 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       953 |      1018 |     26604 |
|                    Δ                     |    -28916 |    -28937 |    -28953 |    -28969 |    -29002 |    -30750 |    -30897 |     25700 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     25700 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       904 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26604 |
|                    Δ                     |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |      -582 |     25700 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     25700 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     89458 |     94655 |     97087 |    100543 |    104703 |    123967 |    155083 |      9782 |
|                  jbird                   |      7458 |      7711 |      7959 |      8215 |      8423 |     10215 |     42167 |     87837 |
|                    Δ                     |    -82000 |    -86944 |    -89128 |    -92328 |    -96280 |   -113752 |   -112916 |     78055 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        73 |     78055 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     91250 |     96447 |     98943 |    102399 |    106751 |    121919 |    156917 |      9782 |
|                  jbird                   |      9001 |      9335 |      9631 |      9919 |     10167 |     12543 |     43750 |     87837 |
|                    Δ                     |    -82249 |    -87112 |    -89312 |    -92480 |    -96584 |   -109376 |   -113167 |     78055 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        72 |     78055 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        11 |        10 |        10 |        10 |         8 |         6 |      9782 |
|                  jbird                   |       134 |       130 |       126 |       122 |       119 |        98 |        24 |     87837 |
|                    Δ                     |       123 |       119 |       116 |       112 |       109 |        90 |        18 |     78055 |
|              Improvement %               |      1118 |      1082 |      1160 |      1120 |      1090 |      1125 |       300 |     78055 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        30 |       182 |       342 |       500 |       594 |       657 |       657 |      9782 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     87837 |
|                    Δ                     |         0 |      -151 |      -311 |      -469 |      -563 |      -626 |      -626 |     78055 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |     78055 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      9782 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87837 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     78055 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78055 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      9782 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87837 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     78055 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78055 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      9782 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87837 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -12 |     78055 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        13 |     78055 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      9782 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     87837 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       -10 |     78055 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        13 |     78055 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2548 |      2566 |      2572 |      2580 |      2591 |      2638 |      2795 |      9782 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       238 |     87837 |
|                    Δ                     |     -2343 |     -2361 |     -2367 |     -2375 |     -2386 |     -2428 |     -2557 |     78055 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |     78055 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      9782 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87837 |
|                    Δ                     |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     78055 |
|              Improvement %               |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |      -888 |     78055 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7612 |      7840 |      7934 |      8061 |      8200 |      8815 |      8974 |       126 |
|                  jbird                   |       629 |       651 |       667 |       678 |       694 |       732 |       834 |      1490 |
|                    Δ                     |     -6983 |     -7189 |     -7267 |     -7383 |     -7506 |     -8083 |     -8140 |      1364 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1364 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7619 |      7840 |      7934 |      8065 |      8196 |      8815 |      8986 |       126 |
|                  jbird                   |       631 |       653 |       668 |       680 |       694 |       737 |       832 |      1490 |
|                    Δ                     |     -6988 |     -7187 |     -7266 |     -7385 |     -7502 |     -8078 |     -8154 |      1364 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        91 |      1364 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       131 |       128 |       126 |       124 |       122 |       114 |       111 |       126 |
|                  jbird                   |      1590 |      1536 |      1501 |      1474 |      1441 |      1366 |      1199 |      1490 |
|                    Δ                     |      1459 |      1408 |      1375 |      1350 |      1319 |      1252 |      1088 |      1364 |
|              Improvement %               |      1114 |      1100 |      1091 |      1089 |      1081 |      1098 |       980 |      1364 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        60 |        85 |       112 |       127 |       137 |       137 |       126 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1490 |
|                    Δ                     |        -1 |       -28 |       -53 |       -79 |       -94 |      -104 |      -104 |      1364 |
|              Improvement %               |         3 |        47 |        62 |        71 |        74 |        76 |        76 |      1364 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       126 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1490 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      1364 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1364 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       126 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1490 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      1364 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1364 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       126 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1490 |
|                    Δ                     |     -5727 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |     -5728 |      1364 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      1364 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       126 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1490 |
|                    Δ                     |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |     -1841 |      1364 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1364 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       193 |       193 |       193 |       194 |       194 |       203 |       203 |       126 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1490 |
|                    Δ                     |      -177 |      -177 |      -177 |      -178 |      -178 |      -186 |      -186 |      1364 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      1364 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       126 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1490 |
|                    Δ                     |       406 |       406 |       406 |       406 |       406 |       406 |       406 |      1364 |
|              Improvement %               |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |      1364 |

<p>
</details>

