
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
|                  freddy                  |      2721 |      3211 |      3262 |      3336 |      3391 |      4100 |      4571 |       304 |
|                  jbird                   |       901 |       952 |       975 |       992 |      1013 |      1117 |      1296 |      1019 |
|                    Δ                     |     -1820 |     -2259 |     -2287 |     -2344 |     -2378 |     -2983 |     -3275 |       715 |
|              Improvement %               |        67 |        70 |        70 |        70 |        70 |        73 |        72 |       715 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2716 |      3213 |      3262 |      3334 |      3391 |      4102 |      4568 |       304 |
|                  jbird                   |       902 |       954 |       976 |       993 |      1012 |      1104 |      1292 |      1019 |
|                    Δ                     |     -1814 |     -2259 |     -2286 |     -2341 |     -2379 |     -2998 |     -3276 |       715 |
|              Improvement %               |        67 |        70 |        70 |        70 |        70 |        73 |        72 |       715 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       368 |       311 |       307 |       300 |       295 |       244 |       219 |       304 |
|                  jbird                   |      1110 |      1050 |      1026 |      1008 |       988 |       895 |       772 |      1019 |
|                    Δ                     |       742 |       739 |       719 |       708 |       693 |       651 |       553 |       715 |
|              Improvement %               |       202 |       238 |       234 |       236 |       235 |       267 |       253 |       715 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       304 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1019 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       304 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1019 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       304 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1019 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       304 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1019 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       715 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       715 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        65 |        66 |       304 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1019 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       715 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        61 |       715 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       304 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1019 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       715 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3164 |      3254 |      3312 |      3369 |      3406 |      3746 |      4129 |       301 |
|                  jbird                   |       993 |      1054 |      1074 |      1091 |      1106 |      1141 |      1191 |       929 |
|                    Δ                     |     -2171 |     -2200 |     -2238 |     -2278 |     -2300 |     -2605 |     -2938 |       628 |
|              Improvement %               |        69 |        68 |        68 |        68 |        68 |        70 |        71 |       628 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3160 |      3252 |      3305 |      3369 |      3404 |      3744 |      4134 |       301 |
|                  jbird                   |       995 |      1055 |      1076 |      1092 |      1106 |      1137 |      1171 |       929 |
|                    Δ                     |     -2165 |     -2197 |     -2229 |     -2277 |     -2298 |     -2607 |     -2963 |       628 |
|              Improvement %               |        69 |        68 |        67 |        68 |        68 |        70 |        72 |       628 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       316 |       307 |       302 |       297 |       294 |       267 |       242 |       301 |
|                  jbird                   |      1007 |       949 |       931 |       917 |       904 |       877 |       839 |       929 |
|                    Δ                     |       691 |       642 |       629 |       620 |       610 |       610 |       597 |       628 |
|              Improvement %               |       219 |       209 |       208 |       209 |       207 |       228 |       247 |       628 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       301 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       301 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       301 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       301 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       301 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       929 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       628 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       628 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        66 |        66 |        67 |       301 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       929 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       628 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |       628 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       301 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       708 |       810 |       831 |       851 |       865 |       909 |       990 |      1200 |
|                  jbird                   |       229 |       243 |       251 |       256 |       264 |       283 |       343 |      3929 |
|                    Δ                     |      -479 |      -567 |      -580 |      -595 |      -601 |      -626 |      -647 |      2729 |
|              Improvement %               |        68 |        70 |        70 |        70 |        69 |        69 |        65 |      2729 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       710 |       812 |       832 |       851 |       866 |       907 |       985 |      1200 |
|                  jbird                   |       231 |       245 |       253 |       258 |       265 |       282 |       322 |      3929 |
|                    Δ                     |      -479 |      -567 |      -579 |      -593 |      -601 |      -625 |      -663 |      2729 |
|              Improvement %               |        67 |        70 |        70 |        70 |        69 |        69 |        67 |      2729 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1412 |      1234 |      1203 |      1175 |      1156 |      1096 |      1010 |      1200 |
|                  jbird                   |      4364 |      4111 |      3989 |      3903 |      3789 |      3531 |      2912 |      3929 |
|                    Δ                     |      2952 |      2877 |      2786 |      2728 |      2633 |      2435 |      1902 |      2729 |
|              Improvement %               |       209 |       233 |       232 |       232 |       228 |       222 |       188 |      2729 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1200 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2729 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2729 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1200 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2729 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2729 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1200 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3929 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2729 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2729 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1200 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3929 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2729 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2729 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1200 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3929 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2729 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2729 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16164 |     16171 |     16171 |     16187 |     16220 |     16368 |     16398 |      1200 |
|                  jbird                   |      6463 |      6463 |      6468 |      6468 |      6480 |      6525 |      6642 |      3929 |
|                    Δ                     |     -9701 |     -9708 |     -9703 |     -9719 |     -9740 |     -9843 |     -9756 |      2729 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |      2729 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1200 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3929 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2729 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2729 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       708 |       809 |       829 |       846 |       862 |       909 |      1045 |      1203 |
|                  jbird                   |       250 |       266 |       275 |       281 |       289 |       306 |       450 |      3588 |
|                    Δ                     |      -458 |      -543 |      -554 |      -565 |      -573 |      -603 |      -595 |      2385 |
|              Improvement %               |        65 |        67 |        67 |        67 |        66 |        66 |        57 |      2385 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       709 |       811 |       830 |       847 |       862 |       904 |      1047 |      1203 |
|                  jbird                   |       252 |       268 |       277 |       283 |       290 |       306 |       452 |      3588 |
|                    Δ                     |      -457 |      -543 |      -553 |      -564 |      -572 |      -598 |      -595 |      2385 |
|              Improvement %               |        64 |        67 |        67 |        67 |        66 |        66 |        57 |      2385 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1413 |      1236 |      1206 |      1182 |      1161 |      1100 |       957 |      1203 |
|                  jbird                   |      4003 |      3759 |      3639 |      3561 |      3463 |      3267 |      2221 |      3588 |
|                    Δ                     |      2590 |      2523 |      2433 |      2379 |      2302 |      2167 |      1264 |      2385 |
|              Improvement %               |       183 |       204 |       202 |       201 |       198 |       197 |       132 |      2385 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1203 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3588 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2385 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2385 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1203 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3588 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2385 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2385 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1203 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3588 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2385 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2385 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1203 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3588 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2385 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2385 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1203 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3588 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2385 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2385 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16434 |     16441 |     16441 |     16458 |     16490 |     16638 |     16700 |      1203 |
|                  jbird                   |      6775 |      6779 |      6779 |      6783 |      6795 |      6840 |      6947 |      3588 |
|                    Δ                     |     -9659 |     -9662 |     -9662 |     -9675 |     -9695 |     -9798 |     -9753 |      2385 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      2385 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1203 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3588 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2385 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2385 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1471 |      1585 |      1617 |      1649 |      1667 |      1809 |      1877 |       616 |
|                  jbird                   |       447 |       481 |       491 |       503 |       517 |       540 |       707 |      2012 |
|                    Δ                     |     -1024 |     -1104 |     -1126 |     -1146 |     -1150 |     -1269 |     -1170 |      1396 |
|              Improvement %               |        70 |        70 |        70 |        69 |        69 |        70 |        62 |      1396 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1473 |      1586 |      1616 |      1650 |      1667 |      1818 |      1870 |       616 |
|                  jbird                   |       449 |       483 |       493 |       504 |       517 |       541 |       689 |      2012 |
|                    Δ                     |     -1024 |     -1103 |     -1123 |     -1146 |     -1150 |     -1277 |     -1181 |      1396 |
|              Improvement %               |        70 |        70 |        69 |        69 |        69 |        70 |        63 |      1396 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       680 |       631 |       619 |       607 |       600 |       553 |       533 |       616 |
|                  jbird                   |      2235 |      2079 |      2036 |      1988 |      1937 |      1852 |      1414 |      2012 |
|                    Δ                     |      1555 |      1448 |      1417 |      1381 |      1337 |      1299 |       881 |      1396 |
|              Improvement %               |       229 |       229 |       229 |       228 |       223 |       235 |       165 |      1396 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |       616 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2012 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1396 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1396 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       616 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2012 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1396 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1396 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       616 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2012 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1396 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1396 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       616 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2012 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1396 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1396 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       616 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2012 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1396 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1396 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        33 |        33 |       616 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2012 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |      1396 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        61 |        61 |      1396 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       616 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2012 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1396 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1396 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1501 |      1621 |      1655 |      1688 |      1704 |      1881 |      1941 |       602 |
|                  jbird                   |       491 |       521 |       533 |       545 |       557 |       584 |       666 |      1860 |
|                    Δ                     |     -1010 |     -1100 |     -1122 |     -1143 |     -1147 |     -1297 |     -1275 |      1258 |
|              Improvement %               |        67 |        68 |        68 |        68 |        67 |        69 |        66 |      1258 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1503 |      1621 |      1655 |      1688 |      1703 |      1883 |      1947 |       602 |
|                  jbird                   |       493 |       523 |       535 |       546 |       557 |       584 |       668 |      1860 |
|                    Δ                     |     -1010 |     -1098 |     -1120 |     -1142 |     -1146 |     -1299 |     -1279 |      1258 |
|              Improvement %               |        67 |        68 |        68 |        68 |        67 |        69 |        66 |      1258 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       666 |       617 |       604 |       593 |       587 |       532 |       515 |       602 |
|                  jbird                   |      2035 |      1920 |      1877 |      1836 |      1795 |      1713 |      1502 |      1860 |
|                    Δ                     |      1369 |      1303 |      1273 |      1243 |      1208 |      1181 |       987 |      1258 |
|              Improvement %               |       206 |       211 |       211 |       210 |       206 |       222 |       192 |      1258 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |       602 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1860 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      1258 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      1258 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       602 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1860 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1258 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1258 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       602 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1860 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1258 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1258 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       602 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1860 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1258 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1258 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       602 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1860 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1258 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1258 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       602 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1860 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |      1258 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      1258 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       602 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1860 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1258 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1258 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16011 |     16171 |     16310 |     16417 |     18170 |     18500 |     18500 |        61 |
|                  jbird                   |      4664 |      4796 |      4858 |      4919 |      4956 |      5054 |      5125 |       206 |
|                    Δ                     |    -11347 |    -11375 |    -11452 |    -11498 |    -13214 |    -13446 |    -13375 |       145 |
|              Improvement %               |        71 |        70 |        70 |        70 |        73 |        73 |        72 |       145 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16001 |     16163 |     16286 |     16409 |     18153 |     18488 |     18488 |        61 |
|                  jbird                   |      4661 |      4796 |      4854 |      4911 |      4956 |      5050 |      5086 |       206 |
|                    Δ                     |    -11340 |    -11367 |    -11432 |    -11498 |    -13197 |    -13438 |    -13402 |       145 |
|              Improvement %               |        71 |        70 |        70 |        70 |        73 |        73 |        72 |       145 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        62 |        62 |        61 |        61 |        55 |        54 |        54 |        61 |
|                  jbird                   |       214 |       209 |       206 |       203 |       202 |       198 |       195 |       206 |
|                    Δ                     |       152 |       147 |       145 |       142 |       147 |       144 |       141 |       145 |
|              Improvement %               |       245 |       237 |       238 |       233 |       267 |       267 |       261 |       145 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        61 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       206 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |
|              Improvement %               |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       145 |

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
|                  freddy                  |       323 |       323 |       323 |       323 |       324 |       325 |       325 |        61 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       130 |       206 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -195 |      -195 |      -195 |       145 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       145 |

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
|                  freddy                  |     14379 |     16286 |     16450 |     16597 |     18252 |     18794 |     18794 |        61 |
|                  jbird                   |      5135 |      5415 |      5599 |      5865 |      6210 |      6717 |      6776 |       176 |
|                    Δ                     |     -9244 |    -10871 |    -10851 |    -10732 |    -12042 |    -12077 |    -12018 |       115 |
|              Improvement %               |        64 |        67 |        66 |        65 |        66 |        64 |        64 |       115 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14373 |     16286 |     16441 |     16581 |     18235 |     18784 |     18784 |        61 |
|                  jbird                   |      5137 |      5407 |      5591 |      5857 |      6201 |      6726 |      6759 |       176 |
|                    Δ                     |     -9236 |    -10879 |    -10850 |    -10724 |    -12034 |    -12058 |    -12025 |       115 |
|              Improvement %               |        64 |        67 |        66 |        65 |        66 |        64 |        64 |       115 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        70 |        61 |        61 |        60 |        55 |        53 |        53 |        61 |
|                  jbird                   |       195 |       185 |       178 |       170 |       161 |       149 |       148 |       176 |
|                    Δ                     |       125 |       124 |       117 |       110 |       106 |        96 |        95 |       115 |
|              Improvement %               |       179 |       203 |       192 |       183 |       193 |       181 |       179 |       115 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        61 |
|                  jbird                   |        43 |        45 |        45 |        45 |        45 |        45 |        45 |       176 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |
|              Improvement %               |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        61 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       176 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        61 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       176 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       115 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       115 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       329 |       329 |       329 |       329 |       329 |       331 |       331 |        61 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       176 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -194 |      -195 |      -195 |       115 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       115 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        61 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       176 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       115 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       169 |       197 |       204 |       210 |       217 |       237 |       378 |      4788 |
|                  jbird                   |        58 |        61 |        63 |        64 |        67 |        81 |       157 |     14950 |
|                    Δ                     |      -111 |      -136 |      -141 |      -146 |      -150 |      -156 |      -221 |     10162 |
|              Improvement %               |        66 |        69 |        69 |        70 |        69 |        66 |        58 |     10162 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       171 |       199 |       205 |       212 |       219 |       233 |       380 |      4788 |
|                  jbird                   |        60 |        62 |        65 |        66 |        69 |        79 |       134 |     14950 |
|                    Δ                     |      -111 |      -137 |      -140 |      -146 |      -150 |      -154 |      -246 |     10162 |
|              Improvement %               |        65 |        69 |        68 |        69 |        68 |        66 |        65 |     10162 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5919 |      5071 |      4911 |      4763 |      4599 |      4231 |      2645 |      4788 |
|                  jbird                   |     17217 |     16495 |     15895 |     15607 |     14911 |     12431 |      6376 |     14950 |
|                    Δ                     |     11298 |     11424 |     10984 |     10844 |     10312 |      8200 |      3731 |     10162 |
|              Improvement %               |       191 |       225 |       224 |       228 |       224 |       194 |       141 |     10162 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4788 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14950 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10162 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4788 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14950 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10162 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4788 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14950 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10162 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10162 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4788 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14950 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10162 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10162 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4788 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14950 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     10162 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10162 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4031 |      4033 |      4033 |      4039 |      4051 |      4090 |      4111 |      4788 |
|                  jbird                   |      1637 |      1638 |      1639 |      1639 |      1642 |      1658 |      1690 |     14950 |
|                    Δ                     |     -2394 |     -2395 |     -2394 |     -2400 |     -2409 |     -2432 |     -2421 |     10162 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |     10162 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4788 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14950 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10162 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10162 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       183 |       200 |       207 |       213 |       221 |       240 |       369 |      4721 |
|                  jbird                   |        64 |        67 |        69 |        71 |        74 |        87 |       160 |     13613 |
|                    Δ                     |      -119 |      -133 |      -138 |      -142 |      -147 |      -153 |      -209 |      8892 |
|              Improvement %               |        65 |        66 |        67 |        67 |        67 |        64 |        57 |      8892 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       185 |       202 |       209 |       215 |       222 |       239 |       371 |      4721 |
|                  jbird                   |        65 |        69 |        71 |        72 |        76 |        87 |       162 |     13613 |
|                    Δ                     |      -120 |      -133 |      -138 |      -143 |      -146 |      -152 |      -209 |      8892 |
|              Improvement %               |        65 |        66 |        66 |        67 |        66 |        64 |        56 |      8892 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5471 |      5003 |      4839 |      4699 |      4539 |      4167 |      2708 |      4721 |
|                  jbird                   |     15727 |     14967 |     14423 |     14191 |     13503 |     11455 |      6250 |     13613 |
|                    Δ                     |     10256 |      9964 |      9584 |      9492 |      8964 |      7288 |      3542 |      8892 |
|              Improvement %               |       187 |       199 |       198 |       202 |       197 |       175 |       131 |      8892 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4721 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13613 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8892 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8892 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4721 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13613 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8892 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8892 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4721 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13613 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8892 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8892 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4721 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13613 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8892 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8892 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4721 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13613 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      8892 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8892 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4099 |      4100 |      4100 |      4106 |      4116 |      4157 |      4175 |      4721 |
|                  jbird                   |      1716 |      1716 |      1716 |      1717 |      1721 |      1738 |      1775 |     13613 |
|                    Δ                     |     -2383 |     -2384 |     -2384 |     -2389 |     -2395 |     -2419 |     -2400 |      8892 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        57 |      8892 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4721 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13613 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8892 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8892 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        74 |        80 |        82 |        84 |        88 |       103 |       150 |     11600 |
|                  jbird                   |        60 |        65 |        69 |        72 |        76 |        88 |       173 |     13674 |
|                    Δ                     |       -14 |       -15 |       -13 |       -12 |       -12 |       -15 |        23 |      2074 |
|              Improvement %               |        19 |        19 |        16 |        14 |        14 |        15 |       -15 |      2074 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        75 |        81 |        84 |        86 |        90 |       100 |       131 |     11600 |
|                  jbird                   |        61 |        67 |        71 |        74 |        78 |        88 |       175 |     13674 |
|                    Δ                     |       -14 |       -14 |       -13 |       -12 |       -12 |       -12 |        44 |      2074 |
|              Improvement %               |        19 |        17 |        15 |        14 |        13 |        12 |       -34 |      2074 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        13 |        12 |        12 |        11 |        10 |         7 |     11600 |
|                  jbird                   |        17 |        15 |        15 |        14 |        13 |        11 |         6 |     13674 |
|                    Δ                     |         3 |         2 |         3 |         2 |         2 |         1 |        -1 |      2074 |
|              Improvement %               |        21 |        15 |        25 |        17 |        18 |        10 |       -14 |      2074 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11600 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11600 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11600 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11600 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13674 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2074 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2074 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     11600 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13674 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |      2074 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      2074 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2646 |      2646 |      2646 |      2646 |      2646 |      2662 |      2842 |     11600 |
|                  jbird                   |      1984 |      1985 |      1985 |      1985 |      1985 |      2000 |      2246 |     13674 |
|                    Δ                     |      -662 |      -661 |      -661 |      -661 |      -661 |      -662 |      -596 |      2074 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        21 |      2074 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11600 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13674 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2074 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2074 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6901 |      7029 |      7111 |      7172 |      7229 |      7295 |      7382 |       141 |
|                  jbird                   |      3673 |      3871 |      3940 |      4008 |      4069 |      4143 |      4168 |       254 |
|                    Δ                     |     -3228 |     -3158 |     -3171 |     -3164 |     -3160 |     -3152 |     -3214 |       113 |
|              Improvement %               |        47 |        45 |        45 |        44 |        44 |        43 |        44 |       113 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6901 |      7033 |      7102 |      7168 |      7225 |      7291 |      7351 |       141 |
|                  jbird                   |      3669 |      3869 |      3942 |      4008 |      4063 |      4145 |      4174 |       254 |
|                    Δ                     |     -3232 |     -3164 |     -3160 |     -3160 |     -3162 |     -3146 |     -3177 |       113 |
|              Improvement %               |        47 |        45 |        44 |        44 |        44 |        43 |        43 |       113 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       145 |       142 |       141 |       139 |       138 |       137 |       135 |       141 |
|                  jbird                   |       272 |       258 |       254 |       250 |       246 |       241 |       240 |       254 |
|                    Δ                     |       127 |       116 |       113 |       111 |       108 |       104 |       105 |       113 |
|              Improvement %               |        88 |        82 |        80 |        80 |        78 |        76 |        78 |       113 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       141 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       254 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       113 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       113 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       141 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       113 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       113 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       141 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       113 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       113 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       141 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       254 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       113 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       113 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       141 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       254 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       113 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       113 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       210 |       210 |       210 |       210 |       210 |       211 |       211 |       141 |
|                  jbird                   |       132 |       132 |       132 |       132 |       132 |       132 |       133 |       254 |
|                    Δ                     |       -78 |       -78 |       -78 |       -78 |       -78 |       -79 |       -78 |       113 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       113 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       141 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       254 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       113 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       113 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        49 |        50 |        52 |        54 |        66 |        94 |     18266 |
|                  jbird                   |        20 |        21 |        22 |        22 |        22 |        31 |        71 |     39664 |
|                    Δ                     |       -27 |       -28 |       -28 |       -30 |       -32 |       -35 |       -23 |     21398 |
|              Improvement %               |        57 |        57 |        56 |        58 |        59 |        53 |        24 |     21398 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        52 |        54 |        56 |        67 |       110 |     18266 |
|                  jbird                   |        22 |        22 |        23 |        24 |        24 |        33 |        63 |     39664 |
|                    Δ                     |       -27 |       -28 |       -29 |       -30 |       -32 |       -34 |       -47 |     21398 |
|              Improvement %               |        55 |        56 |        56 |        56 |        57 |        51 |        43 |     21398 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        21 |        20 |        19 |        18 |        15 |        11 |     18266 |
|                  jbird                   |        50 |        49 |        46 |        45 |        45 |        32 |        14 |     39664 |
|                    Δ                     |        29 |        28 |        26 |        26 |        27 |        17 |         3 |     21398 |
|              Improvement %               |       138 |       133 |       130 |       137 |       150 |       113 |        27 |     21398 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     18266 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     39664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21398 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21398 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18266 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21398 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21398 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18266 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     39664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21398 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21398 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18266 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39664 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21398 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21398 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18266 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     39664 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     21398 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     21398 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1574 |      1575 |      1575 |      1575 |      1575 |      1592 |      1634 |     18266 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       595 |     39664 |
|                    Δ                     |     -1017 |     -1017 |     -1017 |     -1016 |     -1016 |     -1024 |     -1039 |     21398 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        64 |     21398 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18266 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     39664 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21398 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21398 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        76 |        80 |        82 |        83 |        88 |       102 |       159 |     11578 |
|                  jbird                   |        52 |        55 |        57 |        58 |        61 |        73 |       153 |     16467 |
|                    Δ                     |       -24 |       -25 |       -25 |       -25 |       -27 |       -29 |        -6 |      4889 |
|              Improvement %               |        32 |        31 |        30 |        30 |        31 |        28 |         4 |      4889 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        78 |        82 |        84 |        85 |        90 |       100 |       135 |     11578 |
|                  jbird                   |        53 |        56 |        58 |        60 |        63 |        73 |       137 |     16467 |
|                    Δ                     |       -25 |       -26 |       -26 |       -25 |       -27 |       -27 |         2 |      4889 |
|              Improvement %               |        32 |        32 |        31 |        29 |        30 |        27 |        -1 |      4889 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        12 |        12 |        11 |        10 |         6 |     11578 |
|                  jbird                   |        19 |        18 |        18 |        17 |        16 |        14 |         7 |     16467 |
|                    Δ                     |         6 |         5 |         6 |         5 |         5 |         4 |         1 |      4889 |
|              Improvement %               |        46 |        38 |        50 |        42 |        45 |        40 |        17 |      4889 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11578 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4889 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4889 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11578 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4889 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4889 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11578 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4889 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4889 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11578 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16467 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      4889 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      4889 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11578 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16467 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      4889 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      4889 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2560 |      2562 |      2562 |      2562 |      2566 |      2605 |      2766 |     11578 |
|                  jbird                   |      1626 |      1626 |      1626 |      1626 |      1626 |      1642 |      1815 |     16467 |
|                    Δ                     |      -934 |      -936 |      -936 |      -936 |      -940 |      -963 |      -951 |      4889 |
|              Improvement %               |        36 |        37 |        37 |        37 |        37 |        37 |        34 |      4889 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11578 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16467 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      4889 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      4889 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        56 |        57 |        59 |        60 |        63 |        77 |       166 |     15820 |
|                  jbird                   |        34 |        35 |        37 |        38 |        40 |        50 |       112 |     24618 |
|                    Δ                     |       -22 |       -22 |       -22 |       -22 |       -23 |       -27 |       -54 |      8798 |
|              Improvement %               |        39 |        39 |        37 |        37 |        37 |        35 |        33 |      8798 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        57 |        59 |        61 |        62 |        65 |        76 |       168 |     15820 |
|                  jbird                   |        36 |        37 |        39 |        39 |        42 |        51 |        93 |     24618 |
|                    Δ                     |       -21 |       -22 |       -22 |       -23 |       -23 |       -25 |       -75 |      8798 |
|              Improvement %               |        37 |        37 |        36 |        37 |        35 |        33 |        45 |      8798 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        18 |        17 |        17 |        16 |        13 |         6 |     15820 |
|                  jbird                   |        29 |        28 |        27 |        27 |        25 |        20 |         9 |     24618 |
|                    Δ                     |        11 |        10 |        10 |        10 |         9 |         7 |         3 |      8798 |
|              Improvement %               |        61 |        56 |        59 |        59 |        56 |        54 |        50 |      8798 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15820 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24618 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8798 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8798 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15820 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24618 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8798 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8798 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15820 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24618 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8798 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8798 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15820 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24618 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      8798 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8798 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15820 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24618 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      8798 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      8798 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1553 |      1553 |      1553 |      1553 |      1569 |      1631 |     15820 |
|                  jbird                   |      1135 |      1135 |      1136 |      1136 |      1136 |      1145 |      1205 |     24618 |
|                    Δ                     |      -417 |      -418 |      -417 |      -417 |      -417 |      -424 |      -426 |      8798 |
|              Improvement %               |        27 |        27 |        27 |        27 |        27 |        27 |        26 |      8798 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15820 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24618 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      8798 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      8798 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     94708 |    137983 |    141567 |    146559 |    153727 |    170495 |    256791 |      6974 |
|                  jbird                   |      7375 |      7711 |      8003 |      8215 |      8335 |     10671 |     59583 |     85560 |
|                    Δ                     |    -87333 |   -130272 |   -133564 |   -138344 |   -145392 |   -159824 |   -197208 |     78586 |
|              Improvement %               |        92 |        94 |        94 |        94 |        95 |        94 |        77 |     78586 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     96667 |    139775 |    143359 |    148479 |    155647 |    168959 |    258584 |      6974 |
|                  jbird                   |      9041 |      9463 |      9839 |     10047 |     10255 |     14215 |     64001 |     85560 |
|                    Δ                     |    -87626 |   -130312 |   -133520 |   -138432 |   -145392 |   -154744 |   -194583 |     78586 |
|              Improvement %               |        91 |        93 |        93 |        93 |        93 |        92 |        75 |     78586 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10559 |      7251 |      7071 |      6827 |      6511 |      5871 |      3894 |      6974 |
|                  jbird                   |    135593 |    129727 |    125055 |    121855 |    120063 |     93759 |     16783 |     85560 |
|                    Δ                     |    125034 |    122476 |    117984 |    115028 |    113552 |     87888 |     12889 |     78586 |
|              Improvement %               |      1184 |      1689 |      1669 |      1685 |      1744 |      1497 |       331 |     78586 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      6974 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     85560 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78586 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6974 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85560 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78586 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6974 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     85560 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78586 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      6974 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     85560 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     78586 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     78586 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      6974 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     85560 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     78586 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     78586 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2040 |      2040 |      2040 |      2045 |      2046 |      2060 |      2091 |      6974 |
|                  jbird                   |       204 |       205 |       205 |       205 |       205 |       209 |       236 |     85560 |
|                    Δ                     |     -1836 |     -1835 |     -1835 |     -1840 |     -1841 |     -1851 |     -1855 |     78586 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     78586 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      6974 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     85560 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     78586 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     78586 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1940 |      2011 |      2046 |      2079 |      2105 |      2206 |      2260 |       487 |
|                  jbird                   |       637 |       674 |       688 |       700 |       713 |       741 |       893 |      1445 |
|                    Δ                     |     -1303 |     -1337 |     -1358 |     -1379 |     -1392 |     -1465 |     -1367 |       958 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        66 |        60 |       958 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1942 |      2011 |      2045 |      2079 |      2105 |      2202 |      2264 |       487 |
|                  jbird                   |       639 |       676 |       690 |       701 |       713 |       742 |       895 |      1445 |
|                    Δ                     |     -1303 |     -1335 |     -1355 |     -1378 |     -1392 |     -1460 |     -1369 |       958 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        66 |        60 |       958 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       515 |       497 |       489 |       481 |       475 |       454 |       442 |       487 |
|                  jbird                   |      1570 |      1484 |      1453 |      1430 |      1404 |      1349 |      1120 |      1445 |
|                    Δ                     |      1055 |       987 |       964 |       949 |       929 |       895 |       678 |       958 |
|              Improvement %               |       205 |       199 |       197 |       197 |       196 |       197 |       153 |       958 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       487 |
|                  jbird                   |        32 |        32 |        33 |        33 |        33 |        33 |        33 |      1445 |
|                    Δ                     |         0 |        -1 |         0 |         0 |         0 |         0 |         0 |       958 |
|              Improvement %               |         0 |         3 |         0 |         0 |         0 |         0 |         0 |       958 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       487 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1445 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       958 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       958 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       487 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1445 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       958 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       958 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       487 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1445 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       958 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       958 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       487 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1445 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |       958 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       958 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        42 |        42 |        42 |        42 |        42 |        43 |        43 |       487 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1445 |
|                    Δ                     |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |       -26 |       958 |
|              Improvement %               |        62 |        62 |        62 |        62 |        62 |        60 |        60 |       958 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       487 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1445 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       958 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       958 |

<p>
</details>

