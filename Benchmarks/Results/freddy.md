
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
|                  freddy                  |      2835 |      3183 |      3252 |      3297 |      3320 |      4338 |      4890 |       306 |
|                  jbird                   |       899 |       947 |       974 |       993 |      1008 |      1273 |      6976 |      1006 |
|                    Δ                     |     -1936 |     -2236 |     -2278 |     -2304 |     -2312 |     -3065 |      2086 |       700 |
|              Improvement %               |        68 |        70 |        70 |        70 |        70 |        71 |       -43 |       700 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2837 |      3183 |      3254 |      3297 |      3320 |      4338 |      4894 |       306 |
|                  jbird                   |       901 |       949 |       975 |       994 |      1009 |      1234 |      1431 |      1006 |
|                    Δ                     |     -1936 |     -2234 |     -2279 |     -2303 |     -2311 |     -3104 |     -3463 |       700 |
|              Improvement %               |        68 |        70 |        70 |        70 |        70 |        72 |        71 |       700 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       353 |       314 |       308 |       303 |       301 |       231 |       204 |       306 |
|                  jbird                   |      1112 |      1056 |      1027 |      1008 |       992 |       786 |       143 |      1006 |
|                    Δ                     |       759 |       742 |       719 |       705 |       691 |       555 |       -61 |       700 |
|              Improvement %               |       215 |       236 |       233 |       233 |       230 |       240 |       -30 |       700 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       306 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       306 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       306 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       306 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       306 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1006 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       700 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       700 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        65 |        65 |       306 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1006 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       700 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       700 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       306 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       700 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3130 |      3226 |      3285 |      3328 |      3363 |      3701 |      3776 |       304 |
|                  jbird                   |       990 |      1029 |      1055 |      1070 |      1086 |      1138 |      1236 |       947 |
|                    Δ                     |     -2140 |     -2197 |     -2230 |     -2258 |     -2277 |     -2563 |     -2540 |       643 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        69 |        67 |       643 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3132 |      3224 |      3287 |      3332 |      3361 |      3703 |      3777 |       304 |
|                  jbird                   |       992 |      1031 |      1057 |      1071 |      1087 |      1138 |      1242 |       947 |
|                    Δ                     |     -2140 |     -2193 |     -2230 |     -2261 |     -2274 |     -2565 |     -2535 |       643 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        69 |        67 |       643 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       319 |       310 |       304 |       300 |       297 |       270 |       265 |       304 |
|                  jbird                   |      1010 |       972 |       948 |       935 |       921 |       879 |       809 |       947 |
|                    Δ                     |       691 |       662 |       644 |       635 |       624 |       609 |       544 |       643 |
|              Improvement %               |       217 |       214 |       212 |       212 |       210 |       226 |       205 |       643 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       304 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       947 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       947 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       304 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       947 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       304 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       947 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       643 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       643 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        66 |        66 |        67 |       304 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       947 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       643 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |       643 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       304 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       947 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       643 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       747 |       803 |       826 |       840 |       849 |       873 |       984 |      1209 |
|                  jbird                   |       232 |       242 |       250 |       255 |       267 |       278 |       296 |      3937 |
|                    Δ                     |      -515 |      -561 |      -576 |      -585 |      -582 |      -595 |      -688 |      2728 |
|              Improvement %               |        69 |        70 |        70 |        70 |        69 |        68 |        70 |      2728 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       748 |       806 |       827 |       841 |       850 |       867 |       988 |      1209 |
|                  jbird                   |       234 |       244 |       252 |       257 |       266 |       279 |       299 |      3937 |
|                    Δ                     |      -514 |      -562 |      -575 |      -584 |      -584 |      -588 |      -689 |      2728 |
|              Improvement %               |        69 |        70 |        70 |        69 |        69 |        68 |        70 |      2728 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1340 |      1245 |      1211 |      1191 |      1179 |      1146 |      1016 |      1209 |
|                  jbird                   |      4309 |      4135 |      4001 |      3921 |      3753 |      3597 |      3380 |      3937 |
|                    Δ                     |      2969 |      2890 |      2790 |      2730 |      2574 |      2451 |      2364 |      2728 |
|              Improvement %               |       222 |       232 |       230 |       229 |       218 |       214 |       233 |      2728 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1209 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3937 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3937 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1209 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3937 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1209 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3937 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1209 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3937 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2728 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2728 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16160 |     16163 |     16163 |     16179 |     16220 |     16368 |     16386 |      1209 |
|                  jbird                   |      6453 |      6455 |      6455 |      6459 |      6459 |      6513 |      6632 |      3937 |
|                    Δ                     |     -9707 |     -9708 |     -9708 |     -9720 |     -9761 |     -9855 |     -9754 |      2728 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      2728 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1209 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3937 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2728 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2728 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       782 |       812 |       834 |       846 |       855 |       880 |       990 |      1198 |
|                  jbird                   |       252 |       265 |       271 |       276 |       283 |       299 |       323 |      3636 |
|                    Δ                     |      -530 |      -547 |      -563 |      -570 |      -572 |      -581 |      -667 |      2438 |
|              Improvement %               |        68 |        67 |        68 |        67 |        67 |        66 |        67 |      2438 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       784 |       815 |       835 |       848 |       856 |       879 |       994 |      1198 |
|                  jbird                   |       253 |       267 |       273 |       279 |       285 |       296 |       326 |      3636 |
|                    Δ                     |      -531 |      -548 |      -562 |      -569 |      -571 |      -583 |      -668 |      2438 |
|              Improvement %               |        68 |        67 |        67 |        67 |        67 |        66 |        67 |      2438 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1278 |      1232 |      1200 |      1182 |      1171 |      1136 |      1010 |      1198 |
|                  jbird                   |      3976 |      3777 |      3689 |      3619 |      3531 |      3345 |      3098 |      3636 |
|                    Δ                     |      2698 |      2545 |      2489 |      2437 |      2360 |      2209 |      2088 |      2438 |
|              Improvement %               |       211 |       207 |       207 |       206 |       202 |       194 |       207 |      2438 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1198 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3636 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2438 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2438 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1198 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3636 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2438 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2438 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1198 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3636 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2438 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2438 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1198 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3636 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2438 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2438 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1198 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3636 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2438 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2438 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16436 |     16441 |     16441 |     16458 |     16490 |     16646 |     16675 |      1198 |
|                  jbird                   |      6766 |      6771 |      6771 |      6775 |      6783 |      6824 |      6945 |      3636 |
|                    Δ                     |     -9670 |     -9670 |     -9670 |     -9683 |     -9707 |     -9822 |     -9730 |      2438 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      2438 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1198 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3636 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2438 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2438 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1534 |      1586 |      1628 |      1655 |      1669 |      1716 |      1916 |       615 |
|                  jbird                   |       455 |       478 |       491 |       501 |       509 |       529 |       565 |      2023 |
|                    Δ                     |     -1079 |     -1108 |     -1137 |     -1154 |     -1160 |     -1187 |     -1351 |      1408 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        69 |        71 |      1408 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1532 |      1588 |      1629 |      1655 |      1669 |      1724 |      1919 |       615 |
|                  jbird                   |       457 |       480 |       493 |       503 |       510 |       527 |       564 |      2023 |
|                    Δ                     |     -1075 |     -1108 |     -1136 |     -1152 |     -1159 |     -1197 |     -1355 |      1408 |
|              Improvement %               |        70 |        70 |        70 |        70 |        69 |        69 |        71 |      1408 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       652 |       631 |       614 |       605 |       599 |       583 |       522 |       615 |
|                  jbird                   |      2197 |      2093 |      2036 |      1997 |      1965 |      1892 |      1769 |      2023 |
|                    Δ                     |      1545 |      1462 |      1422 |      1392 |      1366 |      1309 |      1247 |      1408 |
|              Improvement %               |       237 |       232 |       232 |       230 |       228 |       225 |       239 |      1408 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |       615 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2023 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       615 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       615 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       615 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2023 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1408 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       615 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2023 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1408 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1408 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        33 |        33 |       615 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2023 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1408 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        61 |        61 |      1408 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       615 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2023 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1408 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1408 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1494 |      1615 |      1652 |      1674 |      1695 |      1735 |      1928 |       606 |
|                  jbird                   |       497 |       520 |       536 |       542 |       551 |       568 |      1050 |      1862 |
|                    Δ                     |      -997 |     -1095 |     -1116 |     -1132 |     -1144 |     -1167 |      -878 |      1256 |
|              Improvement %               |        67 |        68 |        68 |        68 |        67 |        67 |        46 |      1256 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1496 |      1616 |      1653 |      1675 |      1694 |      1736 |      1930 |       606 |
|                  jbird                   |       499 |       522 |       538 |       544 |       552 |       569 |      1033 |      1862 |
|                    Δ                     |      -997 |     -1094 |     -1115 |     -1131 |     -1142 |     -1167 |      -897 |      1256 |
|              Improvement %               |        67 |        68 |        67 |        68 |        67 |        67 |        46 |      1256 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       669 |       619 |       606 |       597 |       590 |       577 |       519 |       606 |
|                  jbird                   |      2013 |      1922 |      1868 |      1846 |      1816 |      1762 |       953 |      1862 |
|                    Δ                     |      1344 |      1303 |      1262 |      1249 |      1226 |      1185 |       434 |      1256 |
|              Improvement %               |       201 |       211 |       208 |       209 |       208 |       205 |        84 |      1256 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |       606 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1862 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       606 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       606 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1862 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       606 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1862 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       606 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1862 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1256 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1256 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       606 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        14 |        14 |      1862 |
|                    Δ                     |       -20 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |      1256 |
|              Improvement %               |        61 |        58 |        58 |        58 |        58 |        58 |        58 |      1256 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       606 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1862 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1256 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1256 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15901 |     16081 |     16179 |     16327 |     16482 |     18728 |     18728 |        62 |
|                  jbird                   |      4663 |      4911 |      5136 |      5657 |      5886 |      6454 |      6454 |       189 |
|                    Δ                     |    -11238 |    -11170 |    -11043 |    -10670 |    -10596 |    -12274 |    -12274 |       127 |
|              Improvement %               |        71 |        69 |        68 |        65 |        64 |        66 |        66 |       127 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15897 |     16065 |     16179 |     16327 |     16482 |     18734 |     18734 |        62 |
|                  jbird                   |      4664 |      4915 |      5136 |      5657 |      5878 |      6451 |      6460 |       189 |
|                    Δ                     |    -11233 |    -11150 |    -11043 |    -10670 |    -10604 |    -12283 |    -12274 |       127 |
|              Improvement %               |        71 |        69 |        68 |        65 |        64 |        66 |        66 |       127 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        62 |        62 |        61 |        61 |        53 |        53 |        62 |
|                  jbird                   |       214 |       204 |       195 |       177 |       170 |       155 |       155 |       189 |
|                    Δ                     |       151 |       142 |       133 |       116 |       109 |       102 |       102 |       127 |
|              Improvement %               |       240 |       229 |       215 |       190 |       179 |       192 |       192 |       127 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        62 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       189 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |
|              Improvement %               |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       189 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       189 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        62 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       189 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       127 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       127 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       323 |       323 |       323 |       323 |       324 |       325 |       325 |        62 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       129 |       130 |       189 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -195 |      -196 |      -195 |       127 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       127 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       189 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       127 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15955 |     16261 |     16417 |     16581 |     16810 |     18921 |     18921 |        61 |
|                  jbird                   |      5040 |      5263 |      5378 |      5485 |      5562 |      7205 |      8286 |       185 |
|                    Δ                     |    -10915 |    -10998 |    -11039 |    -11096 |    -11248 |    -11716 |    -10635 |       124 |
|              Improvement %               |        68 |        68 |        67 |        67 |        67 |        62 |        56 |       124 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15946 |     16261 |     16417 |     16572 |     16794 |     18922 |     18922 |        61 |
|                  jbird                   |      5041 |      5263 |      5378 |      5485 |      5554 |      6230 |      6629 |       185 |
|                    Δ                     |    -10905 |    -10998 |    -11039 |    -11087 |    -11240 |    -12692 |    -12293 |       124 |
|              Improvement %               |        68 |        68 |        67 |        67 |        67 |        67 |        65 |       124 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        62 |        61 |        60 |        60 |        53 |        53 |        61 |
|                  jbird                   |       198 |       190 |       186 |       182 |       180 |       139 |       121 |       185 |
|                    Δ                     |       135 |       128 |       125 |       122 |       120 |        86 |        68 |       124 |
|              Improvement %               |       214 |       206 |       205 |       203 |       200 |       162 |       128 |       124 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        61 |
|                  jbird                   |        43 |        45 |        45 |        46 |        46 |        46 |        46 |       185 |
|                    Δ                     |        -1 |         0 |         0 |         1 |         1 |         1 |         1 |       124 |
|              Improvement %               |         2 |         0 |         0 |        -2 |        -2 |        -2 |        -2 |       124 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       185 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       185 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        61 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       185 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       124 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       124 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       329 |       329 |       329 |       329 |       329 |       331 |       331 |        61 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       185 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -194 |      -195 |      -195 |       124 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       124 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       185 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       124 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       168 |       198 |       204 |       209 |       211 |       229 |       265 |      4813 |
|                  jbird                   |        59 |        64 |        65 |        65 |        67 |        70 |       117 |     14555 |
|                    Δ                     |      -109 |      -134 |      -139 |      -144 |      -144 |      -159 |      -148 |      9742 |
|              Improvement %               |        65 |        68 |        68 |        69 |        68 |        69 |        56 |      9742 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       170 |       200 |       206 |       211 |       213 |       224 |       268 |      4813 |
|                  jbird                   |        61 |        66 |        66 |        67 |        69 |        73 |        97 |     14555 |
|                    Δ                     |      -109 |      -134 |      -140 |      -144 |      -144 |      -151 |      -171 |      9742 |
|              Improvement %               |        64 |        67 |        68 |        68 |        68 |        67 |        64 |      9742 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5957 |      5055 |      4911 |      4795 |      4735 |      4367 |      3776 |      4813 |
|                  jbird                   |     16902 |     15663 |     15487 |     15287 |     14967 |     14343 |      8523 |     14555 |
|                    Δ                     |     10945 |     10608 |     10576 |     10492 |     10232 |      9976 |      4747 |      9742 |
|              Improvement %               |       184 |       210 |       215 |       219 |       216 |       228 |       126 |      9742 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4813 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14555 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9742 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9742 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4813 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14555 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9742 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9742 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4813 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14555 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9742 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9742 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4813 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14555 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9742 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9742 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4813 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14555 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9742 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9742 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4028 |      4028 |      4033 |      4033 |      4047 |      4090 |      4107 |      4813 |
|                  jbird                   |      1636 |      1637 |      1637 |      1638 |      1638 |      1656 |      1684 |     14555 |
|                    Δ                     |     -2392 |     -2391 |     -2396 |     -2395 |     -2409 |     -2434 |     -2423 |      9742 |
|              Improvement %               |        59 |        59 |        59 |        59 |        60 |        60 |        59 |      9742 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4813 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14555 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9742 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9742 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       190 |       199 |       204 |       209 |       212 |       230 |       262 |      4807 |
|                  jbird                   |        65 |        70 |        70 |        71 |        72 |        74 |       113 |     13502 |
|                    Δ                     |      -125 |      -129 |      -134 |      -138 |      -140 |      -156 |      -149 |      8695 |
|              Improvement %               |        66 |        65 |        66 |        66 |        66 |        68 |        57 |      8695 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       192 |       200 |       205 |       211 |       214 |       224 |       265 |      4807 |
|                  jbird                   |        66 |        71 |        72 |        73 |        73 |        77 |       101 |     13502 |
|                    Δ                     |      -126 |      -129 |      -133 |      -138 |      -141 |      -147 |      -164 |      8695 |
|              Improvement %               |        66 |        64 |        65 |        65 |        66 |        66 |        62 |      8695 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5260 |      5039 |      4915 |      4791 |      4723 |      4351 |      3824 |      4807 |
|                  jbird                   |     15494 |     14359 |     14255 |     14127 |     13991 |     13535 |      8882 |     13502 |
|                    Δ                     |     10234 |      9320 |      9340 |      9336 |      9268 |      9184 |      5058 |      8695 |
|              Improvement %               |       195 |       185 |       190 |       195 |       196 |       211 |       132 |      8695 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4807 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8695 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8695 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4807 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8695 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8695 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4807 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8695 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8695 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4807 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13502 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8695 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8695 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4807 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13502 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8695 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8695 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4096 |      4096 |      4098 |      4098 |      4114 |      4155 |      4176 |      4807 |
|                  jbird                   |      1713 |      1715 |      1715 |      1716 |      1716 |      1734 |      1762 |     13502 |
|                    Δ                     |     -2383 |     -2381 |     -2383 |     -2382 |     -2398 |     -2421 |     -2414 |      8695 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      8695 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4807 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13502 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8695 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8695 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        72 |        76 |        78 |        81 |        81 |        88 |       117 |     12211 |
|                  jbird                   |        64 |        73 |        76 |        78 |        81 |        89 |       184 |     12568 |
|                    Δ                     |        -8 |        -3 |        -2 |        -3 |         0 |         1 |        67 |       357 |
|              Improvement %               |        11 |         4 |         3 |         4 |         0 |        -1 |       -57 |       357 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        73 |        78 |        80 |        83 |        83 |        90 |       120 |     12211 |
|                  jbird                   |        66 |        75 |        78 |        80 |        83 |        90 |       154 |     12568 |
|                    Δ                     |        -7 |        -3 |        -2 |        -3 |         0 |         0 |        34 |       357 |
|              Improvement %               |        10 |         4 |         2 |         4 |         0 |         0 |       -28 |       357 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        13 |        13 |        12 |        12 |        11 |         9 |     12211 |
|                  jbird                   |        16 |        14 |        13 |        13 |        12 |        11 |         5 |     12568 |
|                    Δ                     |         2 |         1 |         0 |         1 |         0 |         0 |        -4 |       357 |
|              Improvement %               |        14 |         8 |         0 |         8 |         0 |         0 |       -44 |       357 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12211 |
|                  jbird                   |        30 |        31 |        32 |        32 |        32 |        32 |        32 |     12568 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |       357 |
|              Improvement %               |         0 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |       357 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12211 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12568 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       357 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       357 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12211 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12568 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       357 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       357 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12211 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12568 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       357 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |       357 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     12211 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12568 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |       357 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |       357 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2646 |      2646 |      2646 |      2646 |      2646 |      2662 |      2850 |     12211 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2206 |     12568 |
|                    Δ                     |      -692 |      -691 |      -691 |      -691 |      -691 |      -692 |      -644 |       357 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        23 |       357 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12211 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12568 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       357 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |       357 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6785 |      6955 |      7041 |      7115 |      7160 |      7397 |      7429 |       142 |
|                  jbird                   |      3449 |      3598 |      3645 |      3701 |      3744 |      3822 |      4047 |       274 |
|                    Δ                     |     -3336 |     -3357 |     -3396 |     -3414 |     -3416 |     -3575 |     -3382 |       132 |
|              Improvement %               |        49 |        48 |        48 |        48 |        48 |        48 |        46 |       132 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6791 |      6951 |      7041 |      7115 |      7160 |      7410 |      7432 |       142 |
|                  jbird                   |      3443 |      3596 |      3650 |      3701 |      3744 |      3824 |      4052 |       274 |
|                    Δ                     |     -3348 |     -3355 |     -3391 |     -3414 |     -3416 |     -3586 |     -3380 |       132 |
|              Improvement %               |        49 |        48 |        48 |        48 |        48 |        48 |        45 |       132 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       147 |       144 |       142 |       141 |       140 |       135 |       135 |       142 |
|                  jbird                   |       290 |       278 |       274 |       270 |       267 |       262 |       247 |       274 |
|                    Δ                     |       143 |       134 |       132 |       129 |       127 |       127 |       112 |       132 |
|              Improvement %               |        97 |        93 |        93 |        91 |        91 |        94 |        83 |       132 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       142 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       142 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       132 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       132 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       142 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       274 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       132 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       132 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       210 |       210 |       210 |       210 |       210 |       211 |       211 |       142 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       117 |       274 |
|                    Δ                     |       -93 |       -93 |       -93 |       -93 |       -93 |       -94 |       -94 |       132 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        45 |        45 |       132 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       142 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       132 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       132 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        48 |        49 |        51 |        52 |        53 |        58 |        79 |     18270 |
|                  jbird                   |        20 |        22 |        23 |        23 |        23 |        24 |        44 |     37924 |
|                    Δ                     |       -28 |       -27 |       -28 |       -29 |       -30 |       -34 |       -35 |     19654 |
|              Improvement %               |        58 |        55 |        55 |        56 |        57 |        59 |        44 |     19654 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        51 |        53 |        54 |        55 |        61 |        76 |     18270 |
|                  jbird                   |        22 |        24 |        24 |        25 |        25 |        27 |        40 |     37924 |
|                    Δ                     |       -27 |       -27 |       -29 |       -29 |       -30 |       -34 |       -36 |     19654 |
|              Improvement %               |        55 |        53 |        55 |        54 |        55 |        56 |        47 |     19654 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        20 |        20 |        19 |        19 |        17 |        13 |     18270 |
|                  jbird                   |        49 |        45 |        44 |        44 |        44 |        41 |        23 |     37924 |
|                    Δ                     |        28 |        25 |        24 |        25 |        25 |        24 |        10 |     19654 |
|              Improvement %               |       133 |       125 |       120 |       132 |       132 |       141 |        77 |     19654 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     18270 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     37924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19654 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19654 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18270 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     37924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19654 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19654 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18270 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     37924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19654 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19654 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18270 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     37924 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     19654 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     19654 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18270 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     37924 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     19654 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     19654 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1577 |      1578 |      1578 |      1578 |      1578 |      1594 |      1635 |     18270 |
|                  jbird                   |       557 |       557 |       557 |       558 |       558 |       568 |       594 |     37924 |
|                    Δ                     |     -1020 |     -1021 |     -1021 |     -1020 |     -1020 |     -1026 |     -1041 |     19654 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        64 |     19654 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18270 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     37924 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     19654 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     19654 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        80 |        83 |        86 |        87 |        88 |        95 |       123 |     11194 |
|                  jbird                   |        52 |        59 |        61 |        62 |        63 |        67 |        91 |     15554 |
|                    Δ                     |       -28 |       -24 |       -25 |       -25 |       -25 |       -28 |       -32 |      4360 |
|              Improvement %               |        35 |        29 |        29 |        29 |        28 |        29 |        26 |      4360 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        82 |        85 |        88 |        89 |        89 |        98 |       119 |     11194 |
|                  jbird                   |        54 |        61 |        63 |        64 |        65 |        69 |        94 |     15554 |
|                    Δ                     |       -28 |       -24 |       -25 |       -25 |       -24 |       -29 |       -25 |      4360 |
|              Improvement %               |        34 |        28 |        28 |        28 |        27 |        30 |        21 |      4360 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        11 |        11 |        10 |         8 |     11194 |
|                  jbird                   |        19 |        17 |        16 |        16 |        16 |        15 |        11 |     15554 |
|                    Δ                     |         7 |         5 |         4 |         5 |         5 |         5 |         3 |      4360 |
|              Improvement %               |        58 |        42 |        33 |        45 |        45 |        50 |        38 |      4360 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11194 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15554 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4360 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4360 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11194 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15554 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4360 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4360 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11194 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15554 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4360 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4360 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11194 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     15554 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      4360 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      4360 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11194 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     15554 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      4360 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      4360 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2560 |      2562 |      2562 |      2562 |      2562 |      2605 |      2761 |     11194 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1781 |     15554 |
|                    Δ                     |      -998 |      -999 |      -999 |      -999 |      -999 |     -1027 |      -980 |      4360 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        35 |      4360 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11194 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     15554 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      4360 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      4360 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        56 |        58 |        60 |        61 |        62 |        68 |      4606 |     15647 |
|                  jbird                   |        33 |        36 |        37 |        38 |        39 |        44 |        77 |     24356 |
|                    Δ                     |       -23 |       -22 |       -23 |       -23 |       -23 |       -24 |     -4529 |      8709 |
|              Improvement %               |        41 |        38 |        38 |        38 |        37 |        35 |        98 |      8709 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        58 |        59 |        62 |        63 |        64 |        71 |       139 |     15647 |
|                  jbird                   |        35 |        38 |        39 |        40 |        41 |        46 |        78 |     24356 |
|                    Δ                     |       -23 |       -21 |       -23 |       -23 |       -23 |       -25 |       -61 |      8709 |
|              Improvement %               |        40 |        36 |        37 |        37 |        36 |        35 |        44 |      8709 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        17 |        17 |        16 |        16 |        15 |         0 |     15647 |
|                  jbird                   |        30 |        28 |        27 |        26 |        26 |        23 |        13 |     24356 |
|                    Δ                     |        12 |        11 |        10 |        10 |        10 |         8 |        13 |      8709 |
|              Improvement %               |        67 |        65 |        59 |        62 |        62 |        53 |         0 |      8709 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     15647 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24356 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      8709 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      8709 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15647 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24356 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8709 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8709 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15647 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24356 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8709 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8709 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15647 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24356 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      8709 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8709 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15647 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24356 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      8709 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      8709 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1552 |      1552 |      1552 |      1553 |      1569 |      1622 |     15647 |
|                  jbird                   |       947 |       947 |       947 |       948 |       948 |       948 |      1018 |     24356 |
|                    Δ                     |      -605 |      -605 |      -605 |      -604 |      -605 |      -621 |      -604 |      8709 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        40 |        37 |      8709 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15647 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24356 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      8709 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8709 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91917 |    139135 |    141311 |    144127 |    148607 |    163327 |    181292 |      6942 |
|                  jbird                   |      7500 |      8255 |      8375 |      8463 |      8583 |      8959 |     31542 |     84006 |
|                    Δ                     |    -84417 |   -130880 |   -132936 |   -135664 |   -140024 |   -154368 |   -149750 |     77064 |
|              Improvement %               |        92 |        94 |        94 |        94 |        94 |        95 |        83 |     77064 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        94 |       141 |       143 |       146 |       150 |       160 |       173 |      6942 |
|                  jbird                   |         9 |        10 |        10 |        10 |        11 |        11 |        27 |     84006 |
|                    Δ                     |       -85 |      -131 |      -133 |      -136 |      -139 |      -149 |      -146 |     77064 |
|              Improvement %               |        90 |        93 |        93 |        93 |        93 |        93 |        84 |     77064 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10879 |      7191 |      7083 |      6947 |      6735 |      6127 |      5516 |      6942 |
|                  jbird                   |    133333 |    121215 |    119423 |    118271 |    116543 |    111679 |     31704 |     84006 |
|                    Δ                     |    122454 |    114024 |    112340 |    111324 |    109808 |    105552 |     26188 |     77064 |
|              Improvement %               |      1126 |      1586 |      1586 |      1602 |      1630 |      1723 |       475 |     77064 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      6942 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77064 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77064 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6942 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77064 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77064 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6942 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84006 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77064 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     77064 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      6942 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84006 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     77064 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     77064 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      6942 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84006 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     77064 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     77064 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2039 |      2040 |      2040 |      2040 |      2044 |      2057 |      2079 |      6942 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       245 |     84006 |
|                    Δ                     |     -1834 |     -1835 |     -1835 |     -1835 |     -1839 |     -1847 |     -1834 |     77064 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        88 |     77064 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      6942 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84006 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     77064 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     77064 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1900 |      1970 |      2011 |      2040 |      2062 |      2126 |      2222 |       498 |
|                  jbird                   |       628 |       669 |       677 |       686 |       698 |       768 |      1310 |      1464 |
|                    Δ                     |     -1272 |     -1301 |     -1334 |     -1354 |     -1364 |     -1358 |      -912 |       966 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        64 |        41 |       966 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1901 |      1972 |      2010 |      2040 |      2064 |      2128 |      2225 |       498 |
|                  jbird                   |       630 |       671 |       679 |       688 |       698 |       763 |      1105 |      1464 |
|                    Δ                     |     -1271 |     -1301 |     -1331 |     -1352 |     -1366 |     -1365 |     -1120 |       966 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        64 |        50 |       966 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       526 |       508 |       497 |       490 |       485 |       471 |       450 |       498 |
|                  jbird                   |      1592 |      1496 |      1478 |      1458 |      1433 |      1302 |       763 |      1464 |
|                    Δ                     |      1066 |       988 |       981 |       968 |       948 |       831 |       313 |       966 |
|              Improvement %               |       203 |       194 |       197 |       198 |       195 |       176 |        70 |       966 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       498 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       966 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       966 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       498 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       966 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       966 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       498 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       966 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       966 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       498 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1464 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       966 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       966 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       498 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1464 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |       966 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       966 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        42 |        42 |        42 |        42 |        42 |        43 |        43 |       498 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1464 |
|                    Δ                     |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |       966 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        60 |        60 |       966 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       498 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1464 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       966 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       966 |

<p>
</details>

