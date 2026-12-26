
## Comparing results between 'freddy' and 'jbird'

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
|                  freddy                  |      2876 |      3146 |      3181 |      3228 |      3273 |      4231 |      4586 |       311 |
|                  jbird                   |       883 |       917 |       934 |       962 |       976 |      1264 |      1515 |      1051 |
|                    Δ                     |     -1993 |     -2229 |     -2247 |     -2266 |     -2297 |     -2967 |     -3071 |       740 |
|              Improvement %               |        69 |        71 |        71 |        70 |        70 |        70 |        67 |       740 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2883 |      3148 |      3181 |      3228 |      3273 |      4235 |      4592 |       311 |
|                  jbird                   |       885 |       919 |       936 |       963 |       976 |      1271 |      1520 |      1051 |
|                    Δ                     |     -1998 |     -2229 |     -2245 |     -2265 |     -2297 |     -2964 |     -3072 |       740 |
|              Improvement %               |        69 |        71 |        71 |        70 |        70 |        70 |        67 |       740 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       348 |       318 |       315 |       310 |       306 |       236 |       218 |       311 |
|                  jbird                   |      1132 |      1091 |      1070 |      1039 |      1025 |       792 |       660 |      1051 |
|                    Δ                     |       784 |       773 |       755 |       729 |       719 |       556 |       442 |       740 |
|              Improvement %               |       225 |       243 |       240 |       235 |       235 |       236 |       203 |       740 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       311 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |      1051 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       311 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       311 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1051 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       311 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1051 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       311 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1051 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       740 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       740 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       311 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1051 |
|                    Δ                     |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       740 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |       740 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       311 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1051 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       740 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3132 |      3203 |      3246 |      3291 |      3330 |      3711 |      3762 |       307 |
|                  jbird                   |       989 |      1013 |      1038 |      1066 |      1096 |      1152 |      1166 |       955 |
|                    Δ                     |     -2143 |     -2190 |     -2208 |     -2225 |     -2234 |     -2559 |     -2596 |       648 |
|              Improvement %               |        68 |        68 |        68 |        68 |        67 |        69 |        69 |       648 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3134 |      3203 |      3244 |      3291 |      3326 |      3713 |      3755 |       307 |
|                  jbird                   |       990 |      1015 |      1039 |      1066 |      1097 |      1154 |      1173 |       955 |
|                    Δ                     |     -2144 |     -2188 |     -2205 |     -2225 |     -2229 |     -2559 |     -2582 |       648 |
|              Improvement %               |        68 |        68 |        68 |        68 |        67 |        69 |        69 |       648 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       319 |       312 |       308 |       304 |       300 |       270 |       266 |       307 |
|                  jbird                   |      1012 |       987 |       964 |       939 |       913 |       868 |       858 |       955 |
|                    Δ                     |       693 |       675 |       656 |       635 |       613 |       598 |       592 |       648 |
|              Improvement %               |       217 |       216 |       213 |       209 |       204 |       221 |       223 |       648 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       307 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       307 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       307 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       307 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       307 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       648 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       648 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        67 |        67 |        67 |        67 |        67 |        67 |        67 |       307 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        27 |       955 |
|                    Δ                     |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       648 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       648 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       307 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       648 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       772 |       792 |       801 |       815 |       829 |       863 |       954 |      1236 |
|                  jbird                   |       226 |       232 |       236 |       241 |       245 |       265 |       289 |      4159 |
|                    Δ                     |      -546 |      -560 |      -565 |      -574 |      -584 |      -598 |      -665 |      2923 |
|              Improvement %               |        71 |        71 |        71 |        70 |        70 |        69 |        70 |      2923 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       774 |       794 |       803 |       816 |       829 |       857 |       957 |      1236 |
|                  jbird                   |       228 |       233 |       237 |       243 |       247 |       261 |       285 |      4159 |
|                    Δ                     |      -546 |      -561 |      -566 |      -573 |      -582 |      -596 |      -672 |      2923 |
|              Improvement %               |        71 |        71 |        70 |        70 |        70 |        70 |        70 |      2923 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1295 |      1263 |      1248 |      1228 |      1206 |      1159 |      1048 |      1236 |
|                  jbird                   |      4419 |      4323 |      4247 |      4155 |      4079 |      3775 |      3461 |      4159 |
|                    Δ                     |      3124 |      3060 |      2999 |      2927 |      2873 |      2616 |      2413 |      2923 |
|              Improvement %               |       241 |       242 |       240 |       238 |       238 |       226 |       230 |      2923 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      1236 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      4159 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      2923 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      2923 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1236 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2923 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2923 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1236 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2923 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2923 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1236 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2923 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2923 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1236 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2923 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2923 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16413 |     16417 |     16417 |     16417 |     16433 |     16474 |     16504 |      1236 |
|                  jbird                   |      6538 |      6541 |      6541 |      6541 |      6541 |      6558 |      6576 |      4159 |
|                    Δ                     |     -9875 |     -9876 |     -9876 |     -9876 |     -9892 |     -9916 |     -9928 |      2923 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      2923 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1236 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2923 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2923 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       725 |       798 |       809 |       824 |       840 |       951 |      1008 |      1221 |
|                  jbird                   |       249 |       256 |       261 |       264 |       268 |       293 |       307 |      3778 |
|                    Δ                     |      -476 |      -542 |      -548 |      -560 |      -572 |      -658 |      -701 |      2557 |
|              Improvement %               |        66 |        68 |        68 |        68 |        68 |        69 |        70 |      2557 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       726 |       800 |       811 |       825 |       839 |       952 |      1010 |      1221 |
|                  jbird                   |       250 |       257 |       263 |       265 |       270 |       287 |       303 |      3778 |
|                    Δ                     |      -476 |      -543 |      -548 |      -560 |      -569 |      -665 |      -707 |      2557 |
|              Improvement %               |        66 |        68 |        68 |        68 |        68 |        70 |        70 |      2557 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1380 |      1253 |      1236 |      1213 |      1191 |      1052 |       993 |      1221 |
|                  jbird                   |      4020 |      3913 |      3831 |      3793 |      3733 |      3411 |      3256 |      3778 |
|                    Δ                     |      2640 |      2660 |      2595 |      2580 |      2542 |      2359 |      2263 |      2557 |
|              Improvement %               |       191 |       212 |       210 |       213 |       213 |       224 |       228 |      2557 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1221 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      3778 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2557 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2557 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1221 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3778 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2557 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2557 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1221 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3778 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2557 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2557 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1221 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3778 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2557 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2557 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1221 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3778 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2557 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2557 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16686 |     16695 |     16695 |     16695 |     16703 |     16744 |     16815 |      1221 |
|                  jbird                   |      6850 |      6853 |      6853 |      6853 |      6853 |      6869 |      6888 |      3778 |
|                    Δ                     |     -9836 |     -9842 |     -9842 |     -9842 |     -9850 |     -9875 |     -9927 |      2557 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2557 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1221 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3778 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2557 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2557 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1483 |      1589 |      1612 |      1635 |      1653 |      1732 |      1892 |       618 |
|                  jbird                   |       454 |       471 |       477 |       483 |       490 |       515 |       592 |      2077 |
|                    Δ                     |     -1029 |     -1118 |     -1135 |     -1152 |     -1163 |     -1217 |     -1300 |      1459 |
|              Improvement %               |        69 |        70 |        70 |        70 |        70 |        70 |        69 |      1459 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1484 |      1591 |      1614 |      1636 |      1653 |      1725 |      1885 |       618 |
|                  jbird                   |       456 |       473 |       478 |       485 |       492 |       513 |       594 |      2077 |
|                    Δ                     |     -1028 |     -1118 |     -1136 |     -1151 |     -1161 |     -1212 |     -1291 |      1459 |
|              Improvement %               |        69 |        70 |        70 |        70 |        70 |        70 |        68 |      1459 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       630 |       620 |       612 |       605 |       578 |       529 |       618 |
|                  jbird                   |      2202 |      2123 |      2099 |      2071 |      2040 |      1942 |      1688 |      2077 |
|                    Δ                     |      1528 |      1493 |      1479 |      1459 |      1435 |      1364 |      1159 |      1459 |
|              Improvement %               |       227 |       237 |       239 |       238 |       237 |       236 |       219 |      1459 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        35 |        35 |        35 |        35 |        35 |        35 |       618 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      2077 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1459 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1459 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       618 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1459 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1459 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       618 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2077 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1459 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1459 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       618 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2077 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1459 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1459 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       618 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2077 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1459 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1459 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       618 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2077 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1459 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      1459 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       618 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2077 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1459 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1459 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1569 |      1607 |      1630 |      1657 |      1677 |      1717 |      1893 |       610 |
|                  jbird                   |       495 |       522 |       528 |       534 |       542 |       566 |       627 |      1885 |
|                    Δ                     |     -1074 |     -1085 |     -1102 |     -1123 |     -1135 |     -1151 |     -1266 |      1275 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        67 |        67 |      1275 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1570 |      1609 |      1631 |      1658 |      1678 |      1710 |      1895 |       610 |
|                  jbird                   |       496 |       524 |       529 |       535 |       544 |       561 |       625 |      1885 |
|                    Δ                     |     -1074 |     -1085 |     -1102 |     -1123 |     -1134 |     -1149 |     -1270 |      1275 |
|              Improvement %               |        68 |        67 |        68 |        68 |        68 |        67 |        67 |      1275 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       637 |       623 |       613 |       604 |       596 |       583 |       528 |       610 |
|                  jbird                   |      2021 |      1917 |      1895 |      1875 |      1846 |      1766 |      1595 |      1885 |
|                    Δ                     |      1384 |      1294 |      1282 |      1271 |      1250 |      1183 |      1067 |      1275 |
|              Improvement %               |       217 |       208 |       209 |       210 |       210 |       203 |       202 |      1275 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        35 |        35 |        35 |        35 |        35 |        35 |       610 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1885 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1275 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       610 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1885 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1275 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       610 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1885 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1275 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       610 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1885 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1275 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       610 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1885 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1275 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1275 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       610 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1885 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |      1275 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1275 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       610 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1885 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1275 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1275 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14527 |     14729 |     14991 |     15450 |     15589 |     18150 |     18150 |        66 |
|                  jbird                   |      4472 |      4592 |      4657 |      4817 |      4968 |      5108 |      5159 |       212 |
|                    Δ                     |    -10055 |    -10137 |    -10334 |    -10633 |    -10621 |    -13042 |    -12991 |       146 |
|              Improvement %               |        69 |        69 |        69 |        69 |        68 |        72 |        72 |       146 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14514 |     14721 |     14991 |     15442 |     15573 |     18151 |     18151 |        66 |
|                  jbird                   |      4474 |      4588 |      4653 |      4821 |      4977 |      5100 |      5160 |       212 |
|                    Δ                     |    -10040 |    -10133 |    -10338 |    -10621 |    -10596 |    -13051 |    -12991 |       146 |
|              Improvement %               |        69 |        69 |        69 |        69 |        68 |        72 |        72 |       146 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        69 |        68 |        67 |        65 |        64 |        55 |        55 |        66 |
|                  jbird                   |       224 |       218 |       215 |       208 |       201 |       196 |       194 |       212 |
|                    Δ                     |       155 |       150 |       148 |       143 |       137 |       141 |       139 |       146 |
|              Improvement %               |       225 |       221 |       221 |       220 |       214 |       256 |       253 |       146 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        47 |        47 |        47 |        47 |        47 |        47 |        66 |
|                  jbird                   |        46 |        48 |        48 |        48 |        48 |        48 |        48 |       212 |
|                    Δ                     |        -1 |         1 |         1 |         1 |         1 |         1 |         1 |       146 |
|              Improvement %               |         2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       146 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        66 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        66 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        66 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        66 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       212 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       146 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       146 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       328 |       328 |       328 |       328 |       328 |       330 |       330 |        66 |
|                  jbird                   |       130 |       130 |       130 |       130 |       130 |       130 |       131 |       212 |
|                    Δ                     |      -198 |      -198 |      -198 |      -198 |      -198 |      -200 |      -199 |       146 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        60 |       146 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        66 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       212 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15818 |     16130 |     16237 |     16384 |     16613 |     18291 |     18291 |        61 |
|                  jbird                   |      5037 |      5145 |      5210 |      5284 |      5374 |      5423 |      5452 |       192 |
|                    Δ                     |    -10781 |    -10985 |    -11027 |    -11100 |    -11239 |    -12868 |    -12839 |       131 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        70 |        70 |       131 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15813 |     16130 |     16220 |     16376 |     16605 |     18297 |     18297 |        61 |
|                  jbird                   |      5038 |      5140 |      5210 |      5276 |      5370 |      5419 |      5455 |       192 |
|                    Δ                     |    -10775 |    -10990 |    -11010 |    -11100 |    -11235 |    -12878 |    -12842 |       131 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        70 |        70 |       131 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        62 |        62 |        61 |        60 |        55 |        55 |        61 |
|                  jbird                   |       199 |       194 |       192 |       189 |       186 |       184 |       183 |       192 |
|                    Δ                     |       136 |       132 |       130 |       128 |       126 |       129 |       128 |       131 |
|              Improvement %               |       216 |       213 |       210 |       210 |       210 |       235 |       233 |       131 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        47 |        47 |        47 |        47 |        47 |        47 |        61 |
|                  jbird                   |        46 |        48 |        48 |        48 |        48 |        48 |        48 |       192 |
|                    Δ                     |        -1 |         1 |         1 |         1 |         1 |         1 |         1 |       131 |
|              Improvement %               |         2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       131 |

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
|                  freddy                  |       333 |       333 |       333 |       333 |       333 |       335 |       335 |        61 |
|                  jbird                   |       136 |       136 |       136 |       136 |       136 |       136 |       137 |       192 |
|                    Δ                     |      -197 |      -197 |      -197 |      -197 |      -197 |      -199 |      -198 |       131 |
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
|                  freddy                  |       162 |       196 |       199 |       203 |       206 |       229 |       250 |      4947 |
|                  jbird                   |        59 |        60 |        62 |        63 |        65 |        81 |       109 |     15295 |
|                    Δ                     |      -103 |      -136 |      -137 |      -140 |      -141 |      -148 |      -141 |     10348 |
|              Improvement %               |        64 |        69 |        69 |        69 |        68 |        65 |        56 |     10348 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       164 |       198 |       201 |       204 |       208 |       223 |       253 |      4947 |
|                  jbird                   |        60 |        61 |        63 |        65 |        66 |        82 |       103 |     15295 |
|                    Δ                     |      -104 |      -137 |      -138 |      -139 |      -142 |      -141 |      -150 |     10348 |
|              Improvement %               |        63 |        69 |        69 |        68 |        68 |        63 |        59 |     10348 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6166 |      5107 |      5031 |      4939 |      4859 |      4371 |      3994 |      4947 |
|                  jbird                   |     17058 |     16703 |     16223 |     15831 |     15511 |     12391 |      9178 |     15295 |
|                    Δ                     |     10892 |     11596 |     11192 |     10892 |     10652 |      8020 |      5184 |     10348 |
|              Improvement %               |       177 |       227 |       222 |       221 |       219 |       183 |       130 |     10348 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      4947 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     15295 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10348 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10348 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4947 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15295 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10348 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10348 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4947 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15295 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10348 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10348 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4947 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15295 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10348 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10348 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4947 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15295 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     10348 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10348 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4101 |      4102 |      4102 |      4102 |      4102 |      4121 |      4132 |      4947 |
|                  jbird                   |      1663 |      1664 |      1664 |      1664 |      1664 |      1678 |      1721 |     15295 |
|                    Δ                     |     -2438 |     -2438 |     -2438 |     -2438 |     -2438 |     -2443 |     -2411 |     10348 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |     10348 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4947 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15295 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10348 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10348 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       165 |       180 |       183 |       187 |       191 |       215 |       252 |      5334 |
|                  jbird                   |        64 |        66 |        67 |        71 |        72 |        80 |       107 |     13965 |
|                    Δ                     |      -101 |      -114 |      -116 |      -116 |      -119 |      -135 |      -145 |      8631 |
|              Improvement %               |        61 |        63 |        63 |        62 |        62 |        63 |        58 |      8631 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       166 |       182 |       184 |       189 |       193 |       209 |       254 |      5334 |
|                  jbird                   |        65 |        67 |        68 |        72 |        74 |        83 |       109 |     13965 |
|                    Δ                     |      -101 |      -115 |      -116 |      -117 |      -119 |      -126 |      -145 |      8631 |
|              Improvement %               |        61 |        63 |        63 |        62 |        62 |        60 |        57 |      8631 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6074 |      5563 |      5479 |      5355 |      5239 |      4655 |      3974 |      5334 |
|                  jbird                   |     15738 |     15255 |     14959 |     14127 |     13815 |     12487 |      9320 |     13965 |
|                    Δ                     |      9664 |      9692 |      9480 |      8772 |      8576 |      7832 |      5346 |      8631 |
|              Improvement %               |       159 |       174 |       173 |       164 |       164 |       168 |       135 |      8631 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      5334 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     13965 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8631 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8631 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5334 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13965 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8631 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8631 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5334 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13965 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8631 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8631 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      5334 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13965 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8631 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8631 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      5334 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13965 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8631 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8631 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4167 |      4168 |      4170 |      4170 |      4170 |      4186 |      4206 |      5334 |
|                  jbird                   |      1741 |      1742 |      1742 |      1742 |      1742 |      1757 |      1765 |     13965 |
|                    Δ                     |     -2426 |     -2426 |     -2428 |     -2428 |     -2428 |     -2429 |     -2441 |      8631 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      8631 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      5334 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13965 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8631 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8631 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        73 |        78 |        80 |        83 |        86 |        92 |       126 |     11928 |
|                  jbird                   |        61 |        62 |        64 |        67 |        68 |        76 |       119 |     14697 |
|                    Δ                     |       -12 |       -16 |       -16 |       -16 |       -18 |       -16 |        -7 |      2769 |
|              Improvement %               |        16 |        21 |        20 |        19 |        21 |        17 |         6 |      2769 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        75 |        80 |        82 |        85 |        87 |        95 |       129 |     11928 |
|                  jbird                   |        63 |        64 |        66 |        68 |        70 |        78 |       122 |     14697 |
|                    Δ                     |       -12 |       -16 |       -16 |       -17 |       -17 |       -17 |        -7 |      2769 |
|              Improvement %               |        16 |        20 |        20 |        20 |        20 |        18 |         5 |      2769 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        13 |        12 |        12 |        12 |        11 |         8 |     11928 |
|                  jbird                   |        16 |        16 |        16 |        15 |        15 |        13 |         8 |     14697 |
|                    Δ                     |         2 |         3 |         4 |         3 |         3 |         2 |         0 |      2769 |
|              Improvement %               |        14 |        23 |        33 |        25 |        25 |        18 |         0 |      2769 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     11928 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     14697 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2769 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2769 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11928 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14697 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2769 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2769 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11928 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14697 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2769 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2769 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11928 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14697 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2769 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2769 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     11928 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14697 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |      2769 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      2769 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2645 |      2646 |      2646 |      2646 |      2646 |      2662 |      2892 |     11928 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1963 |      2288 |     14697 |
|                    Δ                     |      -691 |      -691 |      -691 |      -691 |      -691 |      -699 |      -604 |      2769 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        21 |      2769 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11928 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14697 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2769 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2769 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6997 |      7131 |      7221 |      7410 |      7483 |      7586 |      7593 |       138 |
|                  jbird                   |      3256 |      3355 |      3420 |      3527 |      3627 |      3895 |      3917 |       289 |
|                    Δ                     |     -3741 |     -3776 |     -3801 |     -3883 |     -3856 |     -3691 |     -3676 |       151 |
|              Improvement %               |        53 |        53 |        53 |        52 |        52 |        49 |        48 |       151 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6998 |      7127 |      7225 |      7401 |      7479 |      7582 |      7586 |       138 |
|                  jbird                   |      3257 |      3357 |      3418 |      3529 |      3629 |      3891 |      3923 |       289 |
|                    Δ                     |     -3741 |     -3770 |     -3807 |     -3872 |     -3850 |     -3691 |     -3663 |       151 |
|              Improvement %               |        53 |        53 |        53 |        52 |        51 |        49 |        48 |       151 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       143 |       140 |       138 |       135 |       134 |       132 |       132 |       138 |
|                  jbird                   |       307 |       298 |       292 |       284 |       276 |       257 |       255 |       289 |
|                    Δ                     |       164 |       158 |       154 |       149 |       142 |       125 |       123 |       151 |
|              Improvement %               |       115 |       113 |       112 |       110 |       106 |        95 |        93 |       151 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       138 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       138 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       138 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       289 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       151 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       151 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       138 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       289 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       151 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       151 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       220 |       220 |       220 |       220 |       220 |       220 |       220 |       138 |
|                  jbird                   |       120 |       120 |       120 |       120 |       120 |       120 |       120 |       289 |
|                    Δ                     |      -100 |      -100 |      -100 |      -100 |      -100 |      -100 |      -100 |       151 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |       151 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       138 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       289 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       151 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       151 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        50 |        52 |        53 |        60 |        85 |     18374 |
|                  jbird                   |        20 |        21 |        21 |        22 |        23 |        28 |       858 |     39958 |
|                    Δ                     |       -29 |       -29 |       -29 |       -30 |       -30 |       -32 |       773 |     21584 |
|              Improvement %               |        59 |        58 |        58 |        58 |        57 |        53 |      -909 |     21584 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        50 |        51 |        52 |        54 |        55 |        62 |        82 |     18374 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        30 |       127 |     39958 |
|                    Δ                     |       -28 |       -29 |       -29 |       -30 |       -31 |       -32 |        45 |     21584 |
|              Improvement %               |        56 |        57 |        56 |        56 |        56 |        52 |       -55 |     21584 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        20 |        20 |        19 |        19 |        17 |        12 |     18374 |
|                  jbird                   |        49 |        48 |        47 |        45 |        44 |        36 |         1 |     39958 |
|                    Δ                     |        28 |        28 |        27 |        26 |        25 |        19 |       -11 |     21584 |
|              Improvement %               |       133 |       140 |       135 |       137 |       132 |       112 |       -92 |     21584 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     18374 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     39958 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21584 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21584 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18374 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39958 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21584 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21584 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18374 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39958 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21584 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21584 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18374 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39958 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21584 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21584 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18374 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     39958 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     21584 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     21584 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1612 |      1613 |      1613 |      1613 |      1613 |      1623 |      1640 |     18374 |
|                  jbird                   |       572 |       573 |       573 |       573 |       573 |       583 |       666 |     39958 |
|                    Δ                     |     -1040 |     -1040 |     -1040 |     -1040 |     -1040 |     -1040 |      -974 |     21584 |
|              Improvement %               |        65 |        64 |        64 |        64 |        64 |        64 |        59 |     21584 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18374 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39958 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21584 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21584 |

<p>
</details>

### Parse (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1425 |      1475 |      1506 |      1530 |      1560 |      1620 |      1637 |       663 |
|                  jbird                   |      1166 |      1200 |      1215 |      1248 |      1299 |      1497 |      3137 |       805 |
|                    Δ                     |      -259 |      -275 |      -291 |      -282 |      -261 |      -123 |      1500 |       142 |
|              Improvement %               |        18 |        19 |        19 |        18 |        17 |         8 |       -92 |       142 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1427 |      1475 |      1508 |      1531 |      1560 |      1619 |      1632 |       663 |
|                  jbird                   |      1168 |      1202 |      1217 |      1249 |      1300 |      1490 |      2235 |       805 |
|                    Δ                     |      -259 |      -273 |      -291 |      -282 |      -260 |      -129 |       603 |       142 |
|              Improvement %               |        18 |        19 |        19 |        18 |        17 |         8 |       -37 |       142 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       702 |       679 |       664 |       654 |       642 |       618 |       611 |       663 |
|                  jbird                   |       857 |       834 |       823 |       801 |       770 |       668 |       319 |       805 |
|                    Δ                     |       155 |       155 |       159 |       147 |       128 |        50 |      -292 |       142 |
|              Improvement %               |        22 |        23 |        24 |        22 |        20 |         8 |       -48 |       142 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        36 |        36 |        36 |        36 |        36 |        36 |       663 |
|                  jbird                   |        35 |        38 |        38 |        38 |        38 |        38 |        38 |       805 |
|                    Δ                     |         1 |         2 |         2 |         2 |         2 |         2 |         2 |       142 |
|              Improvement %               |        -3 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       663 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       805 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       663 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       805 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5623 |      5623 |      5623 |      5623 |      5623 |      5623 |      5623 |       663 |
|                  jbird                   |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |       805 |
|                    Δ                     |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       142 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       142 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2087 |      2087 |      2087 |      2087 |      2087 |      2087 |      2087 |       663 |
|                  jbird                   |      3821 |      3821 |      3821 |      3821 |      3821 |      3821 |      3821 |       805 |
|                    Δ                     |      1734 |      1734 |      1734 |      1734 |      1734 |      1734 |      1734 |       142 |
|              Improvement %               |       -83 |       -83 |       -83 |       -83 |       -83 |       -83 |       -83 |       142 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        38 |        39 |        39 |        39 |        39 |        39 |        39 |       663 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       805 |
|                    Δ                     |       -11 |       -12 |       -12 |       -12 |       -12 |       -12 |       -11 |       142 |
|              Improvement %               |        29 |        31 |        31 |        31 |        31 |        31 |        28 |       142 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5623 |      5623 |      5623 |      5623 |      5623 |      5623 |      5623 |       663 |
|                  jbird                   |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |      5657 |       805 |
|                    Δ                     |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       142 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       142 |

<p>
</details>

### Parse (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1183 |      1247 |      1277 |      1293 |      1315 |      1352 |      1385 |       784 |
|                  jbird                   |       323 |       329 |       337 |       346 |       354 |       437 |       543 |      2900 |
|                    Δ                     |      -860 |      -918 |      -940 |      -947 |      -961 |      -915 |      -842 |      2116 |
|              Improvement %               |        73 |        74 |        74 |        73 |        73 |        68 |        61 |      2116 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1185 |      1249 |      1278 |      1294 |      1313 |      1351 |      1388 |       784 |
|                  jbird                   |       324 |       331 |       339 |       347 |       355 |       437 |       545 |      2900 |
|                    Δ                     |      -861 |      -918 |      -939 |      -947 |      -958 |      -914 |      -843 |      2116 |
|              Improvement %               |        73 |        73 |        73 |        73 |        73 |        68 |        61 |      2116 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       845 |       802 |       784 |       773 |       761 |       740 |       722 |       784 |
|                  jbird                   |      3099 |      3037 |      2967 |      2895 |      2825 |      2287 |      1840 |      2900 |
|                    Δ                     |      2254 |      2235 |      2183 |      2122 |      2064 |      1547 |      1118 |      2116 |
|              Improvement %               |       267 |       279 |       278 |       275 |       271 |       209 |       155 |      2116 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       784 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      2900 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2116 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |      2116 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       784 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2900 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2116 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       784 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2900 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2116 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2116 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     21333 |     21333 |     21333 |     21333 |     21333 |     21333 |     21333 |       784 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      2900 |
|                    Δ                     |    -20418 |    -20418 |    -20418 |    -20418 |    -20418 |    -20418 |    -20418 |      2116 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2116 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       959 |       959 |       959 |       959 |       959 |       959 |       959 |       784 |
|                  jbird                   |       278 |       278 |       278 |       278 |       278 |       278 |       278 |      2900 |
|                    Δ                     |      -681 |      -681 |      -681 |      -681 |      -681 |      -681 |      -681 |      2116 |
|              Improvement %               |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      2116 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     33382 |     33391 |     33391 |     33391 |     33407 |     33423 |     33442 |       784 |
|                  jbird                   |      7508 |      7512 |      7512 |      7512 |      7512 |      7528 |      7567 |      2900 |
|                    Δ                     |    -25874 |    -25879 |    -25879 |    -25879 |    -25895 |    -25895 |    -25875 |      2116 |
|              Improvement %               |        78 |        78 |        78 |        78 |        78 |        77 |        77 |      2116 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     21333 |     21333 |     21333 |     21333 |     21333 |     21333 |     21333 |       784 |
|                  jbird                   |       915 |       915 |       915 |       915 |       915 |       915 |       915 |      2900 |
|                    Δ                     |    -20418 |    -20418 |    -20418 |    -20418 |    -20418 |    -20418 |    -20418 |      2116 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2116 |

<p>
</details>

### Parse (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1940 |      1995 |      2032 |      2082 |      2109 |      2154 |      2174 |       490 |
|                  jbird                   |      1393 |      1419 |      1432 |      1449 |      1461 |      1503 |      1600 |       695 |
|                    Δ                     |      -547 |      -576 |      -600 |      -633 |      -648 |      -651 |      -574 |       205 |
|              Improvement %               |        28 |        29 |        30 |        30 |        31 |        30 |        26 |       205 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1941 |      1996 |      2033 |      2083 |      2111 |      2161 |      2176 |       490 |
|                  jbird                   |      1394 |      1421 |      1433 |      1449 |      1462 |      1506 |      1603 |       695 |
|                    Δ                     |      -547 |      -575 |      -600 |      -634 |      -649 |      -655 |      -573 |       205 |
|              Improvement %               |        28 |        29 |        30 |        30 |        31 |        30 |        26 |       205 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       516 |       501 |       492 |       480 |       474 |       464 |       460 |       490 |
|                  jbird                   |       718 |       705 |       699 |       690 |       684 |       665 |       625 |       695 |
|                    Δ                     |       202 |       204 |       207 |       210 |       210 |       201 |       165 |       205 |
|              Improvement %               |        39 |        41 |        42 |        44 |        44 |        43 |        36 |       205 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        35 |        36 |        36 |        36 |        36 |        36 |        36 |       490 |
|                  jbird                   |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       695 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       490 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       490 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       695 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       205 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7158 |      7158 |      7158 |      7158 |      7158 |      7158 |      7158 |       490 |
|                  jbird                   |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |       695 |
|                    Δ                     |       405 |       405 |       405 |       405 |       405 |       405 |       405 |       205 |
|              Improvement %               |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       205 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2072 |      2072 |      2072 |      2072 |      2072 |      2072 |      2072 |       490 |
|                  jbird                   |      2365 |      2365 |      2365 |      2365 |      2365 |      2365 |      2365 |       695 |
|                    Δ                     |       293 |       293 |       293 |       293 |       293 |       293 |       293 |       205 |
|              Improvement %               |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       205 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        47 |        47 |        47 |        47 |        47 |        47 |       490 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       695 |
|                    Δ                     |       -17 |       -17 |       -17 |       -17 |       -17 |       -17 |       -17 |       205 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       205 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7158 |      7158 |      7158 |      7158 |      7158 |      7158 |      7158 |       490 |
|                  jbird                   |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |      7563 |       695 |
|                    Δ                     |       405 |       405 |       405 |       405 |       405 |       405 |       405 |       205 |
|              Improvement %               |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       205 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        78 |        80 |        84 |        85 |        85 |        95 |       121 |     11573 |
|                  jbird                   |        51 |        55 |        56 |        56 |        56 |        63 |        92 |     17007 |
|                    Δ                     |       -27 |       -25 |       -28 |       -29 |       -29 |       -32 |       -29 |      5434 |
|              Improvement %               |        35 |        31 |        33 |        34 |        34 |        34 |        24 |      5434 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        80 |        82 |        85 |        86 |        87 |        97 |       125 |     11573 |
|                  jbird                   |        53 |        56 |        57 |        58 |        58 |        65 |        96 |     17007 |
|                    Δ                     |       -27 |       -26 |       -28 |       -28 |       -29 |       -32 |       -29 |      5434 |
|              Improvement %               |        34 |        32 |        33 |        33 |        33 |        33 |        23 |      5434 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        12 |        12 |        12 |        10 |         8 |     11573 |
|                  jbird                   |        19 |        18 |        18 |        18 |        18 |        16 |        11 |     17007 |
|                    Δ                     |         6 |         5 |         6 |         6 |         6 |         6 |         3 |      5434 |
|              Improvement %               |        46 |        38 |        50 |        50 |        50 |        60 |        38 |      5434 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     11573 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     17007 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5434 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5434 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11573 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17007 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5434 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5434 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11573 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17007 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5434 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5434 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11573 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17007 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5434 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5434 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11573 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17007 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      5434 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      5434 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2587 |      2587 |      2587 |      2587 |      2587 |      2603 |      2757 |     11573 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1563 |      1732 |     17007 |
|                    Δ                     |     -1025 |     -1024 |     -1024 |     -1024 |     -1024 |     -1040 |     -1025 |      5434 |
|              Improvement %               |        40 |        40 |        40 |        40 |        40 |        40 |        37 |      5434 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11573 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17007 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5434 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5434 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        57 |        58 |        58 |        60 |        62 |        69 |       103 |     15976 |
|                  jbird                   |        32 |        35 |        36 |        37 |        40 |        43 |        87 |     25434 |
|                    Δ                     |       -25 |       -23 |       -22 |       -23 |       -22 |       -26 |       -16 |      9458 |
|              Improvement %               |        44 |        40 |        38 |        38 |        35 |        38 |        16 |      9458 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        59 |        59 |        60 |        62 |        64 |        72 |       104 |     15976 |
|                  jbird                   |        34 |        36 |        37 |        39 |        41 |        45 |        88 |     25434 |
|                    Δ                     |       -25 |       -23 |       -23 |       -23 |       -23 |       -27 |       -16 |      9458 |
|              Improvement %               |        42 |        39 |        38 |        37 |        36 |        38 |        15 |      9458 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        17 |        17 |        17 |        16 |        15 |        10 |     15976 |
|                  jbird                   |        31 |        29 |        28 |        27 |        25 |        23 |        12 |     25434 |
|                    Δ                     |        13 |        12 |        11 |        10 |         9 |         8 |         2 |      9458 |
|              Improvement %               |        72 |        71 |        65 |        59 |        56 |        53 |        20 |      9458 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     15976 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     25434 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9458 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9458 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15976 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25434 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9458 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9458 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15976 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25434 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9458 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9458 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15976 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25434 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      9458 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9458 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15976 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     25434 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      9458 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      9458 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1552 |      1552 |      1552 |      1552 |      1563 |      1620 |     15976 |
|                  jbird                   |       947 |       947 |       947 |       947 |       948 |       948 |      1036 |     25434 |
|                    Δ                     |      -605 |      -605 |      -605 |      -605 |      -604 |      -615 |      -584 |      9458 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        36 |      9458 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15976 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25434 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      9458 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      9458 |

<p>
</details>

### Parse (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4250 |      4503 |      4627 |      4795 |      4875 |      5167 |     32542 |    127446 |
|                  jbird                   |      4833 |      5167 |      5375 |      5543 |      5711 |      6167 |     33542 |    117285 |
|                    Δ                     |       583 |       664 |       748 |       748 |       836 |      1000 |      1000 |    -10161 |
|              Improvement %               |       -14 |       -15 |       -16 |       -16 |       -17 |       -19 |        -3 |    -10161 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5791 |      6083 |      6211 |      6459 |      6543 |      7003 |     25041 |    127446 |
|                  jbird                   |      6375 |      6751 |      6959 |      7167 |      7375 |      8003 |     22583 |    117285 |
|                    Δ                     |       584 |       668 |       748 |       708 |       832 |      1000 |     -2458 |    -10161 |
|              Improvement %               |       -10 |       -11 |       -12 |       -11 |       -13 |       -14 |        10 |    -10161 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       235 |       222 |       216 |       209 |       205 |       194 |        31 |    127446 |
|                  jbird                   |       207 |       194 |       186 |       180 |       175 |       162 |        30 |    117285 |
|                    Δ                     |       -28 |       -28 |       -30 |       -29 |       -30 |       -32 |        -1 |    -10161 |
|              Improvement %               |       -12 |       -13 |       -14 |       -14 |       -15 |       -16 |        -3 |    -10161 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    127446 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    117285 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10161 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10161 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    127446 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    117285 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10161 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10161 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    127446 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    117285 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10161 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -10161 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |    127446 |
|                  jbird                   |        40 |        40 |        40 |        40 |        40 |        40 |        40 |    117285 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -10161 |
|              Improvement %               |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |    -10161 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|          Malloc (bytes total) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6681 |      6681 |      6681 |      6681 |      6681 |      6681 |      6681 |    127446 |
|                  jbird                   |     17048 |     17048 |     17048 |     17048 |     17048 |     17048 |     17048 |    117285 |
|                    Δ                     |     10367 |     10367 |     10367 |     10367 |     10367 |     10367 |     10367 |    -10161 |
|              Improvement %               |      -155 |      -155 |      -155 |      -155 |      -155 |      -155 |      -155 |    -10161 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       107 |       107 |       107 |       107 |       107 |       107 |       125 |    127446 |
|                  jbird                   |       128 |       129 |       129 |       129 |       129 |       129 |       149 |    117285 |
|                    Δ                     |        21 |        22 |        22 |        22 |        22 |        22 |        24 |    -10161 |
|              Improvement %               |       -20 |       -21 |       -21 |       -21 |       -21 |       -21 |       -19 |    -10161 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |    127446 |
|                  jbird                   |        40 |        40 |        40 |        40 |        40 |        40 |        40 |    117285 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -10161 |
|              Improvement %               |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |    -10161 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91708 |    113919 |    115455 |    117631 |    121599 |    143999 |    168833 |      8374 |
|                  jbird                   |      7625 |      7959 |      8127 |      8215 |      8463 |      8919 |     32292 |     87187 |
|                    Δ                     |    -84083 |   -105960 |   -107328 |   -109416 |   -113136 |   -135080 |   -136541 |     78813 |
|              Improvement %               |        92 |        93 |        93 |        93 |        93 |        94 |        81 |     78813 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     93333 |    115519 |    117055 |    119295 |    123391 |    143103 |    162875 |      8374 |
|                  jbird                   |      9249 |      9631 |      9791 |      9919 |     10215 |     10839 |     25708 |     87187 |
|                    Δ                     |    -84084 |   -105888 |   -107264 |   -109376 |   -113176 |   -132264 |   -137167 |     78813 |
|              Improvement %               |        90 |        92 |        92 |        92 |        92 |        92 |        84 |     78813 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10904 |      8783 |      8671 |      8503 |      8231 |      6947 |      5923 |      8374 |
|                  jbird                   |    131148 |    125695 |    123135 |    121855 |    118271 |    112191 |     30967 |     87187 |
|                    Δ                     |    120244 |    116912 |    114464 |    113352 |    110040 |    105244 |     25044 |     78813 |
|              Improvement %               |      1103 |      1331 |      1320 |      1333 |      1337 |      1515 |       423 |     78813 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      8374 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     87187 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78813 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78813 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8374 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87187 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78813 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78813 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8374 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     87187 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78813 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78813 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      8374 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87187 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     78813 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     78813 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      8374 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     87187 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     78813 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     78813 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2043 |      2044 |      2044 |      2044 |      2044 |      2059 |      2203 |      8374 |
|                  jbird                   |       207 |       207 |       207 |       207 |       207 |       207 |       249 |     87187 |
|                    Δ                     |     -1836 |     -1837 |     -1837 |     -1837 |     -1837 |     -1852 |     -1954 |     78813 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     78813 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      8374 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     87187 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     78813 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     78813 |

<p>
</details>

### Parse (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3512 |      3627 |      3680 |      3727 |      3772 |      3824 |      3827 |       272 |
|                  jbird                   |      1830 |      1888 |      1965 |      1992 |      2011 |      2066 |      2230 |       513 |
|                    Δ                     |     -1682 |     -1739 |     -1715 |     -1735 |     -1761 |     -1758 |     -1597 |       241 |
|              Improvement %               |        48 |        48 |        47 |        47 |        47 |        46 |        42 |       241 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3513 |      3627 |      3676 |      3727 |      3772 |      3820 |      3829 |       272 |
|                  jbird                   |      1832 |      1889 |      1967 |      1993 |      2013 |      2068 |      2233 |       513 |
|                    Δ                     |     -1681 |     -1738 |     -1709 |     -1734 |     -1759 |     -1752 |     -1596 |       241 |
|              Improvement %               |        48 |        48 |        46 |        47 |        47 |        46 |        42 |       241 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       285 |       276 |       272 |       268 |       265 |       262 |       261 |       272 |
|                  jbird                   |       546 |       530 |       509 |       502 |       497 |       484 |       448 |       513 |
|                    Δ                     |       261 |       254 |       237 |       234 |       232 |       222 |       187 |       241 |
|              Improvement %               |        92 |        92 |        87 |        87 |        88 |        85 |        72 |       241 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        37 |        38 |        38 |        38 |        38 |        38 |        38 |       272 |
|                  jbird                   |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       513 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       241 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |       241 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       241 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       241 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       241 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       241 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       272 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       513 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |       241 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       241 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4399 |      4399 |      4399 |      4399 |      4399 |      4399 |      4399 |       272 |
|                  jbird                   |      4042 |      4042 |      4042 |      4042 |      4042 |      4042 |      4042 |       513 |
|                    Δ                     |      -357 |      -357 |      -357 |      -357 |      -357 |      -357 |      -357 |       241 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |       241 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        94 |        94 |        94 |        94 |        94 |        95 |        95 |       272 |
|                  jbird                   |        46 |        46 |        46 |        46 |        46 |        46 |        47 |       513 |
|                    Δ                     |       -48 |       -48 |       -48 |       -48 |       -48 |       -49 |       -48 |       241 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        52 |        51 |       241 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       272 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       513 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |       241 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       241 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1800 |      1968 |      2003 |      2033 |      2060 |      2159 |      2188 |       499 |
|                  jbird                   |       624 |       640 |       647 |       654 |       666 |       703 |       772 |      1532 |
|                    Δ                     |     -1176 |     -1328 |     -1356 |     -1379 |     -1394 |     -1456 |     -1416 |      1033 |
|              Improvement %               |        65 |        67 |        68 |        68 |        68 |        67 |        65 |      1033 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1802 |      1971 |      2001 |      2034 |      2059 |      2161 |      2189 |       499 |
|                  jbird                   |       626 |       642 |       649 |       656 |       666 |       699 |       775 |      1532 |
|                    Δ                     |     -1176 |     -1329 |     -1352 |     -1378 |     -1393 |     -1462 |     -1414 |      1033 |
|              Improvement %               |        65 |        67 |        68 |        68 |        68 |        68 |        65 |      1033 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       555 |       508 |       499 |       492 |       486 |       464 |       457 |       499 |
|                  jbird                   |      1602 |      1564 |      1547 |      1530 |      1502 |      1423 |      1296 |      1532 |
|                    Δ                     |      1047 |      1056 |      1048 |      1038 |      1016 |       959 |       839 |      1033 |
|              Improvement %               |       189 |       208 |       210 |       211 |       209 |       207 |       184 |      1033 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        35 |        35 |        35 |        35 |        35 |        35 |        35 |       499 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1532 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |      1033 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |      1033 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       499 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1033 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1033 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       499 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1532 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1033 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1033 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       499 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1532 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1033 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1033 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       499 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1532 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      1033 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      1033 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       499 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |      1532 |
|                    Δ                     |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |      1033 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      1033 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       499 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1532 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1033 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1033 |

<p>
</details>

### Parse (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       372 |       456 |       461 |       467 |       476 |       498 |       605 |      2176 |
|                  jbird                   |       150 |       154 |       155 |       157 |       166 |       180 |       252 |      6236 |
|                    Δ                     |      -222 |      -302 |      -306 |      -310 |      -310 |      -318 |      -353 |      4060 |
|              Improvement %               |        60 |        66 |        66 |        66 |        65 |        64 |        58 |      4060 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       374 |       458 |       463 |       469 |       477 |       496 |       608 |      2176 |
|                  jbird                   |       151 |       155 |       157 |       159 |       168 |       178 |       254 |      6236 |
|                    Δ                     |      -223 |      -303 |      -306 |      -310 |      -309 |      -318 |      -354 |      4060 |
|              Improvement %               |        60 |        66 |        66 |        66 |        65 |        64 |        58 |      4060 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2687 |      2193 |      2169 |      2143 |      2103 |      2010 |      1653 |      2176 |
|                  jbird                   |      6680 |      6511 |      6455 |      6359 |      6035 |      5547 |      3972 |      6236 |
|                    Δ                     |      3993 |      4318 |      4286 |      4216 |      3932 |      3537 |      2319 |      4060 |
|              Improvement %               |       149 |       197 |       198 |       197 |       187 |       176 |       140 |      4060 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      2176 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      6236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4060 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4060 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2176 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4060 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4060 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2176 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4060 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4060 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       917 |       917 |       917 |       917 |       917 |       917 |       917 |      2176 |
|                  jbird                   |       914 |       914 |       914 |       914 |       914 |       914 |       914 |      6236 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      4060 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4060 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       263 |       263 |       263 |       263 |       263 |       263 |       263 |      2176 |
|                  jbird                   |       277 |       277 |       277 |       277 |       277 |       277 |       277 |      6236 |
|                    Δ                     |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      4060 |
|              Improvement %               |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |      4060 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7988 |      7991 |      7991 |      7991 |      7995 |      8012 |      8021 |      2176 |
|                  jbird                   |      3682 |      3684 |      3684 |      3684 |      3684 |      3701 |      3706 |      6236 |
|                    Δ                     |     -4306 |     -4307 |     -4307 |     -4307 |     -4311 |     -4311 |     -4315 |      4060 |
|              Improvement %               |        54 |        54 |        54 |        54 |        54 |        54 |        54 |      4060 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       917 |       917 |       917 |       917 |       917 |       917 |       917 |      2176 |
|                  jbird                   |       914 |       914 |       914 |       914 |       914 |       914 |       914 |      6236 |
|                    Δ                     |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      4060 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4060 |

<p>
</details>

