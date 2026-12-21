
## Comparing results between 'freddy' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3065 |      3144 |      3193 |      3242 |      3291 |      4784 |      5701 |       309 |
|                  jbird                   |       884 |       908 |       923 |       942 |       962 |      1248 |      6754 |      1053 |
|                    Δ                     |     -2181 |     -2236 |     -2270 |     -2300 |     -2329 |     -3536 |      1053 |       744 |
|              Improvement %               |        71 |        71 |        71 |        71 |        71 |        74 |       -18 |       744 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3072 |      3146 |      3191 |      3242 |      3295 |      4788 |      5705 |       309 |
|                  jbird                   |       886 |       910 |       925 |       943 |       961 |      1249 |      1433 |      1053 |
|                    Δ                     |     -2186 |     -2236 |     -2266 |     -2299 |     -2334 |     -3539 |     -4272 |       744 |
|              Improvement %               |        71 |        71 |        71 |        71 |        71 |        74 |        75 |       744 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       326 |       318 |       313 |       309 |       304 |       209 |       175 |       309 |
|                  jbird                   |      1131 |      1101 |      1083 |      1062 |      1040 |       801 |       148 |      1053 |
|                    Δ                     |       805 |       783 |       770 |       753 |       736 |       592 |       -27 |       744 |
|              Improvement %               |       247 |       246 |       246 |       244 |       242 |       283 |       -15 |       744 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       309 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       309 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       309 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       309 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       309 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1053 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       744 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       744 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       309 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1053 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       744 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       744 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       309 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       744 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3057 |      3195 |      3238 |      3283 |      3348 |      3832 |      3922 |       307 |
|                  jbird                   |       971 |      1001 |      1020 |      1037 |      1054 |      1107 |      6822 |       969 |
|                    Δ                     |     -2086 |     -2194 |     -2218 |     -2246 |     -2294 |     -2725 |      2900 |       662 |
|              Improvement %               |        68 |        69 |        68 |        68 |        69 |        71 |       -74 |       662 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3059 |      3195 |      3238 |      3283 |      3346 |      3836 |      3916 |       307 |
|                  jbird                   |       973 |      1003 |      1022 |      1038 |      1053 |      1107 |      1211 |       969 |
|                    Δ                     |     -2086 |     -2192 |     -2216 |     -2245 |     -2293 |     -2729 |     -2705 |       662 |
|              Improvement %               |        68 |        69 |        68 |        68 |        69 |        71 |        69 |       662 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       327 |       313 |       309 |       305 |       299 |       261 |       255 |       307 |
|                  jbird                   |      1030 |       999 |       980 |       964 |       949 |       904 |       147 |       969 |
|                    Δ                     |       703 |       686 |       671 |       659 |       650 |       643 |      -108 |       662 |
|              Improvement %               |       215 |       219 |       217 |       216 |       217 |       246 |       -42 |       662 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       307 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       307 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       307 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       307 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       307 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       969 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       662 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       662 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        67 |        67 |        67 |       307 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       969 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       -39 |       662 |
|              Improvement %               |        59 |        59 |        59 |        59 |        60 |        60 |        58 |       662 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       307 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       662 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       703 |       791 |       803 |       822 |       836 |       926 |      1020 |      1223 |
|                  jbird                   |       224 |       230 |       234 |       239 |       245 |       266 |       407 |      4159 |
|                    Δ                     |      -479 |      -561 |      -569 |      -583 |      -591 |      -660 |      -613 |      2936 |
|              Improvement %               |        68 |        71 |        71 |        71 |        71 |        71 |        60 |      2936 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       697 |       793 |       805 |       822 |       837 |       932 |      1021 |      1223 |
|                  jbird                   |       225 |       231 |       236 |       241 |       247 |       263 |       409 |      4159 |
|                    Δ                     |      -472 |      -562 |      -569 |      -581 |      -590 |      -669 |      -612 |      2936 |
|              Improvement %               |        68 |        71 |        71 |        71 |        70 |        72 |        60 |      2936 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1423 |      1265 |      1246 |      1218 |      1197 |      1081 |       981 |      1223 |
|                  jbird                   |      4472 |      4355 |      4271 |      4191 |      4083 |      3767 |      2457 |      4159 |
|                    Δ                     |      3049 |      3090 |      3025 |      2973 |      2886 |      2686 |      1476 |      2936 |
|              Improvement %               |       214 |       244 |       243 |       244 |       241 |       248 |       150 |      2936 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1223 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2936 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2936 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1223 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2936 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2936 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1223 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2936 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2936 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1223 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2936 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2936 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1223 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2936 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2936 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16310 |     16318 |     16327 |     16335 |     16376 |     16474 |     16557 |      1223 |
|                  jbird                   |      6430 |      6435 |      6439 |      6439 |      6447 |      6496 |      6612 |      4159 |
|                    Δ                     |     -9880 |     -9883 |     -9888 |     -9896 |     -9929 |     -9978 |     -9945 |      2936 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |      2936 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1223 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2936 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2936 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       662 |       798 |       811 |       828 |       849 |       927 |      1018 |      1218 |
|                  jbird                   |       249 |       254 |       260 |       265 |       272 |       298 |       347 |      3772 |
|                    Δ                     |      -413 |      -544 |      -551 |      -563 |      -577 |      -629 |      -671 |      2554 |
|              Improvement %               |        62 |        68 |        68 |        68 |        68 |        68 |        66 |      2554 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       664 |       799 |       813 |       829 |       849 |       929 |      1020 |      1218 |
|                  jbird                   |       250 |       256 |       262 |       267 |       274 |       298 |       348 |      3772 |
|                    Δ                     |      -414 |      -543 |      -551 |      -562 |      -575 |      -631 |      -672 |      2554 |
|              Improvement %               |        62 |        68 |        68 |        68 |        68 |        68 |        66 |      2554 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1510 |      1254 |      1234 |      1208 |      1178 |      1079 |       982 |      1218 |
|                  jbird                   |      4020 |      3931 |      3847 |      3775 |      3679 |      3351 |      2884 |      3772 |
|                    Δ                     |      2510 |      2677 |      2613 |      2567 |      2501 |      2272 |      1902 |      2554 |
|              Improvement %               |       166 |       213 |       212 |       212 |       212 |       211 |       194 |      2554 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1218 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2554 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2554 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2554 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2554 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2554 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2554 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1218 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2554 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2554 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1218 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3772 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2554 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2554 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16584 |     16589 |     16589 |     16605 |     16646 |     16810 |     16820 |      1218 |
|                  jbird                   |      6742 |      6750 |      6750 |      6754 |      6762 |      6812 |      6933 |      3772 |
|                    Δ                     |     -9842 |     -9839 |     -9839 |     -9851 |     -9884 |     -9998 |     -9887 |      2554 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2554 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1218 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2554 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2554 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1541 |      1575 |      1598 |      1626 |      1657 |      1855 |      1917 |       620 |
|                  jbird                   |       449 |       463 |       470 |       480 |       490 |       519 |       642 |      2099 |
|                    Δ                     |     -1092 |     -1112 |     -1128 |     -1146 |     -1167 |     -1336 |     -1275 |      1479 |
|              Improvement %               |        71 |        71 |        71 |        70 |        70 |        72 |        67 |      1479 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1542 |      1577 |      1599 |      1626 |      1659 |      1857 |      1921 |       620 |
|                  jbird                   |       451 |       465 |       472 |       482 |       491 |       520 |       643 |      2099 |
|                    Δ                     |     -1091 |     -1112 |     -1127 |     -1144 |     -1168 |     -1337 |     -1278 |      1479 |
|              Improvement %               |        71 |        71 |        70 |        70 |        70 |        72 |        67 |      1479 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       649 |       635 |       626 |       615 |       604 |       539 |       522 |       620 |
|                  jbird                   |      2227 |      2161 |      2129 |      2085 |      2043 |      1927 |      1558 |      2099 |
|                    Δ                     |      1578 |      1526 |      1503 |      1470 |      1439 |      1388 |      1036 |      1479 |
|              Improvement %               |       243 |       240 |       240 |       239 |       238 |       258 |       198 |      1479 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       620 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1479 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1479 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       620 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1479 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1479 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       620 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1479 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1479 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       620 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1479 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1479 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       620 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2099 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1479 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1479 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       620 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2099 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1479 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      1479 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       620 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1479 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1479 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1566 |      1594 |      1617 |      1647 |      1684 |      1893 |      2005 |       612 |
|                  jbird                   |       490 |       504 |       516 |       525 |       536 |       569 |       667 |      1921 |
|                    Δ                     |     -1076 |     -1090 |     -1101 |     -1122 |     -1148 |     -1324 |     -1338 |      1309 |
|              Improvement %               |        69 |        68 |        68 |        68 |        68 |        70 |        67 |      1309 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1568 |      1596 |      1619 |      1645 |      1683 |      1896 |      2007 |       612 |
|                  jbird                   |       491 |       506 |       518 |       527 |       537 |       570 |       669 |      1921 |
|                    Δ                     |     -1077 |     -1090 |     -1101 |     -1118 |     -1146 |     -1326 |     -1338 |      1309 |
|              Improvement %               |        69 |        68 |        68 |        68 |        68 |        70 |        67 |      1309 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       639 |       627 |       619 |       607 |       594 |       528 |       499 |       612 |
|                  jbird                   |      2043 |      1983 |      1939 |      1907 |      1868 |      1757 |      1499 |      1921 |
|                    Δ                     |      1404 |      1356 |      1320 |      1300 |      1274 |      1229 |      1000 |      1309 |
|              Improvement %               |       220 |       216 |       213 |       214 |       214 |       233 |       200 |      1309 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       612 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1921 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       612 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       612 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1309 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       612 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1921 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1309 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1309 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       612 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1921 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1309 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        59 |        59 |      1309 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       612 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1309 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1309 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14399 |     14574 |     14762 |     15000 |     18203 |     18985 |     18985 |        66 |
|                  jbird                   |      4492 |      4616 |      4678 |      4735 |      4805 |      4948 |      5039 |       214 |
|                    Δ                     |     -9907 |     -9958 |    -10084 |    -10265 |    -13398 |    -14037 |    -13946 |       148 |
|              Improvement %               |        69 |        68 |        68 |        68 |        74 |        74 |        73 |       148 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14398 |     14574 |     14754 |     14991 |     18203 |     18996 |     18996 |        66 |
|                  jbird                   |      4494 |      4616 |      4678 |      4735 |      4801 |      4948 |      5034 |       214 |
|                    Δ                     |     -9904 |     -9958 |    -10076 |    -10256 |    -13402 |    -14048 |    -13962 |       148 |
|              Improvement %               |        69 |        68 |        68 |        68 |        74 |        74 |        73 |       148 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        69 |        69 |        68 |        67 |        55 |        53 |        53 |        66 |
|                  jbird                   |       223 |       217 |       214 |       211 |       208 |       202 |       198 |       214 |
|                    Δ                     |       154 |       148 |       146 |       144 |       153 |       149 |       145 |       148 |
|              Improvement %               |       223 |       214 |       215 |       215 |       278 |       281 |       274 |       148 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        45 |        46 |        46 |        46 |        46 |        46 |        46 |        66 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       214 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        66 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        66 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        66 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       214 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        66 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       214 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       148 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       148 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       326 |       326 |       326 |       327 |       327 |       329 |       329 |        66 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       129 |       214 |
|                    Δ                     |      -198 |      -198 |      -198 |      -199 |      -199 |      -200 |      -200 |       148 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |       148 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        66 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       214 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15858 |     15991 |     16130 |     16392 |     18039 |     19084 |     19084 |        61 |
|                  jbird                   |      4920 |      5071 |      5124 |      5181 |      5243 |      5394 |      5533 |       195 |
|                    Δ                     |    -10938 |    -10920 |    -11006 |    -11211 |    -12796 |    -13690 |    -13551 |       134 |
|              Improvement %               |        69 |        68 |        68 |        68 |        71 |        72 |        71 |       134 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15856 |     15983 |     16122 |     16392 |     18022 |     19087 |     19087 |        61 |
|                  jbird                   |      4921 |      5071 |      5124 |      5181 |      5247 |      5399 |      5535 |       195 |
|                    Δ                     |    -10935 |    -10912 |    -10998 |    -11211 |    -12775 |    -13688 |    -13552 |       134 |
|              Improvement %               |        69 |        68 |        68 |        68 |        71 |        72 |        71 |       134 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        63 |        62 |        61 |        55 |        52 |        52 |        61 |
|                  jbird                   |       203 |       197 |       195 |       193 |       191 |       185 |       181 |       195 |
|                    Δ                     |       140 |       134 |       133 |       132 |       136 |       133 |       129 |       134 |
|              Improvement %               |       222 |       213 |       215 |       216 |       247 |       256 |       248 |       134 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        45 |        46 |        46 |        46 |        46 |        46 |        46 |        61 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        61 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       195 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       134 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       134 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       332 |       332 |       332 |       332 |       332 |       334 |       334 |        61 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |      -198 |      -198 |      -198 |      -197 |      -197 |      -198 |      -198 |       134 |
|              Improvement %               |        60 |        60 |        60 |        59 |        59 |        59 |        59 |       134 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       163 |       196 |       200 |       206 |       215 |       236 |       334 |      4850 |
|                  jbird                   |        58 |        59 |        60 |        62 |        64 |        78 |       147 |     15523 |
|                    Δ                     |      -105 |      -137 |      -140 |      -144 |      -151 |      -158 |      -187 |     10673 |
|              Improvement %               |        64 |        70 |        70 |        70 |        70 |        67 |        56 |     10673 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       164 |       198 |       201 |       208 |       217 |       236 |       336 |      4850 |
|                  jbird                   |        59 |        60 |        61 |        64 |        66 |        79 |       154 |     15523 |
|                    Δ                     |      -105 |      -138 |      -140 |      -144 |      -151 |      -157 |      -182 |     10673 |
|              Improvement %               |        64 |        70 |        70 |        69 |        70 |        67 |        54 |     10673 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6152 |      5095 |      5011 |      4859 |      4643 |      4235 |      2991 |      4850 |
|                  jbird                   |     17391 |     17007 |     16783 |     16079 |     15679 |     12751 |      6784 |     15523 |
|                    Δ                     |     11239 |     11912 |     11772 |     11220 |     11036 |      8516 |      3793 |     10673 |
|              Improvement %               |       183 |       234 |       235 |       231 |       238 |       201 |       127 |     10673 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4850 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15523 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10673 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10673 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4850 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10673 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10673 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4850 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10673 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10673 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4850 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10673 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10673 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4850 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15523 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     10673 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10673 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4065 |      4067 |      4069 |      4073 |      4086 |      4127 |      4156 |      4850 |
|                  jbird                   |      1628 |      1629 |      1630 |      1631 |      1631 |      1649 |      1686 |     15523 |
|                    Δ                     |     -2437 |     -2438 |     -2439 |     -2442 |     -2455 |     -2478 |     -2470 |     10673 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |     10673 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4850 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10673 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10673 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       171 |       198 |       201 |       207 |       216 |       235 |       381 |      4811 |
|                  jbird                   |        62 |        64 |        65 |        68 |        69 |        85 |       106 |     14287 |
|                    Δ                     |      -109 |      -134 |      -136 |      -139 |      -147 |      -150 |      -275 |      9476 |
|              Improvement %               |        64 |        68 |        68 |        67 |        68 |        64 |        72 |      9476 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       173 |       200 |       203 |       209 |       218 |       235 |       382 |      4811 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        86 |       102 |     14287 |
|                    Δ                     |      -109 |      -134 |      -136 |      -140 |      -147 |      -149 |      -280 |      9476 |
|              Improvement %               |        63 |        67 |        67 |        67 |        67 |        63 |        73 |      9476 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5848 |      5047 |      4971 |      4831 |      4631 |      4259 |      2627 |      4811 |
|                  jbird                   |     16064 |     15559 |     15375 |     14783 |     14415 |     11751 |      9449 |     14287 |
|                    Δ                     |     10216 |     10512 |     10404 |      9952 |      9784 |      7492 |      6822 |      9476 |
|              Improvement %               |       175 |       208 |       209 |       206 |       211 |       176 |       260 |      9476 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4811 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14287 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9476 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9476 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4811 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9476 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9476 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4811 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9476 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9476 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4811 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9476 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9476 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4811 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14287 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9476 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9476 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4131 |      4133 |      4135 |      4139 |      4151 |      4192 |      4210 |      4811 |
|                  jbird                   |      1706 |      1707 |      1708 |      1709 |      1709 |      1727 |      1762 |     14287 |
|                    Δ                     |     -2425 |     -2426 |     -2427 |     -2430 |     -2442 |     -2465 |     -2448 |      9476 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      9476 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4811 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9476 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9476 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        72 |        76 |        79 |        81 |        83 |        99 |       121 |     12100 |
|                  jbird                   |        57 |        64 |        66 |        69 |        71 |        84 |       128 |     14197 |
|                    Δ                     |       -15 |       -12 |       -13 |       -12 |       -12 |       -15 |         7 |      2097 |
|              Improvement %               |        21 |        16 |        16 |        15 |        14 |        15 |        -6 |      2097 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        74 |        78 |        80 |        83 |        85 |        98 |       118 |     12100 |
|                  jbird                   |        59 |        66 |        68 |        71 |        73 |        85 |       132 |     14197 |
|                    Δ                     |       -15 |       -12 |       -12 |       -12 |       -12 |       -13 |        14 |      2097 |
|              Improvement %               |        20 |        15 |        15 |        14 |        14 |        13 |       -12 |      2097 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        13 |        13 |        12 |        12 |        10 |         8 |     12100 |
|                  jbird                   |        18 |        16 |        15 |        14 |        14 |        12 |         8 |     14197 |
|                    Δ                     |         4 |         3 |         2 |         2 |         2 |         2 |         0 |      2097 |
|              Improvement %               |        29 |        23 |        15 |        17 |        17 |        20 |         0 |      2097 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     12100 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12100 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2097 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12100 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2097 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2097 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     12100 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14197 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |      2097 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      2097 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2645 |      2646 |      2646 |      2646 |      2646 |      2662 |      2853 |     12100 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2237 |     14197 |
|                    Δ                     |      -691 |      -691 |      -691 |      -691 |      -691 |      -692 |      -616 |      2097 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        22 |      2097 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12100 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2097 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2097 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6601 |      6685 |      6750 |      6799 |      6861 |      7102 |      7185 |       148 |
|                  jbird                   |      3199 |      3351 |      3404 |      3459 |      3508 |      3672 |      3716 |       293 |
|                    Δ                     |     -3402 |     -3334 |     -3346 |     -3340 |     -3353 |     -3430 |     -3469 |       145 |
|              Improvement %               |        52 |        50 |        50 |        49 |        49 |        48 |        48 |       145 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6596 |      6689 |      6750 |      6799 |      6869 |      7098 |      7180 |       148 |
|                  jbird                   |      3201 |      3353 |      3402 |      3455 |      3506 |      3678 |      3719 |       293 |
|                    Δ                     |     -3395 |     -3336 |     -3348 |     -3344 |     -3363 |     -3420 |     -3461 |       145 |
|              Improvement %               |        51 |        50 |        50 |        49 |        49 |        48 |        48 |       145 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       151 |       150 |       148 |       147 |       146 |       141 |       139 |       148 |
|                  jbird                   |       313 |       299 |       294 |       289 |       285 |       272 |       269 |       293 |
|                    Δ                     |       162 |       149 |       146 |       142 |       139 |       131 |       130 |       145 |
|              Improvement %               |       107 |        99 |        99 |        97 |        95 |        93 |        94 |       145 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       148 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       148 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       293 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       145 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       145 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       148 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       293 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       145 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       145 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       209 |       209 |       209 |       209 |       209 |       209 |       210 |       148 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       293 |
|                    Δ                     |       -93 |       -93 |       -93 |       -93 |       -93 |       -93 |       -93 |       145 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       145 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       148 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       293 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       145 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       145 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        48 |        48 |        51 |        52 |        66 |        90 |     18791 |
|                  jbird                   |        20 |        21 |        21 |        21 |        22 |        30 |        63 |     40619 |
|                    Δ                     |       -27 |       -27 |       -27 |       -30 |       -30 |       -36 |       -27 |     21828 |
|              Improvement %               |        57 |        56 |        56 |        59 |        58 |        55 |        30 |     21828 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        50 |        52 |        54 |        67 |        90 |     18791 |
|                  jbird                   |        22 |        22 |        22 |        23 |        24 |        33 |        71 |     40619 |
|                    Δ                     |       -27 |       -28 |       -28 |       -29 |       -30 |       -34 |       -19 |     21828 |
|              Improvement %               |        55 |        56 |        56 |        56 |        56 |        51 |        21 |     21828 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        21 |        21 |        20 |        19 |        15 |        11 |     18791 |
|                  jbird                   |        50 |        49 |        49 |        47 |        45 |        33 |        16 |     40619 |
|                    Δ                     |        29 |        28 |        28 |        27 |        26 |        18 |         5 |     21828 |
|              Improvement %               |       138 |       133 |       133 |       135 |       137 |       120 |        45 |     21828 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        32 |        32 |        32 |        32 |        32 |     18791 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40619 |
|                    Δ                     |         0 |         1 |         0 |         0 |         0 |         0 |         0 |     21828 |
|              Improvement %               |         0 |        -3 |         0 |         0 |         0 |         0 |         0 |     21828 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18791 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21828 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21828 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18791 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21828 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21828 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18791 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21828 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21828 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18791 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40619 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     21828 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     21828 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1578 |      1579 |      1579 |      1579 |      1579 |      1594 |      1637 |     18791 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       602 |     40619 |
|                    Δ                     |     -1021 |     -1021 |     -1021 |     -1020 |     -1020 |     -1026 |     -1035 |     21828 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        63 |     21828 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18791 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21828 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21828 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        77 |        79 |        81 |        83 |        85 |       104 |       151 |     11706 |
|                  jbird                   |        49 |        52 |        54 |        55 |        57 |        69 |       134 |     17459 |
|                    Δ                     |       -28 |       -27 |       -27 |       -28 |       -28 |       -35 |       -17 |      5753 |
|              Improvement %               |        36 |        34 |        33 |        34 |        33 |        34 |        11 |      5753 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        78 |        80 |        83 |        85 |        86 |       103 |       144 |     11706 |
|                  jbird                   |        51 |        54 |        55 |        57 |        58 |        70 |       136 |     17459 |
|                    Δ                     |       -27 |       -26 |       -28 |       -28 |       -28 |       -33 |        -8 |      5753 |
|              Improvement %               |        35 |        32 |        34 |        33 |        33 |        32 |         6 |      5753 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        12 |        12 |        12 |        10 |         7 |     11706 |
|                  jbird                   |        20 |        19 |        19 |        18 |        18 |        14 |         7 |     17459 |
|                    Δ                     |         7 |         6 |         7 |         6 |         6 |         4 |         0 |      5753 |
|              Improvement %               |        54 |        46 |        58 |        50 |        50 |        40 |         0 |      5753 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     11706 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5753 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5753 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5753 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5753 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5753 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5753 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11706 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5753 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5753 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11706 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17459 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      5753 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      5753 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2560 |      2562 |      2562 |      2562 |      2562 |      2605 |      2760 |     11706 |
|                  jbird                   |      1561 |      1562 |      1562 |      1562 |      1562 |      1574 |      1773 |     17459 |
|                    Δ                     |      -999 |     -1000 |     -1000 |     -1000 |     -1000 |     -1031 |      -987 |      5753 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        40 |        36 |      5753 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11706 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5753 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5753 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        56 |        58 |        58 |        61 |        62 |        79 |       150 |     15816 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        87 |     26403 |
|                    Δ                     |       -24 |       -25 |       -24 |       -26 |       -26 |       -33 |       -63 |     10587 |
|              Improvement %               |        43 |        43 |        41 |        43 |        42 |        42 |        42 |     10587 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        58 |        59 |        60 |        63 |        64 |        79 |       152 |     15816 |
|                  jbird                   |        34 |        35 |        35 |        37 |        38 |        48 |        90 |     26403 |
|                    Δ                     |       -24 |       -24 |       -25 |       -26 |       -26 |       -31 |       -62 |     10587 |
|              Improvement %               |        41 |        41 |        42 |        41 |        41 |        39 |        41 |     10587 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        17 |        17 |        16 |        16 |        13 |         7 |     15816 |
|                  jbird                   |        31 |        30 |        30 |        28 |        28 |        22 |        12 |     26403 |
|                    Δ                     |        13 |        13 |        13 |        12 |        12 |         9 |         5 |     10587 |
|              Improvement %               |        72 |        76 |        76 |        75 |        75 |        69 |        71 |     10587 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15816 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     26403 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10587 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10587 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15816 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10587 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10587 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15816 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10587 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10587 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15816 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     10587 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     10587 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15816 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26403 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |     10587 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     10587 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1552 |      1552 |      1552 |      1552 |      1569 |      1623 |     15816 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       952 |      1017 |     26403 |
|                    Δ                     |      -605 |      -605 |      -605 |      -605 |      -605 |      -617 |      -606 |     10587 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        37 |     10587 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15816 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     10587 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     10587 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91333 |    117055 |    139903 |    142463 |    147839 |    172031 |    271292 |      7240 |
|                  jbird                   |      7292 |      7543 |      7627 |      7875 |      8083 |     10047 |     43750 |     89326 |
|                    Δ                     |    -84041 |   -109512 |   -132276 |   -134588 |   -139756 |   -161984 |   -227542 |     82086 |
|              Improvement %               |        92 |        94 |        95 |        94 |        95 |        94 |        84 |     82086 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     92957 |    118783 |    141567 |    144127 |    149631 |    172927 |    272958 |      7240 |
|                  jbird                   |      8958 |      9215 |      9335 |      9631 |      9879 |     12503 |     40292 |     89326 |
|                    Δ                     |    -83999 |   -109568 |   -132232 |   -134496 |   -139752 |   -160424 |   -232666 |     82086 |
|              Improvement %               |        90 |        92 |        93 |        93 |        93 |        93 |        85 |     82086 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10949 |      8551 |      7151 |      7023 |      6767 |      5815 |      3686 |      7240 |
|                  jbird                   |    137137 |    132735 |    131199 |    127039 |    123775 |     99583 |     22857 |     89326 |
|                    Δ                     |    126188 |    124184 |    124048 |    120016 |    117008 |     93768 |     19171 |     82086 |
|              Improvement %               |      1153 |      1452 |      1735 |      1709 |      1729 |      1613 |       520 |     82086 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7240 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     89326 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82086 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82086 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7240 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82086 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82086 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7240 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82086 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82086 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7240 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     82086 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     82086 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      7240 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89326 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     82086 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     82086 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2040 |      2041 |      2041 |      2041 |      2045 |      2059 |      2075 |      7240 |
|                  jbird                   |       203 |       203 |       204 |       204 |       204 |       208 |       244 |     89326 |
|                    Δ                     |     -1837 |     -1838 |     -1837 |     -1837 |     -1841 |     -1851 |     -1831 |     82086 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        88 |     82086 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7240 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     82086 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     82086 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1929 |      1967 |      1999 |      2031 |      2065 |      2222 |      2345 |       497 |
|                  jbird                   |       629 |       644 |       655 |       670 |       687 |       735 |       836 |      1506 |
|                    Δ                     |     -1300 |     -1323 |     -1344 |     -1361 |     -1378 |     -1487 |     -1509 |      1009 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        64 |      1009 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1931 |      1970 |      2000 |      2030 |      2063 |      2226 |      2348 |       497 |
|                  jbird                   |       630 |       646 |       657 |       671 |       688 |       737 |       839 |      1506 |
|                    Δ                     |     -1301 |     -1324 |     -1343 |     -1359 |     -1375 |     -1489 |     -1509 |      1009 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        64 |      1009 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       518 |       509 |       500 |       492 |       484 |       450 |       426 |       497 |
|                  jbird                   |      1591 |      1554 |      1527 |      1494 |      1457 |      1361 |      1197 |      1506 |
|                    Δ                     |      1073 |      1045 |      1027 |      1002 |       973 |       911 |       771 |      1009 |
|              Improvement %               |       207 |       205 |       205 |       204 |       201 |       202 |       181 |      1009 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       497 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1506 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1009 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |      1009 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1009 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1009 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       497 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1009 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1009 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       497 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1009 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1009 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       497 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1506 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      1009 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      1009 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       497 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1506 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -26 |       -26 |      1009 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        60 |        60 |      1009 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       497 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1009 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1009 |

<p>
</details>

