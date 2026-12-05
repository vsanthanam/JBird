
## Comparing results between 'freddy' and 'jbird'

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
|                  freddy                  |      2936 |      3162 |      3207 |      3254 |      3299 |      4350 |      5257 |       309 |
|                  jbird                   |       904 |       932 |       945 |       958 |       976 |      1213 |      1444 |      1045 |
|                    Δ                     |     -2032 |     -2230 |     -2262 |     -2296 |     -2323 |     -3137 |     -3813 |       736 |
|              Improvement %               |        69 |        71 |        71 |        71 |        70 |        72 |        73 |       736 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2939 |      3164 |      3201 |      3252 |      3299 |      4354 |      5253 |       309 |
|                  jbird                   |       906 |       933 |       946 |       959 |       976 |      1215 |      1441 |      1045 |
|                    Δ                     |     -2033 |     -2231 |     -2255 |     -2293 |     -2323 |     -3139 |     -3812 |       736 |
|              Improvement %               |        69 |        71 |        70 |        71 |        70 |        72 |        73 |       736 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       341 |       316 |       312 |       307 |       303 |       230 |       190 |       309 |
|                  jbird                   |      1106 |      1074 |      1058 |      1043 |      1025 |       825 |       693 |      1045 |
|                    Δ                     |       765 |       758 |       746 |       736 |       722 |       595 |       503 |       736 |
|              Improvement %               |       224 |       240 |       239 |       240 |       238 |       259 |       265 |       736 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       309 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       309 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       309 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       309 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       309 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1045 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       736 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       736 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        65 |        66 |       309 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1045 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       736 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        61 |       736 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       309 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       736 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3039 |      3205 |      3234 |      3271 |      3310 |      3690 |      3730 |       308 |
|                  jbird                   |       976 |      1018 |      1038 |      1059 |      1086 |      1147 |      1198 |       955 |
|                    Δ                     |     -2063 |     -2187 |     -2196 |     -2212 |     -2224 |     -2543 |     -2532 |       647 |
|              Improvement %               |        68 |        68 |        68 |        68 |        67 |        69 |        68 |       647 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3041 |      3203 |      3234 |      3265 |      3308 |      3695 |      3733 |       308 |
|                  jbird                   |       978 |      1020 |      1039 |      1061 |      1085 |      1140 |      1185 |       955 |
|                    Δ                     |     -2063 |     -2183 |     -2195 |     -2204 |     -2223 |     -2555 |     -2548 |       647 |
|              Improvement %               |        68 |        68 |        68 |        68 |        67 |        69 |        68 |       647 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       329 |       312 |       309 |       306 |       302 |       271 |       268 |       308 |
|                  jbird                   |      1025 |       982 |       964 |       945 |       921 |       873 |       835 |       955 |
|                    Δ                     |       696 |       670 |       655 |       639 |       619 |       602 |       567 |       647 |
|              Improvement %               |       212 |       215 |       212 |       209 |       205 |       222 |       212 |       647 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       308 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       308 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       308 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       308 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       308 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       647 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       647 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        66 |        66 |        67 |       308 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       955 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       647 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |       647 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       308 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       647 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       718 |       795 |       810 |       833 |       850 |       926 |       968 |      1221 |
|                  jbird                   |       229 |       236 |       240 |       248 |       257 |       278 |       557 |      4049 |
|                    Δ                     |      -489 |      -559 |      -570 |      -585 |      -593 |      -648 |      -411 |      2828 |
|              Improvement %               |        68 |        70 |        70 |        70 |        70 |        70 |        42 |      2828 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       720 |       797 |       812 |       832 |       852 |       928 |       970 |      1221 |
|                  jbird                   |       231 |       238 |       242 |       249 |       258 |       275 |       431 |      4049 |
|                    Δ                     |      -489 |      -559 |      -570 |      -583 |      -594 |      -653 |      -539 |      2828 |
|              Improvement %               |        68 |        70 |        70 |        70 |        70 |        70 |        56 |      2828 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1393 |      1258 |      1235 |      1202 |      1176 |      1080 |      1033 |      1221 |
|                  jbird                   |      4368 |      4235 |      4167 |      4041 |      3899 |      3603 |      1797 |      4049 |
|                    Δ                     |      2975 |      2977 |      2932 |      2839 |      2723 |      2523 |       764 |      2828 |
|              Improvement %               |       214 |       237 |       237 |       236 |       232 |       234 |        74 |      2828 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1221 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4049 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2828 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2828 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1221 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2828 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2828 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1221 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2828 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2828 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1221 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2828 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2828 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1221 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4049 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2828 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2828 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16163 |     16163 |     16163 |     16179 |     16220 |     16368 |     16421 |      1221 |
|                  jbird                   |      6456 |      6459 |      6459 |      6463 |      6472 |      6517 |      6649 |      4049 |
|                    Δ                     |     -9707 |     -9704 |     -9704 |     -9716 |     -9748 |     -9851 |     -9772 |      2828 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      2828 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1221 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2828 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2828 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       760 |       807 |       819 |       836 |       851 |       889 |      1042 |      1208 |
|                  jbird                   |       250 |       260 |       264 |       274 |       283 |       306 |       408 |      3682 |
|                    Δ                     |      -510 |      -547 |      -555 |      -562 |      -568 |      -583 |      -634 |      2474 |
|              Improvement %               |        67 |        68 |        68 |        67 |        67 |        66 |        61 |      2474 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       763 |       809 |       821 |       836 |       850 |       884 |      1004 |      1208 |
|                  jbird                   |       252 |       261 |       266 |       276 |       284 |       303 |       332 |      3682 |
|                    Δ                     |      -511 |      -548 |      -555 |      -560 |      -566 |      -581 |      -672 |      2474 |
|              Improvement %               |        67 |        68 |        68 |        67 |        67 |        66 |        67 |      2474 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1315 |      1240 |      1221 |      1197 |      1176 |      1125 |       959 |      1208 |
|                  jbird                   |      3998 |      3851 |      3785 |      3655 |      3533 |      3269 |      2452 |      3682 |
|                    Δ                     |      2683 |      2611 |      2564 |      2458 |      2357 |      2144 |      1493 |      2474 |
|              Improvement %               |       204 |       211 |       210 |       205 |       200 |       191 |       156 |      2474 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1208 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3682 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2474 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2474 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1208 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2474 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2474 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1208 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2474 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2474 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1208 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2474 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2474 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1208 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3682 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2474 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2474 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16431 |     16441 |     16441 |     16458 |     16490 |     16646 |     16681 |      1208 |
|                  jbird                   |      6769 |      6771 |      6775 |      6775 |      6787 |      6832 |      6952 |      3682 |
|                    Δ                     |     -9662 |     -9670 |     -9666 |     -9683 |     -9703 |     -9814 |     -9729 |      2474 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      2474 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1208 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2474 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2474 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1480 |      1580 |      1599 |      1628 |      1649 |      1691 |      2073 |       622 |
|                  jbird                   |       459 |       482 |       498 |       508 |       520 |       667 |      1241 |      1985 |
|                    Δ                     |     -1021 |     -1098 |     -1101 |     -1120 |     -1129 |     -1024 |      -832 |      1363 |
|              Improvement %               |        69 |        69 |        69 |        69 |        68 |        61 |        40 |      1363 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1481 |      1581 |      1601 |      1625 |      1648 |      1686 |      2066 |       622 |
|                  jbird                   |       460 |       484 |       499 |       509 |       520 |       613 |       792 |      1985 |
|                    Δ                     |     -1021 |     -1097 |     -1102 |     -1116 |     -1128 |     -1073 |     -1274 |      1363 |
|              Improvement %               |        69 |        69 |        69 |        69 |        68 |        64 |        62 |      1363 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       676 |       633 |       625 |       615 |       607 |       592 |       482 |       622 |
|                  jbird                   |      2180 |      2075 |      2010 |      1970 |      1924 |      1500 |       806 |      1985 |
|                    Δ                     |      1504 |      1442 |      1385 |      1355 |      1317 |       908 |       324 |      1363 |
|              Improvement %               |       222 |       228 |       222 |       220 |       217 |       153 |        67 |      1363 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       622 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1363 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1363 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       622 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1363 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1363 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       622 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1363 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1363 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       622 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1363 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1363 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       622 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1985 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1363 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1363 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        33 |        33 |       622 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      1985 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1363 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        61 |        61 |      1363 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       622 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1363 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1363 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1563 |      1604 |      1626 |      1650 |      1671 |      1803 |      1899 |       612 |
|                  jbird                   |       507 |       541 |       546 |       553 |       564 |       593 |       725 |      1814 |
|                    Δ                     |     -1056 |     -1063 |     -1080 |     -1097 |     -1107 |     -1210 |     -1174 |      1202 |
|              Improvement %               |        68 |        66 |        66 |        66 |        66 |        67 |        62 |      1202 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1565 |      1605 |      1625 |      1650 |      1669 |      1805 |      1902 |       612 |
|                  jbird                   |       509 |       542 |       548 |       554 |       563 |       586 |       717 |      1814 |
|                    Δ                     |     -1056 |     -1063 |     -1077 |     -1096 |     -1106 |     -1219 |     -1185 |      1202 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        68 |        62 |      1202 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       640 |       624 |       615 |       606 |       599 |       555 |       527 |       612 |
|                  jbird                   |      1972 |      1851 |      1833 |      1810 |      1775 |      1686 |      1380 |      1814 |
|                    Δ                     |      1332 |      1227 |      1218 |      1204 |      1176 |      1131 |       853 |      1202 |
|              Improvement %               |       208 |       197 |       198 |       199 |       196 |       204 |       162 |      1202 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       612 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1814 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1202 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1202 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1202 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1202 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1202 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1202 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       612 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1202 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1202 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       612 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1814 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1202 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1202 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       612 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1814 |
|                    Δ                     |       -20 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |      1202 |
|              Improvement %               |        61 |        58 |        58 |        58 |        58 |        58 |        58 |      1202 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       612 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1202 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1202 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15594 |     16065 |     16220 |     16458 |     17891 |     18557 |     18557 |        61 |
|                  jbird                   |      4766 |      4948 |      5001 |      5063 |      5124 |      5779 |      6194 |       199 |
|                    Δ                     |    -10828 |    -11117 |    -11219 |    -11395 |    -12767 |    -12778 |    -12363 |       138 |
|              Improvement %               |        69 |        69 |        69 |        69 |        71 |        69 |        67 |       138 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15584 |     16040 |     16220 |     16441 |     17875 |     18398 |     18398 |        61 |
|                  jbird                   |      4768 |      4944 |      4997 |      5063 |      5116 |      5788 |      6188 |       199 |
|                    Δ                     |    -10816 |    -11096 |    -11223 |    -11378 |    -12759 |    -12610 |    -12210 |       138 |
|              Improvement %               |        69 |        69 |        69 |        69 |        71 |        69 |        66 |       138 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        64 |        62 |        62 |        61 |        56 |        54 |        54 |        61 |
|                  jbird                   |       210 |       202 |       200 |       198 |       195 |       173 |       161 |       199 |
|                    Δ                     |       146 |       140 |       138 |       137 |       139 |       119 |       107 |       138 |
|              Improvement %               |       228 |       226 |       223 |       225 |       248 |       220 |       198 |       138 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        61 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        61 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       199 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       138 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       138 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       323 |       323 |       323 |       323 |       324 |       326 |       326 |        61 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       132 |       199 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -195 |      -196 |      -194 |       138 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       138 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15810 |     16073 |     16146 |     16294 |     16507 |     18743 |     18743 |        62 |
|                  jbird                   |      5170 |      5427 |      5472 |      5497 |      5538 |      5685 |      5735 |       183 |
|                    Δ                     |    -10640 |    -10646 |    -10674 |    -10797 |    -10969 |    -13058 |    -13008 |       121 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        70 |        69 |       121 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15794 |     16056 |     16130 |     16286 |     16474 |     18722 |     18722 |        62 |
|                  jbird                   |      5176 |      5427 |      5472 |      5493 |      5538 |      5652 |      5660 |       183 |
|                    Δ                     |    -10618 |    -10629 |    -10658 |    -10793 |    -10936 |    -13070 |    -13062 |       121 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        70 |        70 |       121 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        62 |        62 |        61 |        61 |        53 |        53 |        62 |
|                  jbird                   |       193 |       184 |       183 |       182 |       181 |       176 |       174 |       183 |
|                    Δ                     |       130 |       122 |       121 |       121 |       120 |       123 |       121 |       121 |
|              Improvement %               |       206 |       197 |       195 |       198 |       197 |       232 |       228 |       121 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        62 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        62 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       183 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       121 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       121 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       329 |       329 |       329 |       329 |       329 |       331 |       331 |        62 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       183 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -194 |      -195 |      -195 |       121 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       121 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       121 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       165 |       197 |       200 |       205 |       212 |       231 |       345 |      4867 |
|                  jbird                   |        59 |        64 |        65 |        66 |        67 |        80 |       137 |     14535 |
|                    Δ                     |      -106 |      -133 |      -135 |      -139 |      -145 |      -151 |      -208 |      9668 |
|              Improvement %               |        64 |        68 |        68 |        68 |        68 |        65 |        60 |      9668 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       166 |       199 |       201 |       206 |       214 |       228 |       347 |      4867 |
|                  jbird                   |        61 |        66 |        67 |        67 |        69 |        80 |       134 |     14535 |
|                    Δ                     |      -105 |      -133 |      -134 |      -139 |      -145 |      -148 |      -213 |      9668 |
|              Improvement %               |        63 |        67 |        67 |        67 |        68 |        65 |        61 |      9668 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6068 |      5087 |      5015 |      4895 |      4723 |      4335 |      2895 |      4867 |
|                  jbird                   |     16830 |     15639 |     15439 |     15231 |     14895 |     12567 |      7306 |     14535 |
|                    Δ                     |     10762 |     10552 |     10424 |     10336 |     10172 |      8232 |      4411 |      9668 |
|              Improvement %               |       177 |       207 |       208 |       211 |       215 |       190 |       152 |      9668 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4867 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9668 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4867 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9668 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4867 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9668 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4867 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9668 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9668 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4867 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14535 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9668 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9668 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4029 |      4030 |      4033 |      4033 |      4047 |      4090 |      4111 |      4867 |
|                  jbird                   |      1633 |      1634 |      1636 |      1637 |      1638 |      1655 |      1771 |     14535 |
|                    Δ                     |     -2396 |     -2396 |     -2397 |     -2396 |     -2409 |     -2435 |     -2340 |      9668 |
|              Improvement %               |        59 |        59 |        59 |        59 |        60 |        60 |        57 |      9668 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4867 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9668 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9668 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       188 |       203 |       206 |       211 |       219 |       239 |       266 |      4720 |
|                  jbird                   |        65 |        70 |        70 |        71 |        73 |        86 |       153 |     13397 |
|                    Δ                     |      -123 |      -133 |      -136 |      -140 |      -146 |      -153 |      -113 |      8677 |
|              Improvement %               |        65 |        66 |        66 |        66 |        67 |        64 |        42 |      8677 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       189 |       204 |       208 |       213 |       221 |       234 |       262 |      4720 |
|                  jbird                   |        66 |        71 |        72 |        73 |        75 |        86 |       154 |     13397 |
|                    Δ                     |      -123 |      -133 |      -136 |      -140 |      -146 |      -148 |      -108 |      8677 |
|              Improvement %               |        65 |        65 |        65 |        66 |        66 |        63 |        41 |      8677 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5329 |      4935 |      4859 |      4739 |      4563 |      4187 |      3756 |      4720 |
|                  jbird                   |     15414 |     14383 |     14207 |     14023 |     13671 |     11575 |      6554 |     13397 |
|                    Δ                     |     10085 |      9448 |      9348 |      9284 |      9108 |      7388 |      2798 |      8677 |
|              Improvement %               |       189 |       191 |       192 |       196 |       200 |       176 |        74 |      8677 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4720 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8677 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8677 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4720 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8677 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8677 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4720 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8677 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8677 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4720 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8677 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8677 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4720 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13397 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8677 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8677 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4095 |      4098 |      4100 |      4100 |      4114 |      4157 |      4178 |      4720 |
|                  jbird                   |      1711 |      1712 |      1714 |      1715 |      1717 |      1735 |      1770 |     13397 |
|                    Δ                     |     -2384 |     -2386 |     -2386 |     -2385 |     -2397 |     -2422 |     -2408 |      8677 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      8677 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4720 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8677 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8677 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        76 |        79 |        81 |        83 |        86 |       102 |       115 |     11757 |
|                  jbird                   |        63 |        71 |        74 |        76 |        78 |        89 |       142 |     12914 |
|                    Δ                     |       -13 |        -8 |        -7 |        -7 |        -8 |       -13 |        27 |      1157 |
|              Improvement %               |        17 |        10 |         9 |         8 |         9 |        13 |       -23 |      1157 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        77 |        80 |        83 |        85 |        88 |       100 |       119 |     11757 |
|                  jbird                   |        64 |        73 |        76 |        77 |        80 |        89 |       125 |     12914 |
|                    Δ                     |       -13 |        -7 |        -7 |        -8 |        -8 |       -11 |         6 |      1157 |
|              Improvement %               |        17 |         9 |         8 |         9 |         9 |        11 |        -5 |      1157 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        12 |        12 |        12 |        10 |         9 |     11757 |
|                  jbird                   |        16 |        14 |        14 |        13 |        13 |        11 |         7 |     12914 |
|                    Δ                     |         3 |         1 |         2 |         1 |         1 |         1 |        -2 |      1157 |
|              Improvement %               |        23 |         8 |        17 |         8 |         8 |        10 |       -22 |      1157 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11757 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1157 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1157 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11757 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1157 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1157 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11757 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1157 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1157 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11757 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1157 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1157 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     11757 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12914 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |      1157 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      1157 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2646 |      2646 |      2646 |      2646 |      2646 |      2662 |      2851 |     11757 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1972 |      2204 |     12914 |
|                    Δ                     |      -692 |      -691 |      -691 |      -691 |      -691 |      -690 |      -647 |      1157 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        23 |      1157 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11757 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1157 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1157 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6758 |      6914 |      7000 |      7078 |      7152 |      7455 |      7550 |       143 |
|                  jbird                   |      3510 |      3615 |      3662 |      3736 |      3789 |      3871 |      4162 |       272 |
|                    Δ                     |     -3248 |     -3299 |     -3338 |     -3342 |     -3363 |     -3584 |     -3388 |       129 |
|              Improvement %               |        48 |        48 |        48 |        47 |        47 |        48 |        45 |       129 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6753 |      6910 |      6992 |      7082 |      7143 |      7447 |      7552 |       143 |
|                  jbird                   |      3500 |      3611 |      3660 |      3736 |      3779 |      3860 |      4150 |       272 |
|                    Δ                     |     -3253 |     -3299 |     -3332 |     -3346 |     -3364 |     -3587 |     -3402 |       129 |
|              Improvement %               |        48 |        48 |        48 |        47 |        47 |        48 |        45 |       129 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       148 |       145 |       143 |       141 |       140 |       134 |       132 |       143 |
|                  jbird                   |       285 |       277 |       273 |       268 |       264 |       258 |       240 |       272 |
|                    Δ                     |       137 |       132 |       130 |       127 |       124 |       124 |       108 |       129 |
|              Improvement %               |        93 |        91 |        91 |        90 |        89 |        93 |        82 |       129 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       143 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       272 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       143 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       143 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       129 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       143 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       272 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       129 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       129 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       143 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       272 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       129 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       129 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       210 |       210 |       210 |       210 |       210 |       211 |       211 |       143 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       118 |       272 |
|                    Δ                     |       -93 |       -93 |       -93 |       -93 |       -93 |       -94 |       -93 |       129 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        45 |        44 |       129 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       143 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       272 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       129 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       129 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        48 |        49 |        49 |        51 |        53 |        66 |       111 |     18606 |
|                  jbird                   |        21 |        22 |        22 |        22 |        23 |        32 |       157 |     38518 |
|                    Δ                     |       -27 |       -27 |       -27 |       -29 |       -30 |       -34 |        46 |     19912 |
|              Improvement %               |        56 |        55 |        55 |        57 |        57 |        52 |       -41 |     19912 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        51 |        53 |        54 |        67 |       101 |     18606 |
|                  jbird                   |        22 |        24 |        24 |        24 |        24 |        34 |       140 |     38518 |
|                    Δ                     |       -27 |       -26 |       -27 |       -29 |       -30 |       -33 |        39 |     19912 |
|              Improvement %               |        55 |        52 |        53 |        55 |        56 |        49 |       -39 |     19912 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        21 |        20 |        20 |        19 |        15 |         9 |     18606 |
|                  jbird                   |        48 |        46 |        45 |        45 |        44 |        31 |         6 |     38518 |
|                    Δ                     |        27 |        25 |        25 |        25 |        25 |        16 |        -3 |     19912 |
|              Improvement %               |       129 |       119 |       125 |       125 |       132 |       107 |       -33 |     19912 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     18606 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19912 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19912 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18606 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19912 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19912 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18606 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19912 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19912 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18606 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     19912 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     19912 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18606 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     38518 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     19912 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     19912 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1574 |      1575 |      1575 |      1575 |      1575 |      1591 |      1641 |     18606 |
|                  jbird                   |       557 |       558 |       558 |       558 |       558 |       568 |       606 |     38518 |
|                    Δ                     |     -1017 |     -1017 |     -1017 |     -1017 |     -1017 |     -1023 |     -1035 |     19912 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        63 |     19912 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18606 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     19912 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     19912 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        77 |        80 |        82 |        84 |        87 |       105 |       230 |     11568 |
|                  jbird                   |        51 |        56 |        58 |        60 |        63 |        73 |       510 |     16236 |
|                    Δ                     |       -26 |       -24 |       -24 |       -24 |       -24 |       -32 |       280 |      4668 |
|              Improvement %               |        34 |        30 |        29 |        29 |        28 |        30 |      -122 |      4668 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        79 |        82 |        84 |        85 |        89 |       102 |       221 |     11568 |
|                  jbird                   |        52 |        57 |        59 |        61 |        64 |        72 |       237 |     16236 |
|                    Δ                     |       -27 |       -25 |       -25 |       -24 |       -25 |       -30 |        16 |      4668 |
|              Improvement %               |        34 |        30 |        30 |        28 |        28 |        29 |        -7 |      4668 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        12 |        12 |        12 |        11 |         9 |         4 |     11568 |
|                  jbird                   |        20 |        18 |        17 |        17 |        16 |        14 |         2 |     16236 |
|                    Δ                     |         7 |         6 |         5 |         5 |         5 |         5 |        -2 |      4668 |
|              Improvement %               |        54 |        50 |        42 |        42 |        45 |        56 |       -50 |      4668 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11568 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4668 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11568 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4668 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11568 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4668 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11568 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      4668 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      4668 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11568 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16236 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      4668 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      4668 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2561 |      2562 |      2562 |      2562 |      2562 |      2605 |      2767 |     11568 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1798 |     16236 |
|                    Δ                     |      -999 |      -999 |      -999 |      -999 |      -999 |     -1027 |      -969 |      4668 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        35 |      4668 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11568 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      4668 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      4668 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        56 |        58 |        59 |        60 |        62 |        80 |       128 |     15849 |
|                  jbird                   |        33 |        35 |        36 |        37 |        40 |        54 |       886 |     24521 |
|                    Δ                     |       -23 |       -23 |       -23 |       -23 |       -22 |       -26 |       758 |      8672 |
|              Improvement %               |        41 |        40 |        39 |        38 |        35 |        32 |      -592 |      8672 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        58 |        60 |        60 |        62 |        64 |        78 |       129 |     15849 |
|                  jbird                   |        34 |        37 |        38 |        39 |        42 |        54 |       141 |     24521 |
|                    Δ                     |       -24 |       -23 |       -22 |       -23 |       -22 |       -24 |        12 |      8672 |
|              Improvement %               |        41 |        38 |        37 |        37 |        34 |        31 |        -9 |      8672 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        17 |        17 |        17 |        16 |        13 |         8 |     15849 |
|                  jbird                   |        31 |        28 |        28 |        27 |        25 |        18 |         1 |     24521 |
|                    Δ                     |        13 |        11 |        11 |        10 |         9 |         5 |        -7 |      8672 |
|              Improvement %               |        72 |        65 |        65 |        59 |        56 |        38 |       -88 |      8672 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15849 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8672 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8672 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15849 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8672 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8672 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15849 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8672 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8672 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15849 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      8672 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8672 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15849 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24521 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      8672 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      8672 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1553 |      1553 |      1553 |      1553 |      1569 |      1632 |     15849 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       959 |      1070 |     24521 |
|                    Δ                     |      -605 |      -606 |      -605 |      -605 |      -605 |      -610 |      -562 |      8672 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        34 |      8672 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15849 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      8672 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8672 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91500 |    117567 |    139647 |    142719 |    148095 |    169343 |    209500 |      7277 |
|                  jbird                   |      7708 |      8295 |      8335 |      8423 |      8543 |     12167 |    109042 |     84022 |
|                    Δ                     |    -83792 |   -109272 |   -131312 |   -134296 |   -139552 |   -157176 |   -100458 |     76745 |
|              Improvement %               |        92 |        93 |        94 |        94 |        94 |        93 |        48 |     76745 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        93 |       119 |       141 |       144 |       150 |       167 |       201 |      7277 |
|                  jbird                   |         9 |        10 |        10 |        10 |        10 |        15 |        79 |     84022 |
|                    Δ                     |       -84 |      -109 |      -131 |      -134 |      -140 |      -152 |      -122 |     76745 |
|              Improvement %               |        90 |        92 |        93 |        93 |        93 |        91 |        61 |     76745 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10929 |      8511 |      7167 |      7011 |      6755 |      5907 |      4773 |      7277 |
|                  jbird                   |    129735 |    120639 |    119999 |    118847 |    117119 |     82239 |      9171 |     84022 |
|                    Δ                     |    118806 |    112128 |    112832 |    111836 |    110364 |     76332 |      4398 |     76745 |
|              Improvement %               |      1087 |      1317 |      1574 |      1595 |      1634 |      1292 |        92 |     76745 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      7277 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76745 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76745 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7277 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76745 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76745 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7277 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76745 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     76745 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7277 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     76745 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     76745 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      7277 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84022 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     76745 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     76745 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2040 |      2040 |      2040 |      2040 |      2045 |      2058 |      2089 |      7277 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       258 |     84022 |
|                    Δ                     |     -1835 |     -1835 |     -1835 |     -1835 |     -1840 |     -1848 |     -1831 |     76745 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        88 |     76745 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7277 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     76745 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     76745 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1887 |      1964 |      1992 |      2019 |      2041 |      2183 |      2314 |       500 |
|                  jbird                   |       633 |       682 |       696 |       718 |       835 |      1364 |      2357 |      1345 |
|                    Δ                     |     -1254 |     -1282 |     -1296 |     -1301 |     -1206 |      -819 |        43 |       845 |
|              Improvement %               |        66 |        65 |        65 |        64 |        59 |        38 |        -2 |       845 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1889 |      1965 |      1991 |      2018 |      2042 |      2183 |      2316 |       500 |
|                  jbird                   |       634 |       684 |       698 |       718 |       803 |      1177 |      1317 |      1345 |
|                    Δ                     |     -1255 |     -1281 |     -1293 |     -1300 |     -1239 |     -1006 |      -999 |       845 |
|              Improvement %               |        66 |        65 |        65 |        64 |        61 |        46 |        43 |       845 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       530 |       509 |       502 |       495 |       490 |       446 |       432 |       500 |
|                  jbird                   |      1580 |      1466 |      1437 |      1393 |      1199 |       734 |       424 |      1345 |
|                    Δ                     |      1050 |       957 |       935 |       898 |       709 |       288 |        -8 |       845 |
|              Improvement %               |       198 |       188 |       186 |       181 |       145 |        65 |        -2 |       845 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       500 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1345 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       845 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |       845 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       500 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       845 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       845 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       500 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       845 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       845 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       500 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       845 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       845 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       500 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1345 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |       845 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       845 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        42 |        42 |        42 |        42 |        42 |        43 |        43 |       500 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1345 |
|                    Δ                     |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |       845 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        60 |        60 |       845 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       500 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       845 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       845 |

<p>
</details>

