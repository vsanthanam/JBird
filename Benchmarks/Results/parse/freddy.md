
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
|                  freddy                  |      3112 |      3199 |      3246 |      3301 |      3346 |      3727 |      3805 |       307 |
|                  jbird                   |       922 |       965 |       987 |      1009 |      1034 |      1286 |      7604 |       987 |
|                    Δ                     |     -2190 |     -2234 |     -2259 |     -2292 |     -2312 |     -2441 |      3799 |       680 |
|              Improvement %               |        70 |        70 |        70 |        69 |        69 |        65 |      -100 |       680 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3114 |      3199 |      3246 |      3303 |      3344 |      3731 |      3808 |       307 |
|                  jbird                   |       923 |       967 |       989 |      1010 |      1034 |      1281 |      1428 |       987 |
|                    Δ                     |     -2191 |     -2232 |     -2257 |     -2293 |     -2310 |     -2450 |     -2380 |       680 |
|              Improvement %               |        70 |        70 |        70 |        69 |        69 |        66 |        62 |       680 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       321 |       313 |       308 |       303 |       299 |       268 |       263 |       307 |
|                  jbird                   |      1085 |      1037 |      1013 |       991 |       968 |       778 |       132 |       987 |
|                    Δ                     |       764 |       724 |       705 |       688 |       669 |       510 |      -131 |       680 |
|              Improvement %               |       238 |       231 |       229 |       227 |       224 |       190 |       -50 |       680 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       307 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       307 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       307 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       307 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       307 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       987 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       680 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       680 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       307 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       987 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       680 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       680 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       307 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       987 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       680 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3086 |      3213 |      3279 |      3326 |      3377 |      3625 |      3833 |       305 |
|                  jbird                   |       977 |      1038 |      1064 |      1086 |      1103 |      1162 |      1201 |       931 |
|                    Δ                     |     -2109 |     -2175 |     -2215 |     -2240 |     -2274 |     -2463 |     -2632 |       626 |
|              Improvement %               |        68 |        68 |        68 |        67 |        67 |        68 |        69 |       626 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3088 |      3215 |      3279 |      3326 |      3377 |      3627 |      3836 |       305 |
|                  jbird                   |       979 |      1040 |      1065 |      1089 |      1105 |      1163 |      1203 |       931 |
|                    Δ                     |     -2109 |     -2175 |     -2214 |     -2237 |     -2272 |     -2464 |     -2633 |       626 |
|              Improvement %               |        68 |        68 |        68 |        67 |        67 |        68 |        69 |       626 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       324 |       311 |       305 |       301 |       296 |       276 |       261 |       305 |
|                  jbird                   |      1023 |       964 |       940 |       921 |       907 |       861 |       832 |       931 |
|                    Δ                     |       699 |       653 |       635 |       620 |       611 |       585 |       571 |       626 |
|              Improvement %               |       216 |       210 |       208 |       206 |       206 |       212 |       219 |       626 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       305 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       931 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       305 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       931 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       305 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       931 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       305 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       931 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       305 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       931 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       626 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       626 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        67 |        67 |        67 |       305 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       931 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       -39 |       626 |
|              Improvement %               |        59 |        59 |        59 |        59 |        60 |        60 |        58 |       626 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       305 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       931 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       626 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       718 |       799 |       818 |       833 |       847 |       891 |      6066 |      1209 |
|                  jbird                   |       228 |       241 |       247 |       253 |       262 |       283 |       495 |      3939 |
|                    Δ                     |      -490 |      -558 |      -571 |      -580 |      -585 |      -608 |     -5571 |      2730 |
|              Improvement %               |        68 |        70 |        70 |        70 |        69 |        68 |        92 |      2730 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       719 |       801 |       820 |       834 |       846 |       894 |      1057 |      1209 |
|                  jbird                   |       230 |       242 |       249 |       255 |       264 |       284 |       497 |      3939 |
|                    Δ                     |      -489 |      -559 |      -571 |      -579 |      -582 |      -610 |      -560 |      2730 |
|              Improvement %               |        68 |        70 |        70 |        69 |        69 |        68 |        53 |      2730 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1394 |      1252 |      1223 |      1201 |      1182 |      1123 |       165 |      1209 |
|                  jbird                   |      4386 |      4159 |      4053 |      3949 |      3815 |      3537 |      2022 |      3939 |
|                    Δ                     |      2992 |      2907 |      2830 |      2748 |      2633 |      2414 |      1857 |      2730 |
|              Improvement %               |       215 |       232 |       231 |       229 |       223 |       215 |      1125 |      2730 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1209 |
|                  jbird                   |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      3939 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |      2730 |
|              Improvement %               |         0 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |      2730 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3939 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2730 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2730 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3939 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2730 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2730 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1209 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3939 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2730 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2730 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1209 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3939 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2730 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2730 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16319 |     16327 |     16327 |     16343 |     16376 |     16482 |     16576 |      1209 |
|                  jbird                   |      6437 |      6443 |      6443 |      6447 |      6455 |      6500 |      6644 |      3939 |
|                    Δ                     |     -9882 |     -9884 |     -9884 |     -9896 |     -9921 |     -9982 |     -9932 |      2730 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |      2730 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1209 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3939 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2730 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2730 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       731 |       807 |       827 |       841 |       856 |       913 |      1008 |      1203 |
|                  jbird                   |       248 |       264 |       270 |       276 |       281 |       305 |       434 |      3644 |
|                    Δ                     |      -483 |      -543 |      -557 |      -565 |      -575 |      -608 |      -574 |      2441 |
|              Improvement %               |        66 |        67 |        67 |        67 |        67 |        67 |        57 |      2441 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       733 |       808 |       829 |       843 |       855 |       915 |      1012 |      1203 |
|                  jbird                   |       250 |       265 |       272 |       278 |       283 |       302 |       436 |      3644 |
|                    Δ                     |      -483 |      -543 |      -557 |      -565 |      -572 |      -613 |      -576 |      2441 |
|              Improvement %               |        66 |        67 |        67 |        67 |        67 |        67 |        57 |      2441 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1368 |      1240 |      1210 |      1190 |      1169 |      1095 |       992 |      1203 |
|                  jbird                   |      4030 |      3795 |      3705 |      3629 |      3557 |      3277 |      2304 |      3644 |
|                    Δ                     |      2662 |      2555 |      2495 |      2439 |      2388 |      2182 |      1312 |      2441 |
|              Improvement %               |       195 |       206 |       206 |       205 |       204 |       199 |       132 |      2441 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1203 |
|                  jbird                   |        31 |        31 |        32 |        32 |        32 |        32 |        32 |      3644 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |      2441 |
|              Improvement %               |         0 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |      2441 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1203 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3644 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2441 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2441 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1203 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3644 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2441 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2441 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1203 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3644 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2441 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2441 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1203 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3644 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2441 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2441 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16592 |     16597 |     16597 |     16613 |     16646 |     16810 |     16849 |      1203 |
|                  jbird                   |      6751 |      6754 |      6758 |      6758 |      6771 |      6816 |      6949 |      3644 |
|                    Δ                     |     -9841 |     -9843 |     -9839 |     -9855 |     -9875 |     -9994 |     -9900 |      2441 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2441 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1203 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3644 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2441 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2441 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1428 |      1588 |      1620 |      1651 |      1675 |      1785 |      1897 |       615 |
|                  jbird                   |       450 |       475 |       486 |       498 |       508 |       534 |       625 |      2038 |
|                    Δ                     |      -978 |     -1113 |     -1134 |     -1153 |     -1167 |     -1251 |     -1272 |      1423 |
|              Improvement %               |        68 |        70 |        70 |        70 |        70 |        70 |        67 |      1423 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1429 |      1590 |      1621 |      1652 |      1674 |      1778 |      1900 |       615 |
|                  jbird                   |       451 |       477 |       488 |       499 |       509 |       532 |       627 |      2038 |
|                    Δ                     |      -978 |     -1113 |     -1133 |     -1153 |     -1165 |     -1246 |     -1273 |      1423 |
|              Improvement %               |        68 |        70 |        70 |        70 |        70 |        70 |        67 |      1423 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       701 |       630 |       617 |       606 |       597 |       560 |       527 |       615 |
|                  jbird                   |      2225 |      2107 |      2059 |      2010 |      1969 |      1873 |      1600 |      2038 |
|                    Δ                     |      1524 |      1477 |      1442 |      1404 |      1372 |      1313 |      1073 |      1423 |
|              Improvement %               |       217 |       234 |       234 |       232 |       230 |       234 |       204 |      1423 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       615 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1423 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1423 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       615 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1423 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1423 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       615 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1423 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1423 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       615 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2038 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1423 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1423 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       615 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2038 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1423 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1423 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       615 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2038 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1423 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      1423 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       615 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2038 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1423 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1423 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1326 |      1604 |      1640 |      1670 |      1694 |      1751 |      1901 |       610 |
|                  jbird                   |       497 |       519 |       532 |       542 |       554 |       579 |       683 |      1866 |
|                    Δ                     |      -829 |     -1085 |     -1108 |     -1128 |     -1140 |     -1172 |     -1218 |      1256 |
|              Improvement %               |        63 |        68 |        68 |        68 |        67 |        67 |        64 |      1256 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1328 |      1606 |      1641 |      1670 |      1694 |      1751 |      1905 |       610 |
|                  jbird                   |       498 |       521 |       535 |       544 |       554 |       580 |       685 |      1866 |
|                    Δ                     |      -830 |     -1085 |     -1106 |     -1126 |     -1140 |     -1171 |     -1220 |      1256 |
|              Improvement %               |        62 |        68 |        67 |        67 |        67 |        67 |        64 |      1256 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       754 |       624 |       610 |       599 |       590 |       571 |       526 |       610 |
|                  jbird                   |      2013 |      1926 |      1878 |      1845 |      1806 |      1729 |      1464 |      1866 |
|                    Δ                     |      1259 |      1302 |      1268 |      1246 |      1216 |      1158 |       938 |      1256 |
|              Improvement %               |       167 |       209 |       208 |       208 |       206 |       203 |       178 |      1256 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       610 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1866 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       610 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1866 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       610 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1866 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       610 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1866 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       610 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1866 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1256 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1256 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       610 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1866 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -19 |       -20 |       -20 |      1256 |
|              Improvement %               |        61 |        61 |        61 |        61 |        58 |        59 |        59 |      1256 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       610 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1866 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15776 |     16130 |     16253 |     16376 |     16548 |     18568 |     18568 |        61 |
|                  jbird                   |      4583 |      4780 |      4850 |      4932 |      4985 |      5095 |      5175 |       206 |
|                    Δ                     |    -11193 |    -11350 |    -11403 |    -11444 |    -11563 |    -13473 |    -13393 |       145 |
|              Improvement %               |        71 |        70 |        70 |        70 |        70 |        73 |        72 |       145 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15767 |     16130 |     16253 |     16368 |     16540 |     18570 |     18570 |        61 |
|                  jbird                   |      4580 |      4788 |      4850 |      4932 |      4989 |      5087 |      5181 |       206 |
|                    Δ                     |    -11187 |    -11342 |    -11403 |    -11436 |    -11551 |    -13483 |    -13389 |       145 |
|              Improvement %               |        71 |        70 |        70 |        70 |        70 |        73 |        72 |       145 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        62 |        62 |        61 |        60 |        54 |        54 |        61 |
|                  jbird                   |       218 |       209 |       206 |       203 |       201 |       196 |       193 |       206 |
|                    Δ                     |       155 |       147 |       144 |       142 |       141 |       142 |       139 |       145 |
|              Improvement %               |       246 |       237 |       232 |       233 |       235 |       263 |       257 |       145 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        61 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        61 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       206 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       145 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       145 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       326 |       327 |       327 |       327 |       327 |       329 |       329 |        61 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       206 |
|                    Δ                     |      -198 |      -199 |      -199 |      -199 |      -199 |      -200 |      -199 |       145 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |       145 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       206 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15323 |     16318 |     16400 |     16589 |     17383 |     18589 |     18589 |        61 |
|                  jbird                   |      4870 |      5128 |      5202 |      5284 |      5349 |      5538 |      5598 |       192 |
|                    Δ                     |    -10453 |    -11190 |    -11198 |    -11305 |    -12034 |    -13051 |    -12991 |       131 |
|              Improvement %               |        68 |        69 |        68 |        68 |        69 |        70 |        70 |       131 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15319 |     16310 |     16400 |     16572 |     17383 |     18581 |     18581 |        61 |
|                  jbird                   |      4872 |      5128 |      5206 |      5284 |      5349 |      5530 |      5593 |       192 |
|                    Δ                     |    -10447 |    -11182 |    -11194 |    -11288 |    -12034 |    -13051 |    -12988 |       131 |
|              Improvement %               |        68 |        69 |        68 |        68 |        69 |        70 |        70 |       131 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        61 |        61 |        60 |        58 |        54 |        54 |        61 |
|                  jbird                   |       205 |       195 |       192 |       189 |       187 |       181 |       179 |       192 |
|                    Δ                     |       140 |       134 |       131 |       129 |       129 |       127 |       125 |       131 |
|              Improvement %               |       215 |       220 |       215 |       215 |       222 |       235 |       231 |       131 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        61 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        61 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       192 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       131 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       131 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       332 |       332 |       332 |       332 |       333 |       334 |       334 |        61 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       192 |
|                    Δ                     |      -197 |      -197 |      -197 |      -197 |      -198 |      -198 |      -198 |       131 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       131 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       192 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       187 |       197 |       202 |       208 |       213 |       234 |       271 |      4830 |
|                  jbird                   |        58 |        61 |        63 |        64 |        66 |        81 |       119 |     15072 |
|                    Δ                     |      -129 |      -136 |      -139 |      -144 |      -147 |      -153 |      -152 |     10242 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        65 |        56 |     10242 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       189 |       199 |       204 |       210 |       215 |       230 |       273 |      4830 |
|                  jbird                   |        60 |        62 |        64 |        66 |        68 |        80 |       121 |     15072 |
|                    Δ                     |      -129 |      -137 |      -140 |      -144 |      -147 |      -150 |      -152 |     10242 |
|              Improvement %               |        68 |        69 |        69 |        69 |        68 |        65 |        56 |     10242 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5348 |      5071 |      4947 |      4815 |      4699 |      4283 |      3689 |      4830 |
|                  jbird                   |     17241 |     16511 |     15983 |     15615 |     15159 |     12383 |      8400 |     15072 |
|                    Δ                     |     11893 |     11440 |     11036 |     10800 |     10460 |      8100 |      4711 |     10242 |
|              Improvement %               |       222 |       226 |       223 |       224 |       223 |       189 |       128 |     10242 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4830 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15072 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10242 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10242 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4830 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15072 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10242 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10242 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4830 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15072 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10242 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10242 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4830 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15072 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10242 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10242 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4830 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15072 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     10242 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10242 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4065 |      4067 |      4071 |      4071 |      4086 |      4129 |      4153 |      4830 |
|                  jbird                   |      1628 |      1629 |      1632 |      1633 |      1633 |      1651 |      1688 |     15072 |
|                    Δ                     |     -2437 |     -2438 |     -2439 |     -2438 |     -2453 |     -2478 |     -2465 |     10242 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |     10242 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4830 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15072 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10242 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10242 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       192 |       200 |       206 |       212 |       221 |       240 |       300 |      4730 |
|                  jbird                   |        63 |        66 |        69 |        70 |        73 |        87 |       109 |     13734 |
|                    Δ                     |      -129 |      -134 |      -137 |      -142 |      -148 |      -153 |      -191 |      9004 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        64 |        64 |      9004 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       194 |       202 |       207 |       214 |       222 |       240 |       301 |      4730 |
|                  jbird                   |        65 |        68 |        71 |        72 |        75 |        87 |       105 |     13734 |
|                    Δ                     |      -129 |      -134 |      -136 |      -142 |      -147 |      -153 |      -196 |      9004 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        64 |        65 |      9004 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5200 |      4991 |      4867 |      4719 |      4535 |      4171 |      3337 |      4730 |
|                  jbird                   |     15894 |     15079 |     14575 |     14215 |     13639 |     11567 |      9174 |     13734 |
|                    Δ                     |     10694 |     10088 |      9708 |      9496 |      9104 |      7396 |      5837 |      9004 |
|              Improvement %               |       206 |       202 |       199 |       201 |       201 |       177 |       175 |      9004 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4730 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13734 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9004 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9004 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4730 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13734 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9004 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9004 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4730 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13734 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9004 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9004 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4730 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13734 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9004 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9004 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4730 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13734 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9004 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9004 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4131 |      4133 |      4137 |      4141 |      4153 |      4194 |      4219 |      4730 |
|                  jbird                   |      1707 |      1708 |      1711 |      1712 |      1712 |      1730 |      1782 |     13734 |
|                    Δ                     |     -2424 |     -2425 |     -2426 |     -2429 |     -2441 |     -2464 |     -2437 |      9004 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      9004 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4730 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13734 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9004 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9004 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        74 |        77 |        81 |        81 |        85 |       101 |       124 |     11915 |
|                  jbird                   |        58 |        64 |        68 |        70 |        73 |        85 |       130 |     14010 |
|                    Δ                     |       -16 |       -13 |       -13 |       -11 |       -12 |       -16 |         6 |      2095 |
|              Improvement %               |        22 |        17 |        16 |        14 |        14 |        16 |        -5 |      2095 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        75 |        79 |        82 |        83 |        87 |       100 |       127 |     11915 |
|                  jbird                   |        61 |        66 |        69 |        72 |        75 |        86 |       132 |     14010 |
|                    Δ                     |       -14 |       -13 |       -13 |       -11 |       -12 |       -14 |         5 |      2095 |
|              Improvement %               |        19 |        16 |        16 |        13 |        14 |        14 |        -4 |      2095 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        13 |        12 |        12 |        12 |        10 |         8 |     11915 |
|                  jbird                   |        17 |        16 |        15 |        14 |        14 |        12 |         8 |     14010 |
|                    Δ                     |         3 |         3 |         3 |         2 |         2 |         2 |         0 |      2095 |
|              Improvement %               |        21 |        23 |        25 |        17 |        17 |        20 |         0 |      2095 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11915 |
|                  jbird                   |        30 |        32 |        32 |        32 |        32 |        32 |        32 |     14010 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2095 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      2095 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11915 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14010 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11915 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14010 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11915 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14010 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2095 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2095 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     11915 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14010 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |      2095 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      2095 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2645 |      2646 |      2646 |      2646 |      2646 |      2662 |      2835 |     11915 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1955 |      1971 |      2205 |     14010 |
|                    Δ                     |      -690 |      -691 |      -691 |      -691 |      -691 |      -691 |      -630 |      2095 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        22 |      2095 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11915 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14010 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2095 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2095 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6682 |      6791 |      6865 |      6980 |      7156 |      7295 |      7470 |       145 |
|                  jbird                   |      3329 |      3535 |      3600 |      3680 |      3758 |      3865 |      3885 |       277 |
|                    Δ                     |     -3353 |     -3256 |     -3265 |     -3300 |     -3398 |     -3430 |     -3585 |       132 |
|              Improvement %               |        50 |        48 |        48 |        47 |        47 |        47 |        48 |       132 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6683 |      6787 |      6869 |      6975 |      7152 |      7299 |      7472 |       145 |
|                  jbird                   |      3331 |      3535 |      3602 |      3682 |      3760 |      3871 |      3887 |       277 |
|                    Δ                     |     -3352 |     -3252 |     -3267 |     -3293 |     -3392 |     -3428 |     -3585 |       132 |
|              Improvement %               |        50 |        48 |        48 |        47 |        47 |        47 |        48 |       132 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       150 |       147 |       146 |       143 |       140 |       137 |       134 |       145 |
|                  jbird                   |       300 |       283 |       278 |       272 |       266 |       259 |       257 |       277 |
|                    Δ                     |       150 |       136 |       132 |       129 |       126 |       122 |       123 |       132 |
|              Improvement %               |       100 |        93 |        90 |        90 |        90 |        89 |        92 |       132 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        37 |        38 |        38 |        38 |        38 |        38 |        38 |       145 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       277 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       277 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       277 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       145 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       277 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       132 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       132 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       145 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       277 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       132 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       132 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       210 |       210 |       210 |       210 |       210 |       210 |       210 |       145 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       277 |
|                    Δ                     |       -94 |       -94 |       -94 |       -93 |       -93 |       -93 |       -93 |       132 |
|              Improvement %               |        45 |        45 |        45 |        44 |        44 |        44 |        44 |       132 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       145 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       277 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       132 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       132 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        48 |        50 |        51 |        52 |        66 |       101 |     18558 |
|                  jbird                   |        20 |        21 |        21 |        22 |        22 |        29 |        74 |     40162 |
|                    Δ                     |       -27 |       -27 |       -29 |       -29 |       -30 |       -37 |       -27 |     21604 |
|              Improvement %               |        57 |        56 |        58 |        57 |        58 |        56 |        27 |     21604 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        51 |        53 |        54 |        67 |       102 |     18558 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        32 |        76 |     40162 |
|                    Δ                     |       -27 |       -28 |       -28 |       -29 |       -30 |       -35 |       -26 |     21604 |
|              Improvement %               |        55 |        56 |        55 |        55 |        56 |        52 |        25 |     21604 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        21 |        20 |        19 |        19 |        15 |        10 |     18558 |
|                  jbird                   |        50 |        49 |        47 |        46 |        45 |        35 |        13 |     40162 |
|                    Δ                     |        29 |        28 |        27 |        27 |        26 |        20 |         3 |     21604 |
|              Improvement %               |       138 |       133 |       135 |       142 |       137 |       133 |        30 |     21604 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     18558 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40162 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21604 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21604 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18558 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40162 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21604 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21604 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18558 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40162 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21604 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21604 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18558 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40162 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21604 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21604 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18558 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40162 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     21604 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     21604 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1576 |      1577 |      1577 |      1578 |      1578 |      1593 |      1637 |     18558 |
|                  jbird                   |       556 |       557 |       557 |       558 |       558 |       567 |       603 |     40162 |
|                    Δ                     |     -1020 |     -1020 |     -1020 |     -1020 |     -1020 |     -1026 |     -1034 |     21604 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        63 |     21604 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18558 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40162 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21604 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21604 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        79 |        82 |        85 |        86 |        89 |       105 |       130 |     11288 |
|                  jbird                   |        52 |        55 |        56 |        58 |        60 |        70 |       113 |     16597 |
|                    Δ                     |       -27 |       -27 |       -29 |       -28 |       -29 |       -35 |       -17 |      5309 |
|              Improvement %               |        34 |        33 |        34 |        33 |        33 |        33 |        13 |      5309 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        81 |        83 |        87 |        88 |        90 |       104 |       122 |     11288 |
|                  jbird                   |        53 |        57 |        58 |        59 |        61 |        71 |       116 |     16597 |
|                    Δ                     |       -28 |       -26 |       -29 |       -29 |       -29 |       -33 |        -6 |      5309 |
|              Improvement %               |        35 |        31 |        33 |        33 |        32 |        32 |         5 |      5309 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        12 |        12 |        12 |        11 |        10 |         8 |     11288 |
|                  jbird                   |        19 |        18 |        18 |        17 |        17 |        14 |         9 |     16597 |
|                    Δ                     |         6 |         6 |         6 |         5 |         6 |         4 |         1 |      5309 |
|              Improvement %               |        46 |        50 |        50 |        42 |        55 |        40 |        12 |      5309 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11288 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16597 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5309 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5309 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11288 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16597 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5309 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5309 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11288 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16597 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5309 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5309 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11288 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16597 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5309 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5309 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11288 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16597 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      5309 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      5309 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2562 |      2562 |      2562 |      2562 |      2562 |      2607 |      2753 |     11288 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1755 |     16597 |
|                    Δ                     |     -1000 |      -999 |      -999 |      -999 |      -999 |     -1029 |      -998 |      5309 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        36 |      5309 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11288 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16597 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5309 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5309 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        56 |        57 |        59 |        61 |        63 |        76 |       105 |     15810 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        93 |     26604 |
|                    Δ                     |       -24 |       -24 |       -25 |       -26 |       -27 |       -30 |       -12 |     10794 |
|              Improvement %               |        43 |        42 |        42 |        43 |        43 |        39 |        11 |     10794 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        58 |        59 |        61 |        63 |        65 |        77 |       109 |     15810 |
|                  jbird                   |        34 |        35 |        36 |        36 |        38 |        48 |        96 |     26604 |
|                    Δ                     |       -24 |       -24 |       -25 |       -27 |       -27 |       -29 |       -13 |     10794 |
|              Improvement %               |        41 |        41 |        41 |        43 |        42 |        38 |        12 |     10794 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        17 |        17 |        16 |        16 |        13 |         9 |     15810 |
|                  jbird                   |        31 |        30 |        29 |        29 |        28 |        22 |        11 |     26604 |
|                    Δ                     |        13 |        13 |        12 |        13 |        12 |         9 |         2 |     10794 |
|              Improvement %               |        72 |        76 |        71 |        81 |        75 |        69 |        22 |     10794 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15810 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10794 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10794 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15810 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10794 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10794 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15810 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10794 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10794 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15810 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26604 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     10794 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     10794 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15810 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26604 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |     10794 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     10794 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1553 |      1553 |      1553 |      1553 |      1569 |      1639 |     15810 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       953 |      1018 |     26604 |
|                    Δ                     |      -605 |      -606 |      -605 |      -605 |      -605 |      -616 |      -621 |     10794 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        38 |     10794 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15810 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26604 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     10794 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     10794 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91542 |    122751 |    140415 |    143231 |    147839 |    169599 |    321125 |      7159 |
|                  jbird                   |      7458 |      7711 |      7959 |      8215 |      8423 |     10215 |     42167 |     87837 |
|                    Δ                     |    -84084 |   -115040 |   -132456 |   -135016 |   -139416 |   -159384 |   -278958 |     80678 |
|              Improvement %               |        92 |        94 |        94 |        94 |        94 |        94 |        87 |     80678 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     93334 |    124479 |    142079 |    145023 |    149759 |    166911 |    322834 |      7159 |
|                  jbird                   |      9001 |      9335 |      9631 |      9919 |     10167 |     12543 |     43750 |     87837 |
|                    Δ                     |    -84333 |   -115144 |   -132448 |   -135104 |   -139592 |   -154368 |   -279084 |     80678 |
|              Improvement %               |        90 |        93 |        93 |        93 |        93 |        92 |        86 |     80678 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10924 |      8151 |      7127 |      6983 |      6767 |      5899 |      3114 |      7159 |
|                  jbird                   |    134084 |    129791 |    125695 |    121855 |    118847 |     97983 |     23715 |     87837 |
|                    Δ                     |    123160 |    121640 |    118568 |    114872 |    112080 |     92084 |     20601 |     80678 |
|              Improvement %               |      1127 |      1492 |      1664 |      1645 |      1656 |      1561 |       662 |     80678 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      7159 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     87837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80678 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7159 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80678 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7159 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80678 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7159 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87837 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     80678 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     80678 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      7159 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     87837 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     80678 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     80678 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2041 |      2042 |      2042 |      2042 |      2046 |      2060 |      2074 |      7159 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       238 |     87837 |
|                    Δ                     |     -1836 |     -1837 |     -1837 |     -1837 |     -1841 |     -1850 |     -1836 |     80678 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     80678 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7159 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87837 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     80678 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     80678 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1907 |      1978 |      2019 |      2050 |      2080 |      2218 |      2334 |       494 |
|                  jbird                   |       629 |       651 |       667 |       678 |       694 |       732 |       834 |      1490 |
|                    Δ                     |     -1278 |     -1327 |     -1352 |     -1372 |     -1386 |     -1486 |     -1500 |       996 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        64 |       996 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1909 |      1979 |      2020 |      2050 |      2082 |      2226 |      2327 |       494 |
|                  jbird                   |       631 |       653 |       668 |       680 |       694 |       737 |       832 |      1490 |
|                    Δ                     |     -1278 |     -1326 |     -1352 |     -1370 |     -1388 |     -1489 |     -1495 |       996 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        64 |       996 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       524 |       506 |       495 |       488 |       481 |       451 |       428 |       494 |
|                  jbird                   |      1590 |      1536 |      1501 |      1474 |      1441 |      1366 |      1199 |      1490 |
|                    Δ                     |      1066 |      1030 |      1006 |       986 |       960 |       915 |       771 |       996 |
|              Improvement %               |       203 |       204 |       203 |       202 |       200 |       203 |       180 |       996 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       494 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1490 |
|                    Δ                     |         0 |        -1 |        -1 |         0 |         0 |         0 |         0 |       996 |
|              Improvement %               |         0 |         3 |         3 |         0 |         0 |         0 |         0 |       996 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       494 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       996 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       996 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       494 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       996 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       996 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       494 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1490 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       996 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       996 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       494 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1490 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |       996 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       996 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       494 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1490 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -26 |       -26 |       996 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        60 |        60 |       996 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       494 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1490 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       996 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       996 |

<p>
</details>

