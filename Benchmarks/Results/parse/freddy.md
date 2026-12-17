
## Comparing results between 'freddy' and 'jbird'

```
Host 'vsanthanam-HK4PYT74LG' with 16 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 25.6.0: Mon Oct 12 00:39:48 PDT 2026; root:xnu-12377.161.15.701.48~2/RELEASE_ARM64_T6041
```
## ParseBenchmarks

### Parse (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2934 |      3140 |      3170 |      3201 |      3236 |      3609 |      4155 |       314 |
|                  jbird                   |      1030 |      1140 |      1150 |      1162 |      1174 |      1306 |      1489 |       861 |
|                    Δ                     |     -1904 |     -2000 |     -2020 |     -2039 |     -2062 |     -2303 |     -2666 |       547 |
|              Improvement %               |        65 |        64 |        64 |        64 |        64 |        64 |        64 |       547 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2939 |      3144 |      3174 |      3207 |      3240 |      3613 |      4164 |       314 |
|                  jbird                   |      1034 |      1145 |      1155 |      1166 |      1179 |      1311 |      1503 |       861 |
|                    Δ                     |     -1905 |     -1999 |     -2019 |     -2041 |     -2061 |     -2302 |     -2661 |       547 |
|              Improvement %               |        65 |        64 |        64 |        64 |        64 |        64 |        64 |       547 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       341 |       319 |       316 |       313 |       309 |       277 |       241 |       314 |
|                  jbird                   |       971 |       878 |       870 |       861 |       852 |       766 |       672 |       861 |
|                    Δ                     |       630 |       559 |       554 |       548 |       543 |       489 |       431 |       547 |
|              Improvement %               |       185 |       175 |       175 |       175 |       176 |       177 |       179 |       547 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       314 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       861 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       314 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       314 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       861 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       314 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       861 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       314 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       861 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       547 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       547 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        65 |        66 |       314 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        27 |       861 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       547 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |       547 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       314 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       861 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       547 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2934 |      3178 |      3215 |      3242 |      3287 |      3387 |      3570 |       311 |
|                  jbird                   |      1110 |      1239 |      1248 |      1256 |      1270 |      1331 |      1377 |       796 |
|                    Δ                     |     -1824 |     -1939 |     -1967 |     -1986 |     -2017 |     -2056 |     -2193 |       485 |
|              Improvement %               |        62 |        61 |        61 |        61 |        61 |        61 |        61 |       485 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2939 |      3187 |      3222 |      3248 |      3291 |      3400 |      3579 |       311 |
|                  jbird                   |      1114 |      1244 |      1252 |      1262 |      1275 |      1335 |      1381 |       796 |
|                    Δ                     |     -1825 |     -1943 |     -1970 |     -1986 |     -2016 |     -2065 |     -2198 |       485 |
|              Improvement %               |        62 |        61 |        61 |        61 |        61 |        61 |        61 |       485 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       341 |       315 |       311 |       309 |       304 |       295 |       280 |       311 |
|                  jbird                   |       901 |       807 |       802 |       796 |       788 |       751 |       726 |       796 |
|                    Δ                     |       560 |       492 |       491 |       487 |       484 |       456 |       446 |       485 |
|              Improvement %               |       164 |       156 |       158 |       158 |       159 |       155 |       159 |       485 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       311 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       311 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       311 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       311 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       311 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       796 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       485 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       485 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        66 |        67 |        67 |       311 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       796 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       -39 |       485 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        60 |        58 |       485 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       311 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       796 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       485 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       718 |       783 |       790 |       797 |       806 |       846 |       903 |      1253 |
|                  jbird                   |       261 |       288 |       291 |       295 |       299 |       315 |       396 |      3345 |
|                    Δ                     |      -457 |      -495 |      -499 |      -502 |      -507 |      -531 |      -507 |      2092 |
|              Improvement %               |        64 |        63 |        63 |        63 |        63 |        63 |        56 |      2092 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       721 |       787 |       794 |       802 |       812 |       850 |       907 |      1253 |
|                  jbird                   |       264 |       292 |       295 |       299 |       304 |       319 |       386 |      3345 |
|                    Δ                     |      -457 |      -495 |      -499 |      -503 |      -508 |      -531 |      -521 |      2092 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        62 |        57 |      2092 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1394 |      1277 |      1266 |      1255 |      1240 |      1182 |      1108 |      1253 |
|                  jbird                   |      3834 |      3479 |      3437 |      3395 |      3345 |      3181 |      2523 |      3345 |
|                    Δ                     |      2440 |      2202 |      2171 |      2140 |      2105 |      1999 |      1415 |      2092 |
|              Improvement %               |       175 |       172 |       171 |       171 |       170 |       169 |       128 |      2092 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      1253 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1253 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1253 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1253 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3345 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2092 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1253 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3345 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2092 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2092 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16219 |     16228 |     16228 |     16237 |     16269 |     16425 |     16959 |      1253 |
|                  jbird                   |      6531 |      6537 |      6537 |      6537 |      6545 |      6590 |      6849 |      3345 |
|                    Δ                     |     -9688 |     -9691 |     -9691 |     -9700 |     -9724 |     -9835 |    -10110 |      2092 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |      2092 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1253 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3345 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2092 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2092 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       721 |       788 |       795 |       802 |       812 |       846 |       932 |      1245 |
|                  jbird                   |       279 |       309 |       313 |       317 |       321 |       337 |       381 |      3119 |
|                    Δ                     |      -442 |      -479 |      -482 |      -485 |      -491 |      -509 |      -551 |      1874 |
|              Improvement %               |        61 |        61 |        61 |        60 |        60 |        60 |        59 |      1874 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       725 |       793 |       799 |       806 |       817 |       850 |       935 |      1245 |
|                  jbird                   |       282 |       313 |       317 |       321 |       326 |       342 |       376 |      3119 |
|                    Δ                     |      -443 |      -480 |      -482 |      -485 |      -491 |      -508 |      -559 |      1874 |
|              Improvement %               |        61 |        61 |        60 |        60 |        60 |        60 |        60 |      1874 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1386 |      1268 |      1259 |      1247 |      1232 |      1182 |      1073 |      1245 |
|                  jbird                   |      3590 |      3237 |      3199 |      3161 |      3115 |      2969 |      2626 |      3119 |
|                    Δ                     |      2204 |      1969 |      1940 |      1914 |      1883 |      1787 |      1553 |      1874 |
|              Improvement %               |       159 |       155 |       154 |       153 |       153 |       151 |       145 |      1874 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      1245 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      3119 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3119 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3119 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1245 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3119 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1874 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1245 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3119 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      1874 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1874 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16493 |     16499 |     16499 |     16507 |     16540 |     16687 |     17300 |      1245 |
|                  jbird                   |      6846 |      6849 |      6853 |      6853 |      6861 |      6902 |      7163 |      3119 |
|                    Δ                     |     -9647 |     -9650 |     -9646 |     -9654 |     -9679 |     -9785 |    -10137 |      1874 |
|              Improvement %               |        58 |        58 |        58 |        58 |        59 |        59 |        59 |      1874 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1245 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3119 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1874 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1874 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1414 |      1554 |      1570 |      1581 |      1602 |      1662 |      1743 |       634 |
|                  jbird                   |       521 |       578 |       585 |       595 |       616 |       665 |       743 |      1674 |
|                    Δ                     |      -893 |      -976 |      -985 |      -986 |      -986 |      -997 |     -1000 |      1040 |
|              Improvement %               |        63 |        63 |        63 |        62 |        62 |        60 |        57 |      1040 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1417 |      1559 |      1574 |      1585 |      1608 |      1665 |      1746 |       634 |
|                  jbird                   |       524 |       582 |       589 |       599 |       621 |       668 |       747 |      1674 |
|                    Δ                     |      -893 |      -977 |      -985 |      -986 |      -987 |      -997 |      -999 |      1040 |
|              Improvement %               |        63 |        63 |        63 |        62 |        61 |        60 |        57 |      1040 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       707 |       644 |       637 |       633 |       624 |       602 |       574 |       634 |
|                  jbird                   |      1920 |      1731 |      1710 |      1682 |      1624 |      1504 |      1346 |      1674 |
|                    Δ                     |      1213 |      1087 |      1073 |      1049 |      1000 |       902 |       772 |      1040 |
|              Improvement %               |       172 |       169 |       168 |       166 |       160 |       150 |       134 |      1040 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       634 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       634 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       634 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1674 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       634 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1674 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1040 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       634 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1674 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1040 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1040 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        33 |        33 |        33 |       634 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      1674 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       -19 |      1040 |
|              Improvement %               |        59 |        59 |        59 |        59 |        61 |        61 |        58 |      1040 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       634 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1674 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1040 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1040 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1436 |      1572 |      1582 |      1595 |      1616 |      1678 |      1726 |       628 |
|                  jbird                   |       568 |       627 |       632 |       638 |       646 |       671 |       749 |      1562 |
|                    Δ                     |      -868 |      -945 |      -950 |      -957 |      -970 |     -1007 |      -977 |       934 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        57 |       934 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1440 |      1576 |      1587 |      1601 |      1620 |      1681 |      1729 |       628 |
|                  jbird                   |       571 |       631 |       635 |       642 |       651 |       677 |       744 |      1562 |
|                    Δ                     |      -869 |      -945 |      -952 |      -959 |      -969 |     -1004 |      -985 |       934 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        57 |       934 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       696 |       636 |       632 |       627 |       619 |       596 |       579 |       628 |
|                  jbird                   |      1762 |      1596 |      1584 |      1569 |      1549 |      1490 |      1335 |      1562 |
|                    Δ                     |      1066 |       960 |       952 |       942 |       930 |       894 |       756 |       934 |
|              Improvement %               |       153 |       151 |       151 |       150 |       150 |       150 |       131 |       934 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       628 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1562 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       934 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       934 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1562 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       934 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       934 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       628 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1562 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       934 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       934 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       628 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1562 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       934 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       934 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       628 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1562 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       934 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       934 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        34 |       628 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      1562 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       934 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        59 |       934 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       628 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1562 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       934 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       934 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15191 |     15655 |     15778 |     16065 |     16876 |     18605 |     18605 |        63 |
|                  jbird                   |      5364 |      5743 |      5788 |      5833 |      5874 |      6009 |      6027 |       173 |
|                    Δ                     |     -9827 |     -9912 |     -9990 |    -10232 |    -11002 |    -12596 |    -12578 |       110 |
|              Improvement %               |        65 |        63 |        63 |        64 |        65 |        68 |        68 |       110 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15212 |     15671 |     15794 |     16073 |     16892 |     18610 |     18610 |        63 |
|                  jbird                   |      5368 |      5751 |      5796 |      5837 |      5878 |      6021 |      6031 |       173 |
|                    Δ                     |     -9844 |     -9920 |     -9998 |    -10236 |    -11014 |    -12589 |    -12579 |       110 |
|              Improvement %               |        65 |        63 |        63 |        64 |        65 |        68 |        68 |       110 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        64 |        63 |        62 |        59 |        54 |        54 |        63 |
|                  jbird                   |       186 |       174 |       173 |       172 |       170 |       166 |       166 |       173 |
|                    Δ                     |       120 |       110 |       110 |       110 |       111 |       112 |       112 |       110 |
|              Improvement %               |       182 |       172 |       175 |       177 |       188 |       207 |       207 |       110 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        44 |        45 |        45 |        45 |        45 |        45 |        45 |        63 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       173 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       173 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       173 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        63 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       173 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       110 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       110 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       324 |       324 |       324 |       324 |       325 |       326 |       326 |        63 |
|                  jbird                   |       130 |       130 |       130 |       130 |       130 |       131 |       132 |       173 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -195 |      -195 |      -194 |       110 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        60 |       110 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       173 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       110 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15289 |     15827 |     15917 |     16138 |     16335 |     17122 |     17122 |        63 |
|                  jbird                   |      5888 |      6181 |      6218 |      6263 |      6312 |      6443 |      6489 |       161 |
|                    Δ                     |     -9401 |     -9646 |     -9699 |     -9875 |    -10023 |    -10679 |    -10633 |        98 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        62 |        62 |        98 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15300 |     15835 |     15933 |     16155 |     16359 |     17135 |     17135 |        63 |
|                  jbird                   |      5893 |      6185 |      6226 |      6271 |      6316 |      6451 |      6504 |       161 |
|                    Δ                     |     -9407 |     -9650 |     -9707 |     -9884 |    -10043 |    -10684 |    -10631 |        98 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        62 |        62 |        98 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        63 |        63 |        62 |        61 |        58 |        58 |        63 |
|                  jbird                   |       170 |       162 |       161 |       160 |       158 |       155 |       154 |       161 |
|                    Δ                     |       105 |        99 |        98 |        98 |        97 |        97 |        96 |        98 |
|              Improvement %               |       162 |       157 |       156 |       158 |       159 |       167 |       166 |        98 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        45 |        45 |        45 |        45 |        45 |        45 |        45 |        63 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       161 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         2 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        63 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       161 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |        98 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        98 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       330 |       330 |       330 |       330 |       330 |       331 |       331 |        63 |
|                  jbird                   |       136 |       136 |       136 |       136 |       136 |       137 |       137 |       161 |
|                    Δ                     |      -194 |      -194 |      -194 |      -194 |      -194 |      -194 |      -194 |        98 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |        98 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        98 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       177 |       191 |       198 |       201 |       204 |       221 |       244 |      4905 |
|                  jbird                   |        66 |        74 |        75 |        76 |        78 |        88 |       131 |     12126 |
|                    Δ                     |      -111 |      -117 |      -123 |      -125 |      -126 |      -133 |      -113 |      7221 |
|              Improvement %               |        63 |        61 |        62 |        62 |        62 |        60 |        46 |      7221 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       180 |       195 |       201 |       205 |       208 |       225 |       248 |      4905 |
|                  jbird                   |        70 |        78 |        79 |        80 |        82 |        93 |       136 |     12126 |
|                    Δ                     |      -110 |      -117 |      -122 |      -125 |      -126 |      -132 |      -112 |      7221 |
|              Improvement %               |        61 |        60 |        61 |        61 |        61 |        59 |        45 |      7221 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5663 |      5231 |      5055 |      4971 |      4899 |      4527 |      4105 |      4905 |
|                  jbird                   |     15038 |     13471 |     13311 |     13143 |     12807 |     11327 |      7641 |     12126 |
|                    Δ                     |      9375 |      8240 |      8256 |      8172 |      7908 |      6800 |      3536 |      7221 |
|              Improvement %               |       166 |       158 |       163 |       164 |       161 |       150 |        86 |      7221 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4905 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     12126 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      7221 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      7221 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4905 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12126 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7221 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7221 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4905 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12126 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7221 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7221 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4905 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     12126 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      7221 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      7221 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4905 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     12126 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      7221 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      7221 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4050 |      4051 |      4051 |      4051 |      4063 |      4102 |      4273 |      4905 |
|                  jbird                   |      1653 |      1660 |      1661 |      1661 |      1661 |      1691 |      1779 |     12126 |
|                    Δ                     |     -2397 |     -2391 |     -2390 |     -2390 |     -2402 |     -2411 |     -2494 |      7221 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      7221 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4905 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     12126 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      7221 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      7221 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       180 |       193 |       200 |       204 |       209 |       231 |       256 |      4834 |
|                  jbird                   |        72 |        81 |        82 |        82 |        84 |        94 |       115 |     11267 |
|                    Δ                     |      -108 |      -112 |      -118 |      -122 |      -125 |      -137 |      -141 |      6433 |
|              Improvement %               |        60 |        58 |        59 |        60 |        60 |        59 |        55 |      6433 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       184 |       197 |       204 |       208 |       213 |       235 |       266 |      4834 |
|                  jbird                   |        76 |        85 |        86 |        86 |        88 |        98 |       120 |     11267 |
|                    Δ                     |      -108 |      -112 |      -118 |      -122 |      -125 |      -137 |      -146 |      6433 |
|              Improvement %               |        59 |        57 |        58 |        59 |        59 |        58 |        55 |      6433 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5549 |      5179 |      4995 |      4907 |      4795 |      4339 |      3906 |      4834 |
|                  jbird                   |     13817 |     12343 |     12239 |     12159 |     11887 |     10639 |      8708 |     11267 |
|                    Δ                     |      8268 |      7164 |      7244 |      7252 |      7092 |      6300 |      4802 |      6433 |
|              Improvement %               |       149 |       138 |       145 |       148 |       148 |       145 |       123 |      6433 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      4834 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     11267 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |      6433 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |      6433 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4834 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11267 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6433 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4834 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11267 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6433 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6433 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4834 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     11267 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      6433 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      6433 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4834 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     11267 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      6433 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      6433 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4115 |      4116 |      4116 |      4119 |      4131 |      4170 |      4360 |      4834 |
|                  jbird                   |      1737 |      1738 |      1739 |      1739 |      1741 |      1768 |      1843 |     11267 |
|                    Δ                     |     -2378 |     -2378 |     -2377 |     -2380 |     -2390 |     -2402 |     -2517 |      6433 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |      6433 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4834 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     11267 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      6433 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      6433 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        81 |        90 |        91 |        95 |        99 |       112 |       212 |     10026 |
|                  jbird                   |        77 |        86 |        89 |        96 |       100 |       109 |       135 |     10269 |
|                    Δ                     |        -4 |        -4 |        -2 |         1 |         1 |        -3 |       -77 |       243 |
|              Improvement %               |         5 |         4 |         2 |        -1 |        -1 |         3 |        36 |       243 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        84 |        94 |        94 |        99 |       103 |       116 |       201 |     10026 |
|                  jbird                   |        80 |        90 |        93 |       100 |       103 |       114 |       141 |     10269 |
|                    Δ                     |        -4 |        -4 |        -1 |         1 |         0 |        -2 |       -60 |       243 |
|              Improvement %               |         5 |         4 |         1 |        -1 |         0 |         2 |        30 |       243 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        11 |        11 |        11 |        10 |         9 |         5 |     10026 |
|                  jbird                   |        13 |        12 |        11 |        10 |        10 |         9 |         7 |     10269 |
|                    Δ                     |         1 |         1 |         0 |        -1 |         0 |         0 |         2 |       243 |
|              Improvement %               |         8 |         9 |         0 |        -9 |         0 |         0 |        40 |       243 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        32 |        32 |        32 |        32 |        32 |     10026 |
|                  jbird                   |        30 |        32 |        32 |        32 |        32 |        32 |        32 |     10269 |
|                    Δ                     |         0 |         1 |         0 |         0 |         0 |         0 |         0 |       243 |
|              Improvement %               |         0 |        -3 |         0 |         0 |         0 |         0 |         0 |       243 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10026 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10269 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       243 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       243 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10026 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10269 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       243 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       243 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     10026 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10269 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       243 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |       243 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     10026 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     10269 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |       243 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |       243 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2637 |      2638 |      2638 |      2638 |      2638 |      2660 |      2825 |     10026 |
|                  jbird                   |      1945 |      1946 |      1946 |      1946 |      1946 |      1955 |      2207 |     10269 |
|                    Δ                     |      -692 |      -692 |      -692 |      -692 |      -692 |      -705 |      -618 |       243 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        27 |        22 |       243 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     10026 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10269 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       243 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |       243 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8268 |      8544 |      8610 |      8651 |      8724 |      8921 |      8923 |       117 |
|                  jbird                   |      4118 |      4329 |      4370 |      4411 |      4465 |      4534 |      4543 |       229 |
|                    Δ                     |     -4150 |     -4215 |     -4240 |     -4240 |     -4259 |     -4387 |     -4380 |       112 |
|              Improvement %               |        50 |        49 |        49 |        49 |        49 |        49 |        49 |       112 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8271 |      8552 |      8618 |      8659 |      8733 |      8929 |      8937 |       117 |
|                  jbird                   |      4112 |      4338 |      4379 |      4420 |      4469 |      4538 |      4554 |       229 |
|                    Δ                     |     -4159 |     -4214 |     -4239 |     -4239 |     -4264 |     -4391 |     -4383 |       112 |
|              Improvement %               |        50 |        49 |        49 |        49 |        49 |        49 |        49 |       112 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       121 |       117 |       116 |       116 |       115 |       112 |       112 |       117 |
|                  jbird                   |       243 |       231 |       229 |       227 |       224 |       221 |       220 |       229 |
|                    Δ                     |       122 |       114 |       113 |       111 |       109 |       109 |       108 |       112 |
|              Improvement %               |       101 |        97 |        97 |        96 |        95 |        97 |        96 |       112 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        37 |        38 |        38 |        38 |        38 |        38 |        38 |       117 |
|                  jbird                   |        37 |        38 |        38 |        38 |        38 |        38 |        38 |       229 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       112 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       112 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       117 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       112 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       112 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       117 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       229 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       112 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       112 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       117 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       229 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       112 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       112 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       117 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       229 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       112 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       112 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       217 |       217 |       217 |       217 |       217 |       218 |       219 |       117 |
|                  jbird                   |       119 |       119 |       119 |       119 |       119 |       119 |       120 |       229 |
|                    Δ                     |       -98 |       -98 |       -98 |       -98 |       -98 |       -99 |       -99 |       112 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |       112 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       117 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       229 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       112 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       112 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        52 |        61 |        61 |        62 |        63 |        71 |      6394 |     14495 |
|                  jbird                   |        23 |        26 |        26 |        27 |        27 |        33 |        97 |     29946 |
|                    Δ                     |       -29 |       -35 |       -35 |       -35 |       -36 |       -38 |     -6297 |     15451 |
|              Improvement %               |        56 |        57 |        57 |        56 |        57 |        54 |        98 |     15451 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        55 |        64 |        65 |        66 |        67 |        76 |       162 |     14495 |
|                  jbird                   |        26 |        30 |        30 |        30 |        31 |        38 |        93 |     29946 |
|                    Δ                     |       -29 |       -34 |       -35 |       -36 |       -36 |       -38 |       -69 |     15451 |
|              Improvement %               |        53 |        53 |        54 |        55 |        54 |        50 |        43 |     15451 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        19 |        17 |        16 |        16 |        16 |        14 |         0 |     14495 |
|                  jbird                   |        43 |        38 |        38 |        38 |        37 |        31 |        10 |     29946 |
|                    Δ                     |        24 |        21 |        22 |        22 |        21 |        17 |        10 |     15451 |
|              Improvement %               |       126 |       124 |       138 |       138 |       131 |       121 |         0 |     15451 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14495 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     29946 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15451 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15451 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14495 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29946 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15451 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15451 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14495 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29946 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15451 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15451 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     14495 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     29946 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     15451 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     15451 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     14495 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     29946 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     15451 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     15451 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1581 |      1593 |      1593 |      1593 |      1593 |      1624 |      1663 |     14495 |
|                  jbird                   |       552 |       566 |       566 |       566 |       566 |       577 |       610 |     29946 |
|                    Δ                     |     -1029 |     -1027 |     -1027 |     -1027 |     -1027 |     -1047 |     -1053 |     15451 |
|              Improvement %               |        65 |        64 |        64 |        64 |        64 |        64 |        63 |     15451 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     14495 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     29946 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     15451 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     15451 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        84 |        95 |        96 |        97 |        99 |       110 |      7594 |      9578 |
|                  jbird                   |        61 |        67 |        71 |        72 |        74 |        83 |       109 |     13033 |
|                    Δ                     |       -23 |       -28 |       -25 |       -25 |       -25 |       -27 |     -7485 |      3455 |
|              Improvement %               |        27 |        29 |        26 |        26 |        25 |        25 |        99 |      3455 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        88 |        98 |       100 |       101 |       103 |       115 |       148 |      9578 |
|                  jbird                   |        65 |        70 |        74 |        76 |        78 |        87 |       141 |     13033 |
|                    Δ                     |       -23 |       -28 |       -26 |       -25 |       -25 |       -28 |        -7 |      3455 |
|              Improvement %               |        26 |        29 |        26 |        25 |        24 |        24 |         5 |      3455 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        11 |        10 |        10 |        10 |         9 |         0 |      9578 |
|                  jbird                   |        16 |        15 |        14 |        14 |        14 |        12 |         9 |     13033 |
|                    Δ                     |         4 |         4 |         4 |         4 |         4 |         3 |         9 |      3455 |
|              Improvement %               |        33 |        36 |        40 |        40 |        40 |        33 |         0 |      3455 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      9578 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13033 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3455 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3455 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9578 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13033 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3455 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3455 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9578 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13033 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3455 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3455 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |      9578 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     13033 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      3455 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      3455 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |      9578 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     13033 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      3455 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      3455 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2556 |      2570 |      2570 |      2570 |      2570 |      2601 |      2744 |      9578 |
|                  jbird                   |      1556 |      1556 |      1556 |      1556 |      1556 |      1564 |      1739 |     13033 |
|                    Δ                     |     -1000 |     -1014 |     -1014 |     -1014 |     -1014 |     -1037 |     -1005 |      3455 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        40 |        37 |      3455 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |      9578 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     13033 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      3455 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      3455 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        67 |        71 |        72 |        73 |        82 |     10669 |     12786 |
|                  jbird                   |        38 |        41 |        43 |        44 |        46 |        53 |       115 |     20101 |
|                    Δ                     |       -25 |       -26 |       -28 |       -28 |       -27 |       -29 |    -10554 |      7315 |
|              Improvement %               |        40 |        39 |        39 |        39 |        37 |        35 |        99 |      7315 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        67 |        71 |        75 |        76 |        77 |        88 |       152 |     12786 |
|                  jbird                   |        41 |        44 |        47 |        48 |        50 |        58 |       119 |     20101 |
|                    Δ                     |       -26 |       -27 |       -28 |       -28 |       -27 |       -30 |       -33 |      7315 |
|              Improvement %               |        39 |        38 |        37 |        37 |        35 |        34 |        22 |      7315 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        16 |        15 |        14 |        14 |        14 |        12 |         0 |     12786 |
|                  jbird                   |        26 |        25 |        23 |        23 |        22 |        19 |         9 |     20101 |
|                    Δ                     |        10 |        10 |         9 |         9 |         8 |         7 |         9 |      7315 |
|              Improvement %               |        62 |        67 |        64 |        64 |        57 |        58 |         0 |      7315 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12786 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     20101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7315 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7315 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12786 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7315 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7315 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12786 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7315 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7315 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12786 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     20101 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      7315 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7315 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     12786 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     20101 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |      7315 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      7315 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1548 |      1551 |      1551 |      1551 |      1551 |      1558 |      1656 |     12786 |
|                  jbird                   |       932 |       945 |       945 |       945 |       945 |       950 |      1015 |     20101 |
|                    Δ                     |      -616 |      -606 |      -606 |      -606 |      -606 |      -608 |      -641 |      7315 |
|              Improvement %               |        40 |        39 |        39 |        39 |        39 |        39 |        39 |      7315 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12786 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     20101 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      7315 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      7315 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     97125 |    107135 |    112575 |    115839 |    118719 |    130431 |  1.03e+07 |      8337 |
|                  jbird                   |      8708 |      9879 |      9959 |     10047 |     10215 |     12503 |     33875 |     59780 |
|                    Δ                     |    -88417 |    -97256 |   -102616 |   -105792 |   -108504 |   -117928 | -1.03e+07 |     51443 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        90 |       100 |     51443 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       101 |       111 |       116 |       120 |       122 |       135 |       228 |      8337 |
|                  jbird                   |        12 |        14 |        14 |        14 |        14 |        17 |        36 |     59780 |
|                    Δ                     |       -89 |       -97 |      -102 |      -106 |      -108 |      -118 |      -192 |     51443 |
|              Improvement %               |        88 |        87 |        88 |        88 |        89 |        87 |        84 |     51443 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10296 |      9343 |      8887 |      8639 |      8431 |      7671 |        97 |      8337 |
|                  jbird                   |    114837 |    101311 |    100479 |     99583 |     97983 |     80063 |     29520 |     59780 |
|                    Δ                     |    104541 |     91968 |     91592 |     90944 |     89552 |     72392 |     29423 |     51443 |
|              Improvement %               |      1015 |       984 |      1031 |      1053 |      1062 |       944 |     30333 |     51443 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      8337 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     59780 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     51443 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     51443 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8337 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59780 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     51443 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     51443 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8337 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     59780 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     51443 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     51443 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      8337 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     59780 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     51443 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     51443 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      8337 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     59780 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     51443 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     51443 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2044 |      2045 |      2045 |      2045 |      2049 |      2075 |      2185 |      8337 |
|                  jbird                   |       195 |       208 |       208 |       208 |       208 |       212 |       246 |     59780 |
|                    Δ                     |     -1849 |     -1837 |     -1837 |     -1837 |     -1841 |     -1863 |     -1939 |     51443 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     51443 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      8337 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     59780 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     51443 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     51443 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2017 |      2167 |      2179 |      2193 |      2218 |      2324 |      2490 |       457 |
|                  jbird                   |       720 |       788 |       795 |       802 |       812 |       841 |       889 |      1245 |
|                    Δ                     |     -1297 |     -1379 |     -1384 |     -1391 |     -1406 |     -1483 |     -1601 |       788 |
|              Improvement %               |        64 |        64 |        64 |        63 |        63 |        64 |        64 |       788 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2021 |      2171 |      2183 |      2198 |      2222 |      2329 |      2494 |       457 |
|                  jbird                   |       724 |       792 |       799 |       806 |       817 |       842 |       893 |      1245 |
|                    Δ                     |     -1297 |     -1379 |     -1384 |     -1392 |     -1405 |     -1487 |     -1601 |       788 |
|              Improvement %               |        64 |        64 |        63 |        63 |        63 |        64 |        64 |       788 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       496 |       462 |       459 |       456 |       451 |       430 |       402 |       457 |
|                  jbird                   |      1388 |      1269 |      1259 |      1248 |      1233 |      1190 |      1125 |      1245 |
|                    Δ                     |       892 |       807 |       800 |       792 |       782 |       760 |       723 |       788 |
|              Improvement %               |       180 |       175 |       174 |       174 |       173 |       177 |       180 |       788 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       457 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      1245 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       788 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       788 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       457 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       788 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       788 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       457 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1245 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       788 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       788 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       457 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1245 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       788 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       788 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       457 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1245 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |       788 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       788 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        42 |        42 |        42 |        43 |        43 |        43 |        44 |       457 |
|                  jbird                   |        16 |        16 |        17 |        17 |        17 |        17 |        17 |      1245 |
|                    Δ                     |       -26 |       -26 |       -25 |       -26 |       -26 |       -26 |       -27 |       788 |
|              Improvement %               |        62 |        62 |        60 |        60 |        60 |        60 |        61 |       788 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       457 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1245 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       788 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       788 |

<p>
</details>

