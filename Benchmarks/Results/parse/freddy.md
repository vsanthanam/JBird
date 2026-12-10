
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
|                  freddy                  |      2915 |      3138 |      3160 |      3187 |      3219 |      3699 |      3736 |       315 |
|                  jbird                   |       889 |       920 |       936 |       954 |       984 |      1219 |      8205 |      1038 |
|                    Δ                     |     -2026 |     -2218 |     -2224 |     -2233 |     -2235 |     -2480 |      4469 |       723 |
|              Improvement %               |        70 |        71 |        70 |        70 |        69 |        67 |      -120 |       723 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2913 |      3140 |      3160 |      3187 |      3219 |      3693 |      3744 |       315 |
|                  jbird                   |       891 |       922 |       938 |       956 |       982 |      1196 |      1484 |      1038 |
|                    Δ                     |     -2022 |     -2218 |     -2222 |     -2231 |     -2237 |     -2497 |     -2260 |       723 |
|              Improvement %               |        69 |        71 |        70 |        70 |        69 |        68 |        60 |       723 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       343 |       319 |       317 |       314 |       311 |       270 |       268 |       315 |
|                  jbird                   |      1125 |      1088 |      1068 |      1048 |      1017 |       821 |       122 |      1038 |
|                    Δ                     |       782 |       769 |       751 |       734 |       706 |       551 |      -146 |       723 |
|              Improvement %               |       228 |       241 |       237 |       234 |       227 |       204 |       -54 |       723 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       315 |
|                  jbird                   |        33 |        33 |        34 |        34 |        34 |        34 |        34 |      1038 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |       723 |
|              Improvement %               |         0 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |       723 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       315 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       723 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       723 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       315 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       723 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       723 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       315 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       723 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       723 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       315 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1038 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       723 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       723 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        66 |        66 |       315 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1038 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       723 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        61 |        61 |       723 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       315 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1038 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       723 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       723 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2930 |      3170 |      3209 |      3254 |      3357 |      4104 |      4203 |       307 |
|                  jbird                   |       963 |       987 |       997 |      1017 |      1039 |      1106 |      1232 |       985 |
|                    Δ                     |     -1967 |     -2183 |     -2212 |     -2237 |     -2318 |     -2998 |     -2971 |       678 |
|              Improvement %               |        67 |        69 |        69 |        69 |        69 |        73 |        71 |       678 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2932 |      3172 |      3209 |      3256 |      3355 |      4112 |      4210 |       307 |
|                  jbird                   |       965 |       989 |       998 |      1017 |      1040 |      1109 |      1234 |       985 |
|                    Δ                     |     -1967 |     -2183 |     -2211 |     -2239 |     -2315 |     -3003 |     -2976 |       678 |
|              Improvement %               |        67 |        69 |        69 |        69 |        69 |        73 |        71 |       678 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       341 |       315 |       312 |       307 |       298 |       244 |       238 |       307 |
|                  jbird                   |      1038 |      1013 |      1003 |       984 |       963 |       905 |       811 |       985 |
|                    Δ                     |       697 |       698 |       691 |       677 |       665 |       661 |       573 |       678 |
|              Improvement %               |       204 |       222 |       221 |       221 |       223 |       271 |       241 |       678 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       307 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       307 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       307 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       307 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       307 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       985 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       678 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       678 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        67 |        67 |        67 |       307 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       985 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       -39 |       678 |
|              Improvement %               |        59 |        59 |        59 |        59 |        60 |        60 |        58 |       678 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       307 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       678 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       680 |       787 |       794 |       808 |       826 |       900 |      6262 |      1237 |
|                  jbird                   |       225 |       233 |       235 |       238 |       245 |       265 |      6183 |      4132 |
|                    Δ                     |      -455 |      -554 |      -559 |      -570 |      -581 |      -635 |       -79 |      2895 |
|              Improvement %               |        67 |        70 |        70 |        71 |        70 |        71 |         1 |      2895 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       682 |       789 |       796 |       809 |       826 |       907 |      1021 |      1237 |
|                  jbird                   |       226 |       235 |       237 |       240 |       247 |       264 |       343 |      4132 |
|                    Δ                     |      -456 |      -554 |      -559 |      -569 |      -579 |      -643 |      -678 |      2895 |
|              Improvement %               |        67 |        70 |        70 |        70 |        70 |        71 |        66 |      2895 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1471 |      1271 |      1260 |      1238 |      1212 |      1111 |       160 |      1237 |
|                  jbird                   |      4453 |      4295 |      4259 |      4199 |      4081 |      3777 |       162 |      4132 |
|                    Δ                     |      2982 |      3024 |      2999 |      2961 |      2869 |      2666 |         2 |      2895 |
|              Improvement %               |       203 |       238 |       238 |       239 |       237 |       240 |         1 |      2895 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1237 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4132 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2895 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      2895 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4132 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2895 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2895 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4132 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2895 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2895 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1237 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4132 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2895 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2895 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1237 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4132 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2895 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2895 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16326 |     16335 |     16335 |     16351 |     16384 |     16482 |     16560 |      1237 |
|                  jbird                   |      6444 |      6447 |      6447 |      6451 |      6455 |      6504 |      6628 |      4132 |
|                    Δ                     |     -9882 |     -9888 |     -9888 |     -9900 |     -9929 |     -9978 |     -9932 |      2895 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |      2895 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1237 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4132 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2895 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2895 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       650 |       792 |       798 |       812 |       830 |       892 |      1030 |      1237 |
|                  jbird                   |       244 |       250 |       253 |       261 |       268 |       288 |       438 |      3847 |
|                    Δ                     |      -406 |      -542 |      -545 |      -551 |      -562 |      -604 |      -592 |      2610 |
|              Improvement %               |        62 |        68 |        68 |        68 |        68 |        68 |        57 |      2610 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       651 |       794 |       800 |       814 |       829 |       893 |      1031 |      1237 |
|                  jbird                   |       246 |       252 |       255 |       263 |       270 |       287 |       445 |      3847 |
|                    Δ                     |      -405 |      -542 |      -545 |      -551 |      -559 |      -606 |      -586 |      2610 |
|              Improvement %               |        62 |        68 |        68 |        68 |        67 |        68 |        57 |      2610 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1540 |      1263 |      1253 |      1232 |      1204 |      1121 |       971 |      1237 |
|                  jbird                   |      4091 |      3995 |      3957 |      3835 |      3739 |      3471 |      2284 |      3847 |
|                    Δ                     |      2551 |      2732 |      2704 |      2603 |      2535 |      2350 |      1313 |      2610 |
|              Improvement %               |       166 |       216 |       216 |       211 |       211 |       210 |       135 |      2610 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      1237 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3847 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2610 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2610 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3847 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2610 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2610 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1237 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3847 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2610 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2610 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1237 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3847 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2610 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2610 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1237 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3847 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2610 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2610 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16596 |     16597 |     16597 |     16613 |     16654 |     16810 |     16847 |      1237 |
|                  jbird                   |      6757 |      6758 |      6758 |      6762 |      6775 |      6816 |      6932 |      3847 |
|                    Δ                     |     -9839 |     -9839 |     -9839 |     -9851 |     -9879 |     -9994 |     -9915 |      2610 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2610 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1237 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3847 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2610 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2610 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1487 |      1562 |      1576 |      1596 |      1626 |      1855 |      1988 |       628 |
|                  jbird                   |       450 |       464 |       469 |       479 |       493 |       524 |       566 |      2095 |
|                    Δ                     |     -1037 |     -1098 |     -1107 |     -1117 |     -1133 |     -1331 |     -1422 |      1467 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        72 |        72 |      1467 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1489 |      1564 |      1577 |      1595 |      1627 |      1858 |      1991 |       628 |
|                  jbird                   |       452 |       465 |       471 |       481 |       494 |       524 |       569 |      2095 |
|                    Δ                     |     -1037 |     -1099 |     -1106 |     -1114 |     -1133 |     -1334 |     -1422 |      1467 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        72 |        71 |      1467 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       672 |       640 |       635 |       627 |       615 |       539 |       503 |       628 |
|                  jbird                   |      2221 |      2159 |      2133 |      2087 |      2029 |      1907 |      1766 |      2095 |
|                    Δ                     |      1549 |      1519 |      1498 |      1460 |      1414 |      1368 |      1263 |      1467 |
|              Improvement %               |       231 |       237 |       236 |       233 |       230 |       254 |       251 |      1467 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       628 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      2095 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1467 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1467 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2095 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1467 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       628 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2095 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1467 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       628 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2095 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1467 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1467 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       628 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2095 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1467 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      1467 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       628 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2095 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1467 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1467 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1467 |      1582 |      1596 |      1615 |      1648 |      1835 |      2008 |       621 |
|                  jbird                   |       494 |       505 |       513 |       546 |       550 |       565 |       631 |      1899 |
|                    Δ                     |      -973 |     -1077 |     -1083 |     -1069 |     -1098 |     -1270 |     -1377 |      1278 |
|              Improvement %               |        66 |        68 |        68 |        66 |        67 |        69 |        69 |      1278 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1468 |      1584 |      1597 |      1615 |      1646 |      1837 |      2015 |       621 |
|                  jbird                   |       496 |       506 |       515 |       548 |       553 |       563 |       634 |      1899 |
|                    Δ                     |      -972 |     -1078 |     -1082 |     -1067 |     -1093 |     -1274 |     -1381 |      1278 |
|              Improvement %               |        66 |        68 |        68 |        66 |        66 |        69 |        69 |      1278 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       682 |       632 |       627 |       619 |       607 |       545 |       498 |       621 |
|                  jbird                   |      2023 |      1983 |      1951 |      1834 |      1817 |      1771 |      1584 |      1899 |
|                    Δ                     |      1341 |      1351 |      1324 |      1215 |      1210 |      1226 |      1086 |      1278 |
|              Improvement %               |       197 |       214 |       211 |       196 |       199 |       225 |       218 |      1278 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       621 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1899 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       621 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1899 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       621 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1899 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       621 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1899 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       621 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1899 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1278 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1278 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       621 |
|                  jbird                   |        13 |        13 |        13 |        13 |        14 |        14 |        14 |      1899 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -19 |       -20 |       -20 |      1278 |
|              Improvement %               |        61 |        61 |        61 |        61 |        58 |        59 |        59 |      1278 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       621 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1899 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15676 |     15770 |     15852 |     16015 |     18203 |     18576 |     18576 |        62 |
|                  jbird                   |      4517 |      4628 |      4817 |      4989 |      5050 |      5214 |      5359 |       208 |
|                    Δ                     |    -11159 |    -11142 |    -11035 |    -11026 |    -13153 |    -13362 |    -13217 |       146 |
|              Improvement %               |        71 |        71 |        70 |        69 |        72 |        72 |        71 |       146 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15670 |     15753 |     15852 |     16007 |     18186 |     18574 |     18574 |        62 |
|                  jbird                   |      4519 |      4633 |      4817 |      4985 |      5050 |      5222 |      5354 |       208 |
|                    Δ                     |    -11151 |    -11120 |    -11035 |    -11022 |    -13136 |    -13352 |    -13220 |       146 |
|              Improvement %               |        71 |        71 |        70 |        69 |        72 |        72 |        71 |       146 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        64 |        63 |        63 |        62 |        55 |        54 |        54 |        62 |
|                  jbird                   |       221 |       216 |       208 |       200 |       198 |       192 |       187 |       208 |
|                    Δ                     |       157 |       153 |       145 |       138 |       143 |       138 |       133 |       146 |
|              Improvement %               |       245 |       243 |       230 |       223 |       260 |       256 |       246 |       146 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        62 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       208 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       208 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       208 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       208 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        62 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       208 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       146 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       146 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       327 |       327 |       327 |       327 |       327 |       329 |       329 |        62 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       208 |
|                    Δ                     |      -199 |      -199 |      -199 |      -199 |      -199 |      -200 |      -199 |       146 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |       146 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       208 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       146 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15810 |     15950 |     16015 |     16114 |     18268 |     19144 |     19144 |        62 |
|                  jbird                   |      4889 |      5042 |      5104 |      5149 |      5206 |      5439 |      5571 |       196 |
|                    Δ                     |    -10921 |    -10908 |    -10911 |    -10965 |    -13062 |    -13705 |    -13573 |       134 |
|              Improvement %               |        69 |        68 |        68 |        68 |        72 |        72 |        71 |       134 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15807 |     15933 |     16015 |     16105 |     18252 |     19145 |     19145 |        62 |
|                  jbird                   |      4891 |      5046 |      5104 |      5153 |      5202 |      5444 |      5575 |       196 |
|                    Δ                     |    -10916 |    -10887 |    -10911 |    -10952 |    -13050 |    -13701 |    -13570 |       134 |
|              Improvement %               |        69 |        68 |        68 |        68 |        71 |        72 |        71 |       134 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        63 |        62 |        62 |        55 |        52 |        52 |        62 |
|                  jbird                   |       205 |       198 |       196 |       194 |       192 |       184 |       179 |       196 |
|                    Δ                     |       142 |       135 |       134 |       132 |       137 |       132 |       127 |       134 |
|              Improvement %               |       225 |       214 |       216 |       213 |       249 |       254 |       244 |       134 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        62 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       196 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       196 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       196 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        62 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       196 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       134 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       134 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       332 |       332 |       332 |       332 |       333 |       334 |       334 |        62 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       196 |
|                    Δ                     |      -197 |      -197 |      -197 |      -197 |      -198 |      -198 |      -198 |       134 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |       134 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       196 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       134 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       161 |       197 |       199 |       204 |       214 |       234 |       661 |      4876 |
|                  jbird                   |        59 |        61 |        61 |        62 |        64 |        79 |       159 |     15289 |
|                    Δ                     |      -102 |      -136 |      -138 |      -142 |      -150 |      -155 |      -502 |     10413 |
|              Improvement %               |        63 |        69 |        69 |        70 |        70 |        66 |        76 |     10413 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       163 |       198 |       200 |       206 |       216 |       235 |       301 |      4876 |
|                  jbird                   |        60 |        62 |        63 |        63 |        65 |        81 |       161 |     15289 |
|                    Δ                     |      -103 |      -136 |      -137 |      -143 |      -151 |      -154 |      -140 |     10413 |
|              Improvement %               |        63 |        69 |        68 |        69 |        70 |        66 |        47 |     10413 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6213 |      5087 |      5039 |      4911 |      4679 |      4267 |      1513 |      4876 |
|                  jbird                   |     17009 |     16495 |     16375 |     16231 |     15743 |     12591 |      6283 |     15289 |
|                    Δ                     |     10796 |     11408 |     11336 |     11320 |     11064 |      8324 |      4770 |     10413 |
|              Improvement %               |       174 |       224 |       225 |       231 |       236 |       195 |       315 |     10413 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4876 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10413 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10413 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4876 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10413 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10413 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4876 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15289 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10413 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10413 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4876 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15289 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10413 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10413 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4876 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15289 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     10413 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10413 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4072 |      4073 |      4073 |      4078 |      4090 |      4131 |      4245 |      4876 |
|                  jbird                   |      1633 |      1634 |      1635 |      1635 |      1635 |      1653 |      1685 |     15289 |
|                    Δ                     |     -2439 |     -2439 |     -2438 |     -2443 |     -2455 |     -2478 |     -2560 |     10413 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |     10413 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4876 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15289 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10413 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10413 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       168 |       198 |       200 |       205 |       216 |       235 |       350 |      4841 |
|                  jbird                   |        63 |        65 |        66 |        67 |        70 |        85 |       145 |     14174 |
|                    Δ                     |      -105 |      -133 |      -134 |      -138 |      -146 |      -150 |      -205 |      9333 |
|              Improvement %               |        62 |        67 |        67 |        67 |        68 |        64 |        59 |      9333 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       170 |       199 |       201 |       207 |       217 |       234 |       352 |      4841 |
|                  jbird                   |        65 |        67 |        68 |        68 |        72 |        86 |       147 |     14174 |
|                    Δ                     |      -105 |      -132 |      -133 |      -139 |      -145 |      -148 |      -205 |      9333 |
|              Improvement %               |        62 |        66 |        66 |        67 |        67 |        63 |        58 |      9333 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5948 |      5059 |      5011 |      4875 |      4643 |      4259 |      2856 |      4841 |
|                  jbird                   |     15758 |     15279 |     15159 |     14983 |     14199 |     11719 |      6891 |     14174 |
|                    Δ                     |      9810 |     10220 |     10148 |     10108 |      9556 |      7460 |      4035 |      9333 |
|              Improvement %               |       165 |       202 |       203 |       207 |       206 |       175 |       141 |      9333 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4841 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14174 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9333 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9333 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4841 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14174 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9333 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9333 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4841 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14174 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9333 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9333 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4841 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14174 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9333 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9333 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4841 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14174 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9333 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9333 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4139 |      4139 |      4139 |      4145 |      4155 |      4198 |      4226 |      4841 |
|                  jbird                   |      1711 |      1711 |      1712 |      1713 |      1714 |      1733 |      1764 |     14174 |
|                    Δ                     |     -2428 |     -2428 |     -2427 |     -2432 |     -2441 |     -2465 |     -2462 |      9333 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      9333 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4841 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14174 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9333 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9333 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        76 |        77 |        80 |        82 |        85 |       102 |       144 |     11883 |
|                  jbird                   |        62 |        66 |        67 |        69 |        73 |        82 |       126 |     13957 |
|                    Δ                     |       -14 |       -11 |       -13 |       -13 |       -12 |       -20 |       -18 |      2074 |
|              Improvement %               |        18 |        14 |        16 |        16 |        14 |        20 |        12 |      2074 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        78 |        79 |        82 |        84 |        87 |       101 |       146 |     11883 |
|                  jbird                   |        64 |        68 |        69 |        71 |        75 |        83 |       129 |     13957 |
|                    Δ                     |       -14 |       -11 |       -13 |       -13 |       -12 |       -18 |       -17 |      2074 |
|              Improvement %               |        18 |        14 |        16 |        15 |        14 |        18 |        12 |      2074 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        12 |        12 |        10 |         7 |     11883 |
|                  jbird                   |        16 |        15 |        15 |        14 |        14 |        12 |         8 |     13957 |
|                    Δ                     |         3 |         2 |         2 |         2 |         2 |         2 |         1 |      2074 |
|              Improvement %               |        23 |        15 |        15 |        17 |        17 |        20 |        14 |      2074 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11883 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11883 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11883 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11883 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13957 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2074 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2074 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     11883 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13957 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |      2074 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      2074 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2646 |      2646 |      2646 |      2646 |      2646 |      2662 |      2849 |     11883 |
|                  jbird                   |      1955 |      1955 |      1955 |      1955 |      1956 |      1971 |      2204 |     13957 |
|                    Δ                     |      -691 |      -691 |      -691 |      -691 |      -690 |      -691 |      -645 |      2074 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        23 |      2074 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11883 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13957 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      2074 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      2074 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6523 |      6648 |      6697 |      6762 |      6853 |      6980 |      7128 |       149 |
|                  jbird                   |      3314 |      3383 |      3420 |      3461 |      3516 |      3707 |      4019 |       291 |
|                    Δ                     |     -3209 |     -3265 |     -3277 |     -3301 |     -3337 |     -3273 |     -3109 |       142 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        47 |        44 |       142 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6525 |      6648 |      6697 |      6762 |      6853 |      6984 |      7126 |       149 |
|                  jbird                   |      3319 |      3385 |      3422 |      3463 |      3514 |      3713 |      4012 |       291 |
|                    Δ                     |     -3206 |     -3263 |     -3275 |     -3299 |     -3339 |     -3271 |     -3114 |       142 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        47 |        44 |       142 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       153 |       150 |       149 |       148 |       146 |       143 |       140 |       149 |
|                  jbird                   |       302 |       296 |       293 |       289 |       284 |       270 |       249 |       291 |
|                    Δ                     |       149 |       146 |       144 |       141 |       138 |       127 |       109 |       142 |
|              Improvement %               |        97 |        97 |        97 |        95 |        95 |        89 |        78 |       142 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        37 |        38 |        38 |        38 |        38 |        38 |        38 |       149 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       291 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       149 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       142 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       142 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       149 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       291 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       142 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       142 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       210 |       210 |       210 |       210 |       210 |       210 |       210 |       149 |
|                  jbird                   |       116 |       116 |       116 |       117 |       117 |       117 |       117 |       291 |
|                    Δ                     |       -94 |       -94 |       -94 |       -93 |       -93 |       -93 |       -93 |       142 |
|              Improvement %               |        45 |        45 |        45 |        44 |        44 |        44 |        44 |       142 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       149 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       291 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       142 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       142 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        48 |        49 |        49 |        52 |        63 |       123 |     18864 |
|                  jbird                   |        20 |        21 |        21 |        21 |        21 |        29 |        59 |     40629 |
|                    Δ                     |       -27 |       -27 |       -28 |       -28 |       -31 |       -34 |       -64 |     21765 |
|              Improvement %               |        57 |        56 |        57 |        57 |        60 |        54 |        52 |     21765 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        50 |        51 |        54 |        65 |       125 |     18864 |
|                  jbird                   |        22 |        22 |        23 |        23 |        23 |        31 |        53 |     40629 |
|                    Δ                     |       -27 |       -28 |       -27 |       -28 |       -31 |       -34 |       -72 |     21765 |
|              Improvement %               |        55 |        56 |        54 |        55 |        57 |        52 |        58 |     21765 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        21 |        21 |        20 |        19 |        16 |         8 |     18864 |
|                  jbird                   |        50 |        49 |        48 |        48 |        47 |        35 |        17 |     40629 |
|                    Δ                     |        29 |        28 |        27 |        28 |        28 |        19 |         9 |     21765 |
|              Improvement %               |       138 |       133 |       129 |       140 |       147 |       119 |       112 |     21765 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     18864 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40629 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21765 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21765 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18864 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40629 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21765 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21765 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18864 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40629 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21765 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21765 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18864 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40629 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21765 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21765 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18864 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40629 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     21765 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     21765 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1576 |      1577 |      1577 |      1577 |      1577 |      1594 |      1637 |     18864 |
|                  jbird                   |       556 |       556 |       556 |       557 |       557 |       567 |       613 |     40629 |
|                    Δ                     |     -1020 |     -1021 |     -1021 |     -1020 |     -1020 |     -1027 |     -1024 |     21765 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        63 |     21765 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18864 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40629 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21765 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21765 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        78 |        80 |        82 |        86 |        89 |       102 |       130 |     11502 |
|                  jbird                   |        53 |        55 |        55 |        56 |        57 |        69 |       132 |     16881 |
|                    Δ                     |       -25 |       -25 |       -27 |       -30 |       -32 |       -33 |         2 |      5379 |
|              Improvement %               |        32 |        31 |        33 |        35 |        36 |        32 |        -2 |      5379 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        80 |        82 |        84 |        87 |        90 |       101 |       133 |     11502 |
|                  jbird                   |        55 |        56 |        57 |        58 |        59 |        71 |       136 |     16881 |
|                    Δ                     |       -25 |       -26 |       -27 |       -29 |       -31 |       -30 |         3 |      5379 |
|              Improvement %               |        31 |        32 |        32 |        33 |        34 |        30 |        -2 |      5379 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        12 |        12 |        11 |        10 |         8 |     11502 |
|                  jbird                   |        19 |        18 |        18 |        18 |        18 |        14 |         8 |     16881 |
|                    Δ                     |         6 |         5 |         6 |         6 |         7 |         4 |         0 |      5379 |
|              Improvement %               |        46 |        38 |        50 |        50 |        64 |        40 |         0 |      5379 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     11502 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5379 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5379 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11502 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5379 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5379 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11502 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16881 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5379 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5379 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11502 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16881 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5379 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5379 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11502 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16881 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      5379 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      5379 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2562 |      2564 |      2564 |      2564 |      2564 |      2607 |      2801 |     11502 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1910 |     16881 |
|                    Δ                     |     -1000 |     -1001 |     -1001 |     -1001 |     -1001 |     -1029 |      -891 |      5379 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        32 |      5379 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11502 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16881 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5379 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5379 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        57 |        58 |        59 |        60 |        62 |        78 |       186 |     15793 |
|                  jbird                   |        32 |        33 |        33 |        34 |        35 |        45 |       124 |     26960 |
|                    Δ                     |       -25 |       -25 |       -26 |       -26 |       -27 |       -33 |       -62 |     11167 |
|              Improvement %               |        44 |        43 |        44 |        43 |        44 |        42 |        33 |     11167 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        59 |        60 |        61 |        61 |        64 |        78 |       188 |     15793 |
|                  jbird                   |        34 |        34 |        35 |        36 |        37 |        47 |       125 |     26960 |
|                    Δ                     |       -25 |       -26 |       -26 |       -25 |       -27 |       -31 |       -63 |     11167 |
|              Improvement %               |        42 |        43 |        43 |        41 |        42 |        40 |        34 |     11167 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        17 |        17 |        17 |        16 |        13 |         5 |     15793 |
|                  jbird                   |        31 |        31 |        30 |        29 |        28 |        22 |         8 |     26960 |
|                    Δ                     |        13 |        14 |        13 |        12 |        12 |         9 |         3 |     11167 |
|              Improvement %               |        72 |        82 |        76 |        71 |        75 |        69 |        60 |     11167 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     15793 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     26960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11167 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11167 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15793 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11167 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11167 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15793 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11167 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11167 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15793 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26960 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     11167 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     11167 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15793 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26960 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |     11167 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     11167 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1553 |      1553 |      1553 |      1553 |      1569 |      1624 |     15793 |
|                  jbird                   |       947 |       948 |       948 |       948 |       948 |       953 |      1022 |     26960 |
|                    Δ                     |      -605 |      -605 |      -605 |      -605 |      -605 |      -616 |      -602 |     11167 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        37 |     11167 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15793 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26960 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     11167 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     11167 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91666 |    137855 |    141311 |    151935 |    154879 |    172543 |    206416 |      6981 |
|                  jbird                   |      7375 |      7667 |      7751 |      7919 |      8083 |     10215 |     43833 |     89138 |
|                    Δ                     |    -84291 |   -130188 |   -133560 |   -144016 |   -146796 |   -162328 |   -162583 |     82157 |
|              Improvement %               |        92 |        94 |        95 |        95 |        95 |        94 |        79 |     82157 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     93292 |    139519 |    142975 |    153599 |    156799 |    173567 |    205624 |      6981 |
|                  jbird                   |      8999 |      9335 |      9423 |      9591 |      9839 |     12631 |     45542 |     89138 |
|                    Δ                     |    -84293 |   -130184 |   -133552 |   -144008 |   -146960 |   -160936 |   -160082 |     82157 |
|              Improvement %               |        90 |        93 |        93 |        94 |        94 |        93 |        78 |     82157 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10909 |      7263 |      7083 |      6587 |      6459 |      5799 |      4845 |      6981 |
|                  jbird                   |    135593 |    130495 |    129087 |    126335 |    123775 |     97983 |     22814 |     89138 |
|                    Δ                     |    124684 |    123232 |    122004 |    119748 |    117316 |     92184 |     17969 |     82157 |
|              Improvement %               |      1143 |      1697 |      1722 |      1818 |      1816 |      1590 |       371 |     82157 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      6981 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     89138 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82157 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82157 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6981 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89138 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82157 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82157 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6981 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89138 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82157 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82157 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      6981 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89138 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     82157 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     82157 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      6981 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89138 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     82157 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     82157 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2041 |      2042 |      2042 |      2042 |      2046 |      2060 |      2090 |      6981 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       245 |     89138 |
|                    Δ                     |     -1836 |     -1837 |     -1837 |     -1837 |     -1841 |     -1850 |     -1845 |     82157 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        88 |     82157 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      6981 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89138 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     82157 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     82157 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1853 |      1955 |      1970 |      1993 |      2030 |      2218 |      2323 |       504 |
|                  jbird                   |       624 |       637 |       644 |       654 |       670 |       708 |       843 |      1533 |
|                    Δ                     |     -1229 |     -1318 |     -1326 |     -1339 |     -1360 |     -1510 |     -1480 |      1029 |
|              Improvement %               |        66 |        67 |        67 |        67 |        67 |        68 |        64 |      1029 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1855 |      1957 |      1970 |      1991 |      2028 |      2220 |      2325 |       504 |
|                  jbird                   |       626 |       639 |       645 |       656 |       670 |       709 |       846 |      1533 |
|                    Δ                     |     -1229 |     -1318 |     -1325 |     -1335 |     -1358 |     -1511 |     -1479 |      1029 |
|              Improvement %               |        66 |        67 |        67 |        67 |        67 |        68 |        64 |      1029 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       540 |       512 |       508 |       502 |       493 |       451 |       430 |       504 |
|                  jbird                   |      1602 |      1569 |      1555 |      1530 |      1493 |      1414 |      1187 |      1533 |
|                    Δ                     |      1062 |      1057 |      1047 |      1028 |      1000 |       963 |       757 |      1029 |
|              Improvement %               |       197 |       206 |       206 |       205 |       203 |       214 |       176 |      1029 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       504 |
|                  jbird                   |        32 |        32 |        32 |        33 |        33 |        33 |        33 |      1533 |
|                    Δ                     |         0 |        -1 |        -1 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |         0 |         3 |         3 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       504 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       504 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1533 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1029 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       504 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1029 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1029 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       504 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1533 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      1029 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      1029 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       504 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1533 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -26 |       -26 |      1029 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        60 |        60 |      1029 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       504 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1533 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |      1029 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |      1029 |

<p>
</details>

