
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
|                  freddy                  |      2580 |      3058 |      3129 |      3183 |      3258 |      4817 |      5616 |       318 |
|                  jbird                   |       872 |       902 |       913 |       933 |       953 |      1176 |      7407 |      1070 |
|                    Δ                     |     -1708 |     -2156 |     -2216 |     -2250 |     -2305 |     -3641 |      1791 |       752 |
|              Improvement %               |        66 |        71 |        71 |        71 |        71 |        76 |       -32 |       752 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2582 |      3058 |      3131 |      3185 |      3258 |      4825 |      5620 |       318 |
|                  jbird                   |       874 |       904 |       915 |       933 |       954 |      1172 |      1387 |      1070 |
|                    Δ                     |     -1708 |     -2154 |     -2216 |     -2252 |     -2304 |     -3653 |     -4233 |       752 |
|              Improvement %               |        66 |        70 |        71 |        71 |        71 |        76 |        75 |       752 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       388 |       327 |       320 |       314 |       307 |       208 |       178 |       318 |
|                  jbird                   |      1147 |      1109 |      1095 |      1072 |      1049 |       851 |       135 |      1070 |
|                    Δ                     |       759 |       782 |       775 |       758 |       742 |       643 |       -43 |       752 |
|              Improvement %               |       196 |       239 |       242 |       241 |       242 |       309 |       -24 |       752 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       318 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1070 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       318 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1070 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       318 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1070 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       318 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1070 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       318 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1070 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       752 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       752 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        66 |        66 |        66 |       318 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1070 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       -40 |       752 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        61 |       752 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       318 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1070 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       752 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2853 |      3105 |      3172 |      3240 |      3291 |      3693 |      3936 |       315 |
|                  jbird                   |       966 |       997 |      1011 |      1031 |      1052 |      1099 |      1224 |       980 |
|                    Δ                     |     -1887 |     -2108 |     -2161 |     -2209 |     -2239 |     -2594 |     -2712 |       665 |
|              Improvement %               |        66 |        68 |        68 |        68 |        68 |        70 |        69 |       665 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2854 |      3105 |      3172 |      3240 |      3291 |      3690 |      3939 |       315 |
|                  jbird                   |       967 |       999 |      1013 |      1032 |      1052 |      1098 |      1227 |       980 |
|                    Δ                     |     -1887 |     -2106 |     -2159 |     -2208 |     -2239 |     -2592 |     -2712 |       665 |
|              Improvement %               |        66 |        68 |        68 |        68 |        68 |        70 |        69 |       665 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       351 |       322 |       315 |       309 |       304 |       271 |       254 |       315 |
|                  jbird                   |      1036 |      1003 |       989 |       970 |       951 |       910 |       817 |       980 |
|                    Δ                     |       685 |       681 |       674 |       661 |       647 |       639 |       563 |       665 |
|              Improvement %               |       195 |       211 |       214 |       214 |       213 |       236 |       222 |       665 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       315 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       980 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       315 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       980 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       315 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       980 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       315 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       980 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       315 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       980 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       665 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       665 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        67 |        67 |        67 |       315 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       980 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       -39 |       665 |
|              Improvement %               |        59 |        59 |        59 |        59 |        60 |        60 |        58 |       665 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       315 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       980 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       688 |       716 |       762 |       795 |       817 |       868 |      1020 |      1309 |
|                  jbird                   |       226 |       232 |       234 |       239 |       247 |       270 |       325 |      4161 |
|                    Δ                     |      -462 |      -484 |      -528 |      -556 |      -570 |      -598 |      -695 |      2852 |
|              Improvement %               |        67 |        68 |        69 |        70 |        70 |        69 |        68 |      2852 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       690 |       718 |       764 |       796 |       818 |       869 |      1023 |      1309 |
|                  jbird                   |       227 |       234 |       236 |       240 |       249 |       270 |       326 |      4161 |
|                    Δ                     |      -463 |      -484 |      -528 |      -556 |      -569 |      -599 |      -697 |      2852 |
|              Improvement %               |        67 |        67 |        69 |        70 |        70 |        69 |        68 |      2852 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1454 |      1397 |      1312 |      1258 |      1224 |      1152 |       981 |      1309 |
|                  jbird                   |      4428 |      4311 |      4279 |      4195 |      4049 |      3711 |      3079 |      4161 |
|                    Δ                     |      2974 |      2914 |      2967 |      2937 |      2825 |      2559 |      2098 |      2852 |
|              Improvement %               |       205 |       209 |       226 |       233 |       231 |       222 |       214 |      2852 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      1309 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4161 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1309 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4161 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2852 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1309 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4161 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2852 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2852 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16334 |     16343 |     16343 |     16359 |     16392 |     16482 |     16615 |      1309 |
|                  jbird                   |      6469 |      6472 |      6472 |      6476 |      6488 |      6525 |      6667 |      4161 |
|                    Δ                     |     -9865 |     -9871 |     -9871 |     -9883 |     -9904 |     -9957 |     -9948 |      2852 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      2852 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1309 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4161 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2852 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2852 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       708 |       788 |       798 |       813 |       828 |       869 |       993 |      1242 |
|                  jbird                   |       247 |       252 |       258 |       267 |       278 |       298 |       318 |      3771 |
|                    Δ                     |      -461 |      -536 |      -540 |      -546 |      -550 |      -571 |      -675 |      2529 |
|              Improvement %               |        65 |        68 |        68 |        67 |        66 |        66 |        68 |      2529 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       710 |       790 |       800 |       814 |       828 |       867 |       996 |      1242 |
|                  jbird                   |       249 |       254 |       260 |       269 |       279 |       298 |       319 |      3771 |
|                    Δ                     |      -461 |      -536 |      -540 |      -545 |      -549 |      -569 |      -677 |      2529 |
|              Improvement %               |        65 |        68 |        68 |        67 |        66 |        66 |        68 |      2529 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1413 |      1269 |      1253 |      1231 |      1208 |      1151 |      1007 |      1242 |
|                  jbird                   |      4047 |      3965 |      3881 |      3751 |      3601 |      3357 |      3147 |      3771 |
|                    Δ                     |      2634 |      2696 |      2628 |      2520 |      2393 |      2206 |      2140 |      2529 |
|              Improvement %               |       186 |       212 |       210 |       205 |       198 |       192 |       213 |      2529 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      1242 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3771 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2529 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      2529 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1242 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3771 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2529 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2529 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1242 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3771 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2529 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2529 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1242 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3771 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2529 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2529 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1242 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3771 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2529 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2529 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16609 |     16613 |     16613 |     16630 |     16663 |     16810 |     16845 |      1242 |
|                  jbird                   |      6782 |      6783 |      6787 |      6791 |      6803 |      6844 |      6971 |      3771 |
|                    Δ                     |     -9827 |     -9830 |     -9826 |     -9839 |     -9860 |     -9966 |     -9874 |      2529 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2529 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1242 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3771 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2529 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2529 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1411 |      1575 |      1598 |      1624 |      1647 |      1742 |      1934 |       625 |
|                  jbird                   |       449 |       463 |       477 |       495 |       513 |       553 |       617 |      2058 |
|                    Δ                     |      -962 |     -1112 |     -1121 |     -1129 |     -1134 |     -1189 |     -1317 |      1433 |
|              Improvement %               |        68 |        71 |        70 |        70 |        69 |        68 |        68 |      1433 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1413 |      1577 |      1598 |      1625 |      1645 |      1739 |      1937 |       625 |
|                  jbird                   |       451 |       464 |       479 |       496 |       514 |       552 |       614 |      2058 |
|                    Δ                     |      -962 |     -1113 |     -1119 |     -1129 |     -1131 |     -1187 |     -1323 |      1433 |
|              Improvement %               |        68 |        71 |        70 |        69 |        69 |        68 |        68 |      1433 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       709 |       635 |       626 |       616 |       607 |       574 |       517 |       625 |
|                  jbird                   |      2226 |      2163 |      2097 |      2023 |      1950 |      1808 |      1620 |      2058 |
|                    Δ                     |      1517 |      1528 |      1471 |      1407 |      1343 |      1234 |      1103 |      1433 |
|              Improvement %               |       214 |       241 |       235 |       228 |       221 |       215 |       213 |      1433 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |       625 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      2058 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1433 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       625 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2058 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1433 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       625 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2058 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1433 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       625 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2058 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1433 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       625 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2058 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1433 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1433 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       625 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2058 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1433 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      1433 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       625 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2058 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1433 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1422 |      1578 |      1598 |      1631 |      1656 |      1754 |      1913 |       623 |
|                  jbird                   |       495 |       505 |       516 |       536 |       549 |       583 |       625 |      1902 |
|                    Δ                     |      -927 |     -1073 |     -1082 |     -1095 |     -1107 |     -1171 |     -1288 |      1279 |
|              Improvement %               |        65 |        68 |        68 |        67 |        67 |        67 |        67 |      1279 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1424 |      1580 |      1601 |      1631 |      1658 |      1748 |      1916 |       623 |
|                  jbird                   |       497 |       507 |       518 |       536 |       550 |       582 |       618 |      1902 |
|                    Δ                     |      -927 |     -1073 |     -1083 |     -1095 |     -1108 |     -1166 |     -1298 |      1279 |
|              Improvement %               |        65 |        68 |        68 |        67 |        67 |        67 |        68 |      1279 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       703 |       634 |       626 |       613 |       604 |       570 |       523 |       623 |
|                  jbird                   |      2020 |      1980 |      1937 |      1869 |      1823 |      1717 |      1601 |      1902 |
|                    Δ                     |      1317 |      1346 |      1311 |      1256 |      1219 |      1147 |      1078 |      1279 |
|              Improvement %               |       187 |       212 |       209 |       205 |       202 |       201 |       206 |      1279 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |       623 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      1902 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       623 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1902 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       623 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1902 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       623 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1902 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       623 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1902 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1279 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1279 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       623 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1902 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1279 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        59 |        59 |      1279 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       623 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1902 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1279 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14729 |     15450 |     15639 |     15835 |     16097 |     18605 |     18605 |        64 |
|                  jbird                   |      4485 |      4628 |      4690 |      4784 |      4907 |      5173 |      5187 |       212 |
|                    Δ                     |    -10244 |    -10822 |    -10949 |    -11051 |    -11190 |    -13432 |    -13418 |       148 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        72 |        72 |       148 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14728 |     15442 |     15630 |     15827 |     16097 |     18604 |     18604 |        64 |
|                  jbird                   |      4487 |      4628 |      4686 |      4780 |      4903 |      5173 |      5189 |       212 |
|                    Δ                     |    -10241 |    -10814 |    -10944 |    -11047 |    -11194 |    -13431 |    -13415 |       148 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        72 |        72 |       148 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        68 |        65 |        64 |        63 |        62 |        54 |        54 |        64 |
|                  jbird                   |       223 |       216 |       213 |       209 |       204 |       193 |       193 |       212 |
|                    Δ                     |       155 |       151 |       149 |       146 |       142 |       139 |       139 |       148 |
|              Improvement %               |       228 |       232 |       233 |       232 |       229 |       257 |       257 |       148 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        44 |        44 |        44 |        44 |        44 |        44 |        64 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       212 |
|                    Δ                     |        -1 |         1 |         1 |         1 |         1 |         1 |         1 |       148 |
|              Improvement %               |         2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       148 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        64 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        64 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        64 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        64 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       212 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       148 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       148 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       327 |       327 |       327 |       327 |       327 |       329 |       329 |        64 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       130 |       212 |
|                    Δ                     |      -198 |      -198 |      -198 |      -198 |      -198 |      -199 |      -199 |       148 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        60 |        60 |       148 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        64 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14754 |     15622 |     15835 |     15983 |     16171 |     18870 |     18870 |        63 |
|                  jbird                   |      4914 |      5042 |      5132 |      5255 |      5407 |      5526 |      5548 |       194 |
|                    Δ                     |     -9840 |    -10580 |    -10703 |    -10728 |    -10764 |    -13344 |    -13322 |       131 |
|              Improvement %               |        67 |        68 |        68 |        67 |        67 |        71 |        71 |       131 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14751 |     15614 |     15827 |     15974 |     16163 |     18858 |     18858 |        63 |
|                  jbird                   |      4917 |      5042 |      5124 |      5259 |      5403 |      5526 |      5541 |       194 |
|                    Δ                     |     -9834 |    -10572 |    -10703 |    -10715 |    -10760 |    -13332 |    -13317 |       131 |
|              Improvement %               |        67 |        68 |        68 |        67 |        67 |        71 |        71 |       131 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        68 |        64 |        63 |        63 |        62 |        53 |        53 |        63 |
|                  jbird                   |       203 |       198 |       195 |       190 |       185 |       181 |       180 |       194 |
|                    Δ                     |       135 |       134 |       132 |       127 |       123 |       128 |       127 |       131 |
|              Improvement %               |       199 |       209 |       210 |       202 |       198 |       242 |       240 |       131 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        44 |        44 |        44 |        44 |        44 |        44 |        63 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       194 |
|                    Δ                     |        -1 |         1 |         1 |         1 |         1 |         1 |         1 |       131 |
|              Improvement %               |         2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       131 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       194 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       194 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       194 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        63 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       194 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       131 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       131 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       332 |       332 |       332 |       332 |       333 |       334 |       334 |        63 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       194 |
|                    Δ                     |      -197 |      -197 |      -197 |      -197 |      -198 |      -198 |      -198 |       131 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       131 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       194 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       131 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       175 |       194 |       197 |       200 |       206 |       230 |       304 |      4954 |
|                  jbird                   |        59 |        60 |        61 |        62 |        64 |        78 |       105 |     15233 |
|                    Δ                     |      -116 |      -134 |      -136 |      -138 |      -142 |      -152 |      -199 |     10279 |
|              Improvement %               |        66 |        69 |        69 |        69 |        69 |        66 |        65 |     10279 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       177 |       196 |       199 |       202 |       208 |       227 |       306 |      4954 |
|                  jbird                   |        61 |        62 |        63 |        64 |        66 |        80 |        97 |     15233 |
|                    Δ                     |      -116 |      -134 |      -136 |      -138 |      -142 |      -147 |      -209 |     10279 |
|              Improvement %               |        66 |        68 |        68 |        68 |        68 |        65 |        68 |     10279 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5708 |      5151 |      5079 |      4995 |      4855 |      4355 |      3285 |      4954 |
|                  jbird                   |     16997 |     16543 |     16367 |     16087 |     15519 |     12839 |      9562 |     15233 |
|                    Δ                     |     11289 |     11392 |     11288 |     11092 |     10664 |      8484 |      6277 |     10279 |
|              Improvement %               |       198 |       221 |       222 |       222 |       220 |       195 |       191 |     10279 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        30 |        30 |        30 |        30 |        30 |        30 |      4954 |
|                  jbird                   |        30 |        30 |        31 |        31 |        31 |        31 |        31 |     15233 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |     10279 |
|              Improvement %               |         0 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |     10279 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4954 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15233 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10279 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4954 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15233 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10279 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4954 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15233 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10279 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10279 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4954 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15233 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     10279 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10279 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4071 |      4071 |      4071 |      4071 |      4088 |      4131 |      4163 |      4954 |
|                  jbird                   |      1639 |      1640 |      1640 |      1641 |      1641 |      1659 |      1702 |     15233 |
|                    Δ                     |     -2432 |     -2431 |     -2431 |     -2430 |     -2447 |     -2472 |     -2461 |     10279 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |     10279 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4954 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15233 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10279 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10279 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       177 |       196 |       198 |       201 |       207 |       231 |       296 |      4910 |
|                  jbird                   |        63 |        66 |        66 |        69 |        70 |        85 |       106 |     14057 |
|                    Δ                     |      -114 |      -130 |      -132 |      -132 |      -137 |      -146 |      -190 |      9147 |
|              Improvement %               |        64 |        66 |        67 |        66 |        66 |        63 |        64 |      9147 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       179 |       198 |       200 |       203 |       210 |       229 |       298 |      4910 |
|                  jbird                   |        65 |        67 |        68 |        71 |        72 |        86 |       100 |     14057 |
|                    Δ                     |      -114 |      -131 |      -132 |      -132 |      -138 |      -143 |      -198 |      9147 |
|              Improvement %               |        64 |        66 |        66 |        65 |        66 |        62 |        66 |      9147 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5635 |      5107 |      5051 |      4967 |      4823 |      4327 |      3379 |      4910 |
|                  jbird                   |     15769 |     15263 |     15063 |     14495 |     14231 |     11839 |      9393 |     14057 |
|                    Δ                     |     10134 |     10156 |     10012 |      9528 |      9408 |      7512 |      6014 |      9147 |
|              Improvement %               |       180 |       199 |       198 |       192 |       195 |       174 |       178 |      9147 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        30 |        30 |        30 |        30 |        30 |        30 |      4910 |
|                  jbird                   |        30 |        30 |        30 |        31 |        31 |        31 |        31 |     14057 |
|                    Δ                     |         0 |         0 |         0 |         1 |         1 |         1 |         1 |      9147 |
|              Improvement %               |         0 |         0 |         0 |        -3 |        -3 |        -3 |        -3 |      9147 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4910 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14057 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9147 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9147 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4910 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14057 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9147 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9147 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4910 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14057 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9147 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9147 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4910 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14057 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9147 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9147 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4140 |      4141 |      4141 |      4145 |      4157 |      4198 |      4216 |      4910 |
|                  jbird                   |      1717 |      1718 |      1718 |      1719 |      1721 |      1736 |      1767 |     14057 |
|                    Δ                     |     -2423 |     -2423 |     -2423 |     -2426 |     -2436 |     -2462 |     -2449 |      9147 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      9147 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4910 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14057 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9147 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9147 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        72 |        76 |        77 |        81 |        82 |        98 |       135 |     12211 |
|                  jbird                   |        59 |        62 |        64 |        68 |        70 |        82 |       144 |     14518 |
|                    Δ                     |       -13 |       -14 |       -13 |       -13 |       -12 |       -16 |         9 |      2307 |
|              Improvement %               |        18 |        18 |        17 |        16 |        15 |        16 |        -7 |      2307 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        73 |        78 |        79 |        82 |        83 |        97 |       139 |     12211 |
|                  jbird                   |        61 |        64 |        66 |        70 |        72 |        83 |       145 |     14518 |
|                    Δ                     |       -12 |       -14 |       -13 |       -12 |       -11 |       -14 |         6 |      2307 |
|              Improvement %               |        16 |        18 |        16 |        15 |        13 |        14 |        -4 |      2307 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        13 |        13 |        12 |        12 |        10 |         7 |     12211 |
|                  jbird                   |        17 |        16 |        16 |        15 |        14 |        12 |         7 |     14518 |
|                    Δ                     |         3 |         3 |         3 |         3 |         2 |         2 |         0 |      2307 |
|              Improvement %               |        21 |        23 |        23 |        25 |        17 |        20 |         0 |      2307 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12211 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12211 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12211 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2307 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12211 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14518 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2307 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2307 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     12211 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14518 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |      2307 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      2307 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2646 |      2646 |      2646 |      2646 |      2646 |      2662 |      2853 |     12211 |
|                  jbird                   |      1983 |      1983 |      1983 |      1983 |      1983 |      1999 |      2268 |     14518 |
|                    Δ                     |      -663 |      -663 |      -663 |      -663 |      -663 |      -663 |      -585 |      2307 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        21 |      2307 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12211 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14518 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2307 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2307 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6749 |      6869 |      6971 |      7045 |      7152 |      7574 |      7574 |       144 |
|                  jbird                   |      3619 |      3750 |      3844 |      3940 |      4000 |      4090 |      4296 |       260 |
|                    Δ                     |     -3130 |     -3119 |     -3127 |     -3105 |     -3152 |     -3484 |     -3278 |       116 |
|              Improvement %               |        46 |        45 |        45 |        44 |        44 |        46 |        43 |       116 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6748 |      6861 |      6967 |      7041 |      7160 |      7565 |      7566 |       144 |
|                  jbird                   |      3621 |      3752 |      3842 |      3938 |      3994 |      4094 |      4289 |       260 |
|                    Δ                     |     -3127 |     -3109 |     -3125 |     -3103 |     -3166 |     -3471 |     -3277 |       116 |
|              Improvement %               |        46 |        45 |        45 |        44 |        44 |        46 |        43 |       116 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       148 |       146 |       143 |       142 |       140 |       132 |       132 |       144 |
|                  jbird                   |       276 |       267 |       260 |       254 |       250 |       245 |       233 |       260 |
|                    Δ                     |       128 |       121 |       117 |       112 |       110 |       113 |       101 |       116 |
|              Improvement %               |        86 |        83 |        82 |        79 |        79 |        86 |        77 |       116 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       144 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       260 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       144 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       260 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       144 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       260 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       116 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       144 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       260 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       116 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       116 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       144 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       260 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       116 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       116 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       210 |       210 |       210 |       210 |       210 |       211 |       211 |       144 |
|                  jbird                   |       132 |       132 |       132 |       132 |       132 |       133 |       133 |       260 |
|                    Δ                     |       -78 |       -78 |       -78 |       -78 |       -78 |       -78 |       -78 |       116 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       116 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       144 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       260 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       116 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       116 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        48 |        49 |        49 |        50 |        52 |        64 |       111 |     18663 |
|                  jbird                   |        20 |        21 |        21 |        22 |        23 |        32 |        65 |     40099 |
|                    Δ                     |       -28 |       -28 |       -28 |       -28 |       -29 |       -32 |       -46 |     21436 |
|              Improvement %               |        58 |        57 |        57 |        56 |        56 |        50 |        41 |     21436 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        51 |        52 |        54 |        66 |       113 |     18663 |
|                  jbird                   |        22 |        22 |        23 |        23 |        24 |        34 |        57 |     40099 |
|                    Δ                     |       -27 |       -28 |       -28 |       -29 |       -30 |       -32 |       -56 |     21436 |
|              Improvement %               |        55 |        56 |        55 |        56 |        56 |        48 |        50 |     21436 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        21 |        20 |        20 |        19 |        16 |         9 |     18663 |
|                  jbird                   |        49 |        48 |        47 |        46 |        44 |        31 |        15 |     40099 |
|                    Δ                     |        28 |        27 |        27 |        26 |        25 |        15 |         6 |     21436 |
|              Improvement %               |       133 |       129 |       135 |       130 |       132 |        94 |        67 |     21436 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     18663 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     40099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21436 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21436 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18663 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21436 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21436 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18663 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21436 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21436 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18663 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40099 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21436 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21436 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18663 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40099 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     21436 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     21436 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1578 |      1579 |      1579 |      1579 |      1579 |      1596 |      1644 |     18663 |
|                  jbird                   |       557 |       557 |       557 |       558 |       558 |       568 |       596 |     40099 |
|                    Δ                     |     -1021 |     -1022 |     -1022 |     -1021 |     -1021 |     -1028 |     -1048 |     21436 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        64 |     21436 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18663 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40099 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21436 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21436 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        77 |        79 |        81 |        83 |        87 |       103 |       167 |     11695 |
|                  jbird                   |        50 |        52 |        53 |        53 |        55 |        66 |       103 |     17673 |
|                    Δ                     |       -27 |       -27 |       -28 |       -30 |       -32 |       -37 |       -64 |      5978 |
|              Improvement %               |        35 |        34 |        35 |        36 |        37 |        36 |        38 |      5978 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        78 |        80 |        82 |        85 |        89 |       102 |       199 |     11695 |
|                  jbird                   |        52 |        54 |        54 |        55 |        57 |        68 |       106 |     17673 |
|                    Δ                     |       -26 |       -26 |       -28 |       -30 |       -32 |       -34 |       -93 |      5978 |
|              Improvement %               |        33 |        32 |        34 |        35 |        36 |        33 |        47 |      5978 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        12 |        12 |        12 |        10 |         6 |     11695 |
|                  jbird                   |        20 |        19 |        19 |        19 |        18 |        15 |        10 |     17673 |
|                    Δ                     |         7 |         6 |         7 |         7 |         6 |         5 |         4 |      5978 |
|              Improvement %               |        54 |        46 |        58 |        58 |        50 |        50 |        67 |      5978 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11695 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     17673 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5978 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11695 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17673 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5978 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11695 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17673 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5978 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11695 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17673 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5978 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5978 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11695 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17673 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      5978 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      5978 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2563 |      2564 |      2564 |      2564 |      2568 |      2609 |      2772 |     11695 |
|                  jbird                   |      1626 |      1626 |      1626 |      1626 |      1626 |      1638 |      1815 |     17673 |
|                    Δ                     |      -937 |      -938 |      -938 |      -938 |      -942 |      -971 |      -957 |      5978 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        35 |      5978 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11695 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17673 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5978 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5978 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        57 |        58 |        59 |        60 |        61 |        77 |       102 |     15868 |
|                  jbird                   |        41 |        43 |        43 |        44 |        47 |        57 |        92 |     21066 |
|                    Δ                     |       -16 |       -15 |       -16 |       -16 |       -14 |       -20 |       -10 |      5198 |
|              Improvement %               |        28 |        26 |        27 |        27 |        23 |        26 |        10 |      5198 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        59 |        60 |        60 |        62 |        63 |        78 |       101 |     15868 |
|                  jbird                   |        43 |        45 |        45 |        46 |        49 |        59 |        95 |     21066 |
|                    Δ                     |       -16 |       -15 |       -15 |       -16 |       -14 |       -19 |        -6 |      5198 |
|              Improvement %               |        27 |        25 |        25 |        26 |        22 |        24 |         6 |      5198 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        17 |        17 |        17 |        16 |        13 |        10 |     15868 |
|                  jbird                   |        24 |        23 |        23 |        23 |        21 |        18 |        11 |     21066 |
|                    Δ                     |         6 |         6 |         6 |         6 |         5 |         5 |         1 |      5198 |
|              Improvement %               |        33 |        35 |        35 |        35 |        31 |        38 |        10 |      5198 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     15868 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     21066 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5198 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15868 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21066 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5198 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15868 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21066 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5198 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5198 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15868 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     21066 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      5198 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      5198 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15868 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     21066 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      5198 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      5198 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1553 |      1553 |      1553 |      1553 |      1569 |      1623 |     15868 |
|                  jbird                   |      1134 |      1135 |      1135 |      1135 |      1135 |      1147 |      1206 |     21066 |
|                    Δ                     |      -418 |      -418 |      -418 |      -418 |      -418 |      -422 |      -417 |      5198 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        26 |      5198 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15868 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     21066 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      5198 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      5198 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91000 |    110719 |    112127 |    113919 |    119487 |    150527 |    286000 |      8563 |
|                  jbird                   |      7458 |      7667 |      7711 |      7919 |      8127 |     12423 |     40625 |     90139 |
|                    Δ                     |    -83542 |   -103052 |   -104416 |   -106000 |   -111360 |   -138104 |   -245375 |     81576 |
|              Improvement %               |        92 |        93 |        93 |        93 |        93 |        92 |        86 |     81576 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     92582 |    112383 |    113791 |    115519 |    121407 |    148479 |    287874 |      8563 |
|                  jbird                   |      9000 |      9255 |      9335 |      9543 |      9791 |     14959 |     36875 |     90139 |
|                    Δ                     |    -83582 |   -103128 |   -104456 |   -105976 |   -111616 |   -133520 |   -250999 |     81576 |
|              Improvement %               |        90 |        92 |        92 |        92 |        92 |        90 |        87 |     81576 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10989 |      9039 |      8919 |      8783 |      8375 |      6651 |      3497 |      8563 |
|                  jbird                   |    134084 |    130431 |    129727 |    126335 |    123135 |     80575 |     24615 |     90139 |
|                    Δ                     |    123095 |    121392 |    120808 |    117552 |    114760 |     73924 |     21118 |     81576 |
|              Improvement %               |      1120 |      1343 |      1355 |      1338 |      1370 |      1111 |       604 |     81576 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        30 |        30 |        30 |        30 |        30 |        30 |      8563 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |     90139 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81576 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81576 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8563 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90139 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81576 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81576 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8563 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90139 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81576 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81576 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      8563 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90139 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     81576 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     81576 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      8563 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     90139 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     81576 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     81576 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2042 |      2042 |      2042 |      2042 |      2047 |      2060 |      2091 |      8563 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       239 |     90139 |
|                    Δ                     |     -1837 |     -1837 |     -1837 |     -1837 |     -1842 |     -1850 |     -1852 |     81576 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     81576 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      8563 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90139 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     81576 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     81576 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1862 |      1908 |      1938 |      1971 |      2001 |      2161 |      2355 |       513 |
|                  jbird                   |       624 |       634 |       641 |       653 |       669 |       704 |       794 |      1538 |
|                    Δ                     |     -1238 |     -1274 |     -1297 |     -1318 |     -1332 |     -1457 |     -1561 |      1025 |
|              Improvement %               |        66 |        67 |        67 |        67 |        67 |        67 |        66 |      1025 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1863 |      1910 |      1939 |      1971 |      1999 |      2163 |      2358 |       513 |
|                  jbird                   |       625 |       636 |       643 |       655 |       670 |       706 |       797 |      1538 |
|                    Δ                     |     -1238 |     -1274 |     -1296 |     -1316 |     -1329 |     -1457 |     -1561 |      1025 |
|              Improvement %               |        66 |        67 |        67 |        67 |        66 |        67 |        66 |      1025 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       537 |       524 |       516 |       507 |       500 |       463 |       425 |       513 |
|                  jbird                   |      1603 |      1577 |      1560 |      1532 |      1495 |      1421 |      1259 |      1538 |
|                    Δ                     |      1066 |      1053 |      1044 |      1025 |       995 |       958 |       834 |      1025 |
|              Improvement %               |       199 |       201 |       202 |       202 |       199 |       207 |       196 |      1025 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       513 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      1538 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |      1025 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |      1025 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1538 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1025 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1025 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1538 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1025 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1025 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       513 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1538 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1025 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1025 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       513 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1538 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      1025 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      1025 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        44 |       513 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1538 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -26 |       -27 |      1025 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        60 |        61 |      1025 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       513 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1538 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1025 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1025 |

<p>
</details>

