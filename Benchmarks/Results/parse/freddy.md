
## Comparing results between 'freddy' and 'jbird'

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
|                  freddy                  |      2995 |      3131 |      3160 |      3197 |      3260 |      4686 |      5192 |       311 |
|                  jbird                   |       885 |       911 |       930 |       956 |       996 |      1312 |      1527 |      1052 |
|                    Δ                     |     -2110 |     -2220 |     -2230 |     -2241 |     -2264 |     -3374 |     -3665 |       741 |
|              Improvement %               |        70 |        71 |        71 |        70 |        69 |        72 |        71 |       741 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2997 |      3133 |      3158 |      3191 |      3262 |      4690 |      5196 |       311 |
|                  jbird                   |       887 |       913 |       932 |       957 |       997 |      1315 |      1532 |      1052 |
|                    Δ                     |     -2110 |     -2220 |     -2226 |     -2234 |     -2265 |     -3375 |     -3664 |       741 |
|              Improvement %               |        70 |        71 |        70 |        70 |        69 |        72 |        71 |       741 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       334 |       320 |       317 |       313 |       307 |       213 |       193 |       311 |
|                  jbird                   |      1130 |      1097 |      1075 |      1046 |      1004 |       763 |       655 |      1052 |
|                    Δ                     |       796 |       777 |       758 |       733 |       697 |       550 |       462 |       741 |
|              Improvement %               |       238 |       243 |       239 |       234 |       227 |       258 |       239 |       741 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       311 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1052 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       311 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       311 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1052 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       311 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1052 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       311 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1052 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       741 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       741 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       311 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1052 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       741 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       741 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       311 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1052 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       741 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3076 |      3164 |      3187 |      3219 |      3308 |      3770 |      4278 |       311 |
|                  jbird                   |       967 |       987 |      1001 |      1025 |      1055 |      1118 |      1146 |       985 |
|                    Δ                     |     -2109 |     -2177 |     -2186 |     -2194 |     -2253 |     -2652 |     -3132 |       674 |
|              Improvement %               |        69 |        69 |        69 |        68 |        68 |        70 |        73 |       674 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3084 |      3164 |      3187 |      3219 |      3310 |      3734 |      3891 |       311 |
|                  jbird                   |       969 |       989 |      1004 |      1024 |      1057 |      1123 |      1148 |       985 |
|                    Δ                     |     -2115 |     -2175 |     -2183 |     -2195 |     -2253 |     -2611 |     -2743 |       674 |
|              Improvement %               |        69 |        69 |        68 |        68 |        68 |        70 |        70 |       674 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       325 |       316 |       314 |       311 |       302 |       265 |       234 |       311 |
|                  jbird                   |      1034 |      1013 |       999 |       976 |       949 |       894 |       872 |       985 |
|                    Δ                     |       709 |       697 |       685 |       665 |       647 |       629 |       638 |       674 |
|              Improvement %               |       218 |       221 |       218 |       214 |       214 |       237 |       273 |       674 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       311 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       311 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       311 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       311 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       311 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       985 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       674 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       674 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        67 |        67 |        67 |       311 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       985 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       -39 |       674 |
|              Improvement %               |        59 |        59 |        59 |        59 |        60 |        60 |        58 |       674 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       311 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       674 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       701 |       786 |       793 |       807 |       828 |       884 |      7280 |      1237 |
|                  jbird                   |       229 |       233 |       235 |       238 |       246 |       268 |       411 |      4127 |
|                    Δ                     |      -472 |      -553 |      -558 |      -569 |      -582 |      -616 |     -6869 |      2890 |
|              Improvement %               |        67 |        70 |        70 |        71 |        70 |        70 |        94 |      2890 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       702 |       787 |       795 |       808 |       827 |       886 |      1022 |      1237 |
|                  jbird                   |       230 |       235 |       237 |       240 |       248 |       265 |       413 |      4127 |
|                    Δ                     |      -472 |      -552 |      -558 |      -568 |      -579 |      -621 |      -609 |      2890 |
|              Improvement %               |        67 |        70 |        70 |        70 |        70 |        70 |        60 |      2890 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1427 |      1273 |      1261 |      1239 |      1208 |      1132 |       137 |      1237 |
|                  jbird                   |      4372 |      4291 |      4259 |      4199 |      4071 |      3735 |      2434 |      4127 |
|                    Δ                     |      2945 |      3018 |      2998 |      2960 |      2863 |      2603 |      2297 |      2890 |
|              Improvement %               |       206 |       237 |       238 |       239 |       237 |       230 |      1677 |      2890 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1237 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4127 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2890 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4127 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2890 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4127 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2890 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1237 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4127 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2890 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1237 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4127 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2890 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2890 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16322 |     16327 |     16327 |     16343 |     16376 |     16482 |     16558 |      1237 |
|                  jbird                   |      6443 |      6443 |      6447 |      6447 |      6455 |      6500 |      6627 |      4127 |
|                    Δ                     |     -9879 |     -9884 |     -9880 |     -9896 |     -9921 |     -9982 |     -9931 |      2890 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |      2890 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1237 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4127 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2890 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2890 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       777 |       793 |       799 |       813 |       831 |       914 |      1021 |      1233 |
|                  jbird                   |       245 |       252 |       255 |       261 |       268 |       287 |       312 |      3828 |
|                    Δ                     |      -532 |      -541 |      -544 |      -552 |      -563 |      -627 |      -709 |      2595 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        69 |        69 |      2595 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       778 |       795 |       801 |       814 |       831 |       915 |      1020 |      1233 |
|                  jbird                   |       247 |       254 |       257 |       263 |       270 |       285 |       315 |      3828 |
|                    Δ                     |      -531 |      -541 |      -544 |      -551 |      -561 |      -630 |      -705 |      2595 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        69 |        69 |      2595 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1288 |      1261 |      1251 |      1231 |      1203 |      1095 |       979 |      1233 |
|                  jbird                   |      4077 |      3965 |      3921 |      3833 |      3741 |      3481 |      3207 |      3828 |
|                    Δ                     |      2789 |      2704 |      2670 |      2602 |      2538 |      2386 |      2228 |      2595 |
|              Improvement %               |       217 |       214 |       213 |       211 |       211 |       218 |       228 |      2595 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1233 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3828 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2595 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2595 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1233 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3828 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2595 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2595 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1233 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3828 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2595 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2595 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1233 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3828 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2595 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2595 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1233 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3828 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2595 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2595 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16593 |     16597 |     16597 |     16613 |     16646 |     16810 |     16870 |      1233 |
|                  jbird                   |      6756 |      6758 |      6758 |      6762 |      6775 |      6820 |      6939 |      3828 |
|                    Δ                     |     -9837 |     -9839 |     -9839 |     -9851 |     -9871 |     -9990 |     -9931 |      2595 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2595 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1233 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3828 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2595 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2595 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1533 |      1564 |      1578 |      1601 |      1627 |      1846 |      1979 |       627 |
|                  jbird                   |       451 |       462 |       469 |       478 |       493 |       521 |       584 |      2097 |
|                    Δ                     |     -1082 |     -1102 |     -1109 |     -1123 |     -1134 |     -1325 |     -1395 |      1470 |
|              Improvement %               |        71 |        70 |        70 |        70 |        70 |        72 |        70 |      1470 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1535 |      1566 |      1580 |      1601 |      1624 |      1848 |      1972 |       627 |
|                  jbird                   |       453 |       464 |       471 |       481 |       493 |       522 |       581 |      2097 |
|                    Δ                     |     -1082 |     -1102 |     -1109 |     -1120 |     -1131 |     -1326 |     -1391 |      1470 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        72 |        71 |      1470 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       652 |       640 |       634 |       625 |       615 |       542 |       505 |       627 |
|                  jbird                   |      2215 |      2165 |      2133 |      2091 |      2029 |      1919 |      1711 |      2097 |
|                    Δ                     |      1563 |      1525 |      1499 |      1466 |      1414 |      1377 |      1206 |      1470 |
|              Improvement %               |       240 |       238 |       236 |       235 |       230 |       254 |       239 |      1470 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       627 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2097 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1470 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1470 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       627 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1470 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1470 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       627 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1470 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1470 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       627 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2097 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1470 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1470 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       627 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2097 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1470 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1470 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       627 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2097 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1470 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      1470 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       627 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2097 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1470 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1470 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1562 |      1584 |      1598 |      1621 |      1655 |      1891 |      2016 |       619 |
|                  jbird                   |       490 |       503 |       509 |       519 |       538 |       573 |       686 |      1930 |
|                    Δ                     |     -1072 |     -1081 |     -1089 |     -1102 |     -1117 |     -1318 |     -1330 |      1311 |
|              Improvement %               |        69 |        68 |        68 |        68 |        67 |        70 |        66 |      1311 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1564 |      1586 |      1601 |      1621 |      1657 |      1886 |      2014 |       619 |
|                  jbird                   |       492 |       505 |       511 |       521 |       538 |       575 |       688 |      1930 |
|                    Δ                     |     -1072 |     -1081 |     -1090 |     -1100 |     -1119 |     -1311 |     -1326 |      1311 |
|              Improvement %               |        69 |        68 |        68 |        68 |        68 |        70 |        66 |      1311 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       640 |       632 |       626 |       617 |       604 |       529 |       496 |       619 |
|                  jbird                   |      2039 |      1989 |      1964 |      1928 |      1859 |      1745 |      1458 |      1930 |
|                    Δ                     |      1399 |      1357 |      1338 |      1311 |      1255 |      1216 |       962 |      1311 |
|              Improvement %               |       219 |       215 |       214 |       212 |       208 |       230 |       194 |      1311 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       619 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1930 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1311 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1311 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       619 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1930 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1311 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1311 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       619 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1930 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1311 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1311 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       619 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1930 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1311 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1311 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       619 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1930 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1311 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1311 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       619 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1930 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -19 |       -20 |       -20 |      1311 |
|              Improvement %               |        61 |        61 |        61 |        61 |        58 |        59 |        59 |      1311 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       619 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1930 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1311 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1311 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15601 |     15761 |     15819 |     15925 |     17793 |     18246 |     18246 |        63 |
|                  jbird                   |      4509 |      4657 |      4702 |      4760 |      4854 |      5001 |      5598 |       212 |
|                    Δ                     |    -11092 |    -11104 |    -11117 |    -11165 |    -12939 |    -13245 |    -12648 |       149 |
|              Improvement %               |        71 |        70 |        70 |        70 |        73 |        73 |        69 |       149 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15599 |     15761 |     15811 |     15925 |     17793 |     18249 |     18249 |        63 |
|                  jbird                   |      4510 |      4657 |      4702 |      4764 |      4850 |      5009 |      5590 |       212 |
|                    Δ                     |    -11089 |    -11104 |    -11109 |    -11161 |    -12943 |    -13240 |    -12659 |       149 |
|              Improvement %               |        71 |        70 |        70 |        70 |        73 |        73 |        69 |       149 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        64 |        63 |        63 |        63 |        56 |        55 |        55 |        63 |
|                  jbird                   |       222 |       215 |       213 |       210 |       206 |       200 |       179 |       212 |
|                    Δ                     |       158 |       152 |       150 |       147 |       150 |       145 |       124 |       149 |
|              Improvement %               |       247 |       241 |       238 |       233 |       268 |       264 |       225 |       149 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        63 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        63 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       212 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       149 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       149 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       326 |       327 |       327 |       327 |       327 |       329 |       329 |        63 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       212 |
|                    Δ                     |      -198 |      -199 |      -199 |      -199 |      -199 |      -200 |      -199 |       149 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |       149 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15746 |     15852 |     15950 |     16204 |     18203 |     18515 |     18515 |        62 |
|                  jbird                   |      4885 |      4997 |      5054 |      5112 |      5235 |      5415 |      5491 |       197 |
|                    Δ                     |    -10861 |    -10855 |    -10896 |    -11092 |    -12968 |    -13100 |    -13024 |       135 |
|              Improvement %               |        69 |        68 |        68 |        68 |        71 |        71 |        70 |       135 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15748 |     15843 |     15942 |     16196 |     18203 |     18507 |     18507 |        62 |
|                  jbird                   |      4892 |      4993 |      5054 |      5112 |      5235 |      5427 |      5494 |       197 |
|                    Δ                     |    -10856 |    -10850 |    -10888 |    -11084 |    -12968 |    -13080 |    -13013 |       135 |
|              Improvement %               |        69 |        68 |        68 |        68 |        71 |        71 |        70 |       135 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        64 |        63 |        63 |        62 |        55 |        54 |        54 |        62 |
|                  jbird                   |       205 |       200 |       198 |       196 |       191 |       185 |       182 |       197 |
|                    Δ                     |       141 |       137 |       135 |       134 |       136 |       131 |       128 |       135 |
|              Improvement %               |       220 |       217 |       214 |       216 |       247 |       243 |       237 |       135 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        62 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        62 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       197 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       135 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       135 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       332 |       332 |       332 |       332 |       332 |       334 |       334 |        62 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       197 |
|                    Δ                     |      -197 |      -197 |      -197 |      -197 |      -197 |      -198 |      -198 |       135 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       135 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       175 |       196 |       197 |       200 |       208 |       228 |       329 |      4919 |
|                  jbird                   |        59 |        60 |        61 |        61 |        65 |        79 |       632 |     15303 |
|                    Δ                     |      -116 |      -136 |      -136 |      -139 |      -143 |      -149 |       303 |     10384 |
|              Improvement %               |        66 |        69 |        69 |        70 |        69 |        65 |       -92 |     10384 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       177 |       197 |       199 |       202 |       211 |       228 |       331 |      4919 |
|                  jbird                   |        61 |        62 |        62 |        63 |        67 |        79 |       178 |     15303 |
|                    Δ                     |      -116 |      -135 |      -137 |      -139 |      -144 |      -149 |      -153 |     10384 |
|              Improvement %               |        66 |        69 |        69 |        69 |        68 |        65 |        46 |     10384 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5720 |      5115 |      5071 |      4991 |      4803 |      4383 |      3036 |      4919 |
|                  jbird                   |     16997 |     16639 |     16511 |     16311 |     15431 |     12607 |      1582 |     15303 |
|                    Δ                     |     11277 |     11524 |     11440 |     11320 |     10628 |      8224 |     -1454 |     10384 |
|              Improvement %               |       197 |       225 |       226 |       227 |       221 |       188 |       -48 |     10384 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4919 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10384 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10384 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4919 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10384 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10384 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4919 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15303 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10384 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10384 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4919 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15303 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10384 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10384 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4919 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15303 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     10384 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10384 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4064 |      4065 |      4069 |      4069 |      4084 |      4127 |      4147 |      4919 |
|                  jbird                   |      1633 |      1634 |      1634 |      1635 |      1635 |      1653 |      1699 |     15303 |
|                    Δ                     |     -2431 |     -2431 |     -2435 |     -2434 |     -2449 |     -2474 |     -2448 |     10384 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |     10384 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4919 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15303 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10384 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10384 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       173 |       182 |       197 |       200 |       207 |       230 |       382 |      5056 |
|                  jbird                   |        63 |        64 |        65 |        66 |        70 |        84 |       169 |     14317 |
|                    Δ                     |      -110 |      -118 |      -132 |      -134 |      -137 |      -146 |      -213 |      9261 |
|              Improvement %               |        64 |        65 |        67 |        67 |        66 |        63 |        56 |      9261 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       174 |       183 |       198 |       201 |       209 |       230 |       384 |      5056 |
|                  jbird                   |        64 |        66 |        67 |        68 |        72 |        85 |       171 |     14317 |
|                    Δ                     |      -110 |      -117 |      -131 |      -133 |      -137 |      -145 |      -213 |      9261 |
|              Improvement %               |        63 |        64 |        66 |        66 |        66 |        63 |        55 |      9261 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5793 |      5511 |      5087 |      5011 |      4831 |      4355 |      2616 |      5056 |
|                  jbird                   |     15958 |     15527 |     15407 |     15143 |     14255 |     11863 |      5917 |     14317 |
|                    Δ                     |     10165 |     10016 |     10320 |     10132 |      9424 |      7508 |      3301 |      9261 |
|              Improvement %               |       175 |       182 |       203 |       202 |       195 |       172 |       126 |      9261 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      5056 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14317 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9261 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9261 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5056 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14317 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9261 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9261 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5056 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14317 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9261 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9261 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      5056 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14317 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9261 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9261 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      5056 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14317 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9261 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9261 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4137 |      4139 |      4139 |      4139 |      4155 |      4194 |      4218 |      5056 |
|                  jbird                   |      1710 |      1712 |      1712 |      1713 |      1715 |      1731 |      1763 |     14317 |
|                    Δ                     |     -2427 |     -2427 |     -2427 |     -2426 |     -2440 |     -2463 |     -2455 |      9261 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      9261 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      5056 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14317 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9261 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9261 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        69 |        74 |        77 |        79 |        82 |        95 |       156 |     12352 |
|                  jbird                   |        62 |        70 |        71 |        75 |        78 |        92 |       134 |     13152 |
|                    Δ                     |        -7 |        -4 |        -6 |        -4 |        -4 |        -3 |       -22 |       800 |
|              Improvement %               |        10 |         5 |         8 |         5 |         5 |         3 |        14 |       800 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        76 |        79 |        80 |        84 |        95 |       158 |     12352 |
|                  jbird                   |        64 |        72 |        73 |        77 |        80 |        91 |       137 |     13152 |
|                    Δ                     |        -7 |        -4 |        -6 |        -3 |        -4 |        -4 |       -21 |       800 |
|              Improvement %               |        10 |         5 |         8 |         4 |         5 |         4 |        13 |       800 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        13 |        13 |        12 |        10 |         6 |     12352 |
|                  jbird                   |        16 |        14 |        14 |        13 |        13 |        11 |         7 |     13152 |
|                    Δ                     |         2 |         0 |         1 |         0 |         1 |         1 |         1 |       800 |
|              Improvement %               |        14 |         0 |         8 |         0 |         8 |        10 |        17 |       800 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12352 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       800 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       800 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12352 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       800 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       800 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12352 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       800 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       800 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12352 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13152 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       800 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |       800 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     12352 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13152 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |       800 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |       800 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2646 |      2646 |      2646 |      2646 |      2646 |      2662 |      2877 |     12352 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1955 |      1971 |      2236 |     13152 |
|                    Δ                     |      -691 |      -691 |      -691 |      -691 |      -691 |      -691 |      -641 |       800 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        22 |       800 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12352 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13152 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       800 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |       800 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6425 |      6562 |      6631 |      6713 |      6779 |      6955 |      6960 |       151 |
|                  jbird                   |      3270 |      3371 |      3412 |      3459 |      3535 |      3828 |      3943 |       291 |
|                    Δ                     |     -3155 |     -3191 |     -3219 |     -3254 |     -3244 |     -3127 |     -3017 |       140 |
|              Improvement %               |        49 |        49 |        49 |        48 |        48 |        45 |        43 |       140 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6426 |      6562 |      6631 |      6705 |      6775 |      6951 |      6966 |       151 |
|                  jbird                   |      3272 |      3373 |      3412 |      3457 |      3533 |      3836 |      3936 |       291 |
|                    Δ                     |     -3154 |     -3189 |     -3219 |     -3248 |     -3242 |     -3115 |     -3030 |       140 |
|              Improvement %               |        49 |        49 |        49 |        48 |        48 |        45 |        43 |       140 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       156 |       152 |       151 |       149 |       148 |       144 |       144 |       151 |
|                  jbird                   |       306 |       297 |       293 |       289 |       283 |       261 |       254 |       291 |
|                    Δ                     |       150 |       145 |       142 |       140 |       135 |       117 |       110 |       140 |
|              Improvement %               |        96 |        95 |        94 |        94 |        91 |        81 |        76 |       140 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       151 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       140 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       140 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       140 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       140 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       140 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       140 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       151 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       140 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       140 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       151 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       291 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       140 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       140 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       210 |       210 |       210 |       210 |       210 |       210 |       210 |       151 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       291 |
|                    Δ                     |       -94 |       -94 |       -94 |       -93 |       -93 |       -93 |       -93 |       140 |
|              Improvement %               |        45 |        45 |        45 |        44 |        44 |        44 |        44 |       140 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       151 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       140 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       140 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        48 |        48 |        49 |        51 |        63 |        87 |     18956 |
|                  jbird                   |        20 |        20 |        20 |        21 |        21 |        28 |        53 |     41218 |
|                    Δ                     |       -27 |       -28 |       -28 |       -28 |       -30 |       -35 |       -34 |     22262 |
|              Improvement %               |        57 |        58 |        58 |        57 |        59 |        56 |        39 |     22262 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        50 |        51 |        53 |        65 |        86 |     18956 |
|                  jbird                   |        22 |        22 |        22 |        22 |        23 |        30 |        55 |     41218 |
|                    Δ                     |       -27 |       -28 |       -28 |       -29 |       -30 |       -35 |       -31 |     22262 |
|              Improvement %               |        55 |        56 |        56 |        57 |        57 |        54 |        36 |     22262 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        21 |        21 |        21 |        20 |        16 |        12 |     18956 |
|                  jbird                   |        50 |        49 |        49 |        49 |        47 |        36 |        19 |     41218 |
|                    Δ                     |        29 |        28 |        28 |        28 |        27 |        20 |         7 |     22262 |
|              Improvement %               |       138 |       133 |       133 |       133 |       135 |       125 |        58 |     22262 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     18956 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     41218 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22262 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22262 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18956 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41218 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22262 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22262 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18956 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     41218 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22262 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22262 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18956 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     41218 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     22262 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     22262 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18956 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     41218 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     22262 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     22262 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1576 |      1577 |      1577 |      1577 |      1577 |      1594 |      1637 |     18956 |
|                  jbird                   |       556 |       557 |       557 |       557 |       557 |       567 |       593 |     41218 |
|                    Δ                     |     -1020 |     -1020 |     -1020 |     -1020 |     -1020 |     -1027 |     -1044 |     22262 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        64 |     22262 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18956 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     41218 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     22262 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     22262 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        78 |        80 |        81 |        83 |        86 |       102 |       170 |     11679 |
|                  jbird                   |        54 |        56 |        57 |        58 |        60 |        73 |       184 |     16251 |
|                    Δ                     |       -24 |       -24 |       -24 |       -25 |       -26 |       -29 |        14 |      4572 |
|              Improvement %               |        31 |        30 |        30 |        30 |        30 |        28 |        -8 |      4572 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        80 |        82 |        82 |        85 |        88 |       101 |       172 |     11679 |
|                  jbird                   |        56 |        58 |        59 |        60 |        62 |        74 |       178 |     16251 |
|                    Δ                     |       -24 |       -24 |       -23 |       -25 |       -26 |       -27 |         6 |      4572 |
|              Improvement %               |        30 |        29 |        28 |        29 |        30 |        27 |        -3 |      4572 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        12 |        12 |        12 |        10 |         6 |     11679 |
|                  jbird                   |        19 |        18 |        17 |        17 |        17 |        14 |         5 |     16251 |
|                    Δ                     |         6 |         5 |         5 |         5 |         5 |         4 |        -1 |      4572 |
|              Improvement %               |        46 |        38 |        42 |        42 |        42 |        40 |       -17 |      4572 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11679 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16251 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4572 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4572 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11679 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16251 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4572 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4572 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11679 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16251 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4572 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4572 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11679 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16251 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      4572 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      4572 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11679 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16251 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      4572 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      4572 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2562 |      2562 |      2564 |      2564 |      2564 |      2607 |      2760 |     11679 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1777 |     16251 |
|                    Δ                     |     -1000 |      -999 |     -1001 |     -1001 |     -1001 |     -1029 |      -983 |      4572 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        36 |      4572 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11679 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16251 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      4572 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      4572 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        56 |        57 |        58 |        60 |        64 |        88 |       515 |     15770 |
|                  jbird                   |        32 |        33 |        33 |        34 |        35 |        46 |        94 |     26856 |
|                    Δ                     |       -24 |       -24 |       -25 |       -26 |       -29 |       -42 |      -421 |     11086 |
|              Improvement %               |        43 |        42 |        43 |        43 |        45 |        48 |        82 |     11086 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        58 |        59 |        59 |        62 |        66 |        85 |       235 |     15770 |
|                  jbird                   |        34 |        35 |        35 |        35 |        37 |        48 |        98 |     26856 |
|                    Δ                     |       -24 |       -24 |       -24 |       -27 |       -29 |       -37 |      -137 |     11086 |
|              Improvement %               |        41 |        41 |        41 |        44 |        44 |        44 |        58 |     11086 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        18 |        17 |        17 |        16 |        11 |         2 |     15770 |
|                  jbird                   |        32 |        30 |        30 |        30 |        28 |        22 |        11 |     26856 |
|                    Δ                     |        14 |        12 |        13 |        13 |        12 |        11 |         9 |     11086 |
|              Improvement %               |        78 |        67 |        76 |        76 |        75 |       100 |       450 |     11086 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15770 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26856 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11086 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11086 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15770 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26856 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11086 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11086 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15770 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26856 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11086 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11086 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15770 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26856 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     11086 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     11086 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15770 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26856 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |     11086 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     11086 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1553 |      1553 |      1553 |      1553 |      1553 |      1571 |      1644 |     15770 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       953 |      1017 |     26856 |
|                    Δ                     |      -606 |      -606 |      -606 |      -606 |      -606 |      -618 |      -627 |     11086 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        38 |     11086 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15770 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26856 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     11086 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     11086 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91500 |    133887 |    140415 |    144255 |    153087 |    176255 |    333958 |      7088 |
|                  jbird                   |      7459 |      7667 |      7751 |      7795 |      7959 |     10423 |     42375 |     88576 |
|                    Δ                     |    -84041 |   -126220 |   -132664 |   -136460 |   -145128 |   -165832 |   -291583 |     81488 |
|              Improvement %               |        92 |        94 |        94 |        95 |        95 |        94 |        87 |     81488 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     93125 |    135295 |    142079 |    146047 |    155007 |    176511 |    310750 |      7088 |
|                  jbird                   |      9166 |      9423 |      9503 |      9583 |      9751 |     13007 |     44333 |     88576 |
|                    Δ                     |    -83959 |   -125872 |   -132576 |   -136464 |   -145256 |   -163504 |   -266417 |     81488 |
|              Improvement %               |        90 |        93 |        93 |        93 |        94 |        93 |        86 |     81488 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10929 |      7463 |      7127 |      6935 |      6535 |      5675 |      2994 |      7088 |
|                  jbird                   |    134066 |    130431 |    129087 |    128383 |    125695 |     96063 |     23599 |     88576 |
|                    Δ                     |    123137 |    122968 |    121960 |    121448 |    119160 |     90388 |     20605 |     81488 |
|              Improvement %               |      1127 |      1648 |      1711 |      1751 |      1823 |      1593 |       688 |     81488 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      7088 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     88576 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81488 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81488 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88576 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81488 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81488 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88576 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81488 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81488 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7088 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     88576 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     81488 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     81488 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      7088 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     88576 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     81488 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     81488 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2041 |      2042 |      2042 |      2042 |      2046 |      2061 |      2162 |      7088 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       230 |     88576 |
|                    Δ                     |     -1836 |     -1837 |     -1837 |     -1837 |     -1841 |     -1851 |     -1932 |     81488 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     81488 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7088 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     88576 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     81488 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     81488 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1836 |      1893 |      1918 |      1950 |      1997 |      2165 |      2232 |       517 |
|                  jbird                   |       624 |       633 |       642 |       656 |       674 |       733 |       830 |      1533 |
|                    Δ                     |     -1212 |     -1260 |     -1276 |     -1294 |     -1323 |     -1432 |     -1402 |      1016 |
|              Improvement %               |        66 |        67 |        67 |        66 |        66 |        66 |        63 |      1016 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1838 |      1894 |      1918 |      1950 |      1997 |      2169 |      2235 |       517 |
|                  jbird                   |       626 |       635 |       644 |       657 |       675 |       734 |       834 |      1533 |
|                    Δ                     |     -1212 |     -1259 |     -1274 |     -1293 |     -1322 |     -1435 |     -1401 |      1016 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        63 |      1016 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       545 |       528 |       522 |       513 |       501 |       462 |       448 |       517 |
|                  jbird                   |      1603 |      1580 |      1558 |      1524 |      1483 |      1365 |      1205 |      1533 |
|                    Δ                     |      1058 |      1052 |      1036 |      1011 |       982 |       903 |       757 |      1016 |
|              Improvement %               |       194 |       199 |       198 |       197 |       196 |       195 |       169 |      1016 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       517 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1533 |
|                    Δ                     |         0 |        -1 |        -1 |         0 |         0 |         0 |         0 |      1016 |
|              Improvement %               |         0 |         3 |         3 |         0 |         0 |         0 |         0 |      1016 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       517 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1016 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1016 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       517 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1016 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1016 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       517 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1016 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1016 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       517 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1533 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      1016 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      1016 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       517 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1533 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -26 |       -26 |      1016 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        60 |        60 |      1016 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       517 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1016 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1016 |

<p>
</details>

