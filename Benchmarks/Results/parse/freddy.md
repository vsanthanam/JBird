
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
|                  freddy                  |      2856 |      3154 |      3197 |      3248 |      3301 |      3695 |      3807 |       312 |
|                  jbird                   |       893 |       916 |       931 |       952 |       971 |      1257 |      1452 |      1054 |
|                    Δ                     |     -1963 |     -2238 |     -2266 |     -2296 |     -2330 |     -2438 |     -2355 |       742 |
|              Improvement %               |        69 |        71 |        71 |        71 |        71 |        66 |        62 |       742 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2858 |      3154 |      3201 |      3246 |      3301 |      3701 |      3810 |       312 |
|                  jbird                   |       895 |       919 |       932 |       953 |       970 |      1261 |      1457 |      1054 |
|                    Δ                     |     -1963 |     -2235 |     -2269 |     -2293 |     -2331 |     -2440 |     -2353 |       742 |
|              Improvement %               |        69 |        71 |        71 |        71 |        71 |        66 |        62 |       742 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       350 |       317 |       313 |       308 |       303 |       271 |       263 |       312 |
|                  jbird                   |      1120 |      1091 |      1075 |      1051 |      1031 |       795 |       689 |      1054 |
|                    Δ                     |       770 |       774 |       762 |       743 |       728 |       524 |       426 |       742 |
|              Improvement %               |       220 |       244 |       243 |       241 |       240 |       193 |       162 |       742 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       312 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1054 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       312 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       312 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1054 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       312 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1054 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       312 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1054 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       742 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       742 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        65 |        65 |        65 |        65 |        65 |        66 |       312 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1054 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -39 |       -39 |       -40 |       742 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        61 |       742 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       312 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1054 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       742 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3014 |      3195 |      3244 |      3289 |      3322 |      3623 |      3748 |       308 |
|                  jbird                   |       972 |      1000 |      1015 |      1033 |      1049 |      1079 |      7255 |       973 |
|                    Δ                     |     -2042 |     -2195 |     -2229 |     -2256 |     -2273 |     -2544 |      3507 |       665 |
|              Improvement %               |        68 |        69 |        69 |        69 |        68 |        70 |       -94 |       665 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3020 |      3199 |      3244 |      3289 |      3322 |      3625 |      3752 |       308 |
|                  jbird                   |       973 |      1002 |      1017 |      1034 |      1049 |      1074 |      1259 |       973 |
|                    Δ                     |     -2047 |     -2197 |     -2227 |     -2255 |     -2273 |     -2551 |     -2493 |       665 |
|              Improvement %               |        68 |        69 |        69 |        69 |        68 |        70 |        66 |       665 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       332 |       313 |       308 |       304 |       301 |       276 |       267 |       308 |
|                  jbird                   |      1029 |      1000 |       985 |       968 |       954 |       927 |       138 |       973 |
|                    Δ                     |       697 |       687 |       677 |       664 |       653 |       651 |      -129 |       665 |
|              Improvement %               |       210 |       219 |       220 |       218 |       217 |       236 |       -48 |       665 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       308 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       973 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       308 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       973 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       308 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       973 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       308 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       973 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       308 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       973 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        32 |       665 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       665 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        67 |        67 |        67 |       308 |
|                  jbird                   |        27 |        27 |        27 |        27 |        27 |        27 |        28 |       973 |
|                    Δ                     |       -39 |       -39 |       -39 |       -39 |       -40 |       -40 |       -39 |       665 |
|              Improvement %               |        59 |        59 |        59 |        59 |        60 |        60 |        58 |       665 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       308 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       973 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       665 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       640 |       731 |       748 |       764 |       779 |       804 |      6073 |      1324 |
|                  jbird                   |       226 |       233 |       239 |       289 |       306 |       327 |      6184 |      3831 |
|                    Δ                     |      -414 |      -498 |      -509 |      -475 |      -473 |      -477 |       111 |      2507 |
|              Improvement %               |        65 |        68 |        68 |        62 |        61 |        59 |        -2 |      2507 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       642 |       733 |       751 |       766 |       779 |       801 |      1091 |      1324 |
|                  jbird                   |       228 |       235 |       241 |       291 |       308 |       328 |       369 |      3831 |
|                    Δ                     |      -414 |      -498 |      -510 |      -475 |      -471 |      -473 |      -722 |      2507 |
|              Improvement %               |        64 |        68 |        68 |        62 |        60 |        59 |        66 |      2507 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1562 |      1369 |      1337 |      1309 |      1284 |      1243 |       165 |      1324 |
|                  jbird                   |      4426 |      4287 |      4191 |      3465 |      3269 |      3055 |       162 |      3831 |
|                    Δ                     |      2864 |      2918 |      2854 |      2156 |      1985 |      1812 |        -3 |      2507 |
|              Improvement %               |       183 |       213 |       213 |       165 |       155 |       146 |        -2 |      2507 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1324 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3831 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2507 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2507 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1324 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3831 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2507 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2507 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1324 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3831 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2507 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2507 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1324 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3831 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2507 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2507 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1324 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3831 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2507 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2507 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16310 |     16318 |     16318 |     16335 |     16359 |     16466 |     16551 |      1324 |
|                  jbird                   |      6438 |      6439 |      6443 |      6443 |      6451 |      6496 |      6621 |      3831 |
|                    Δ                     |     -9872 |     -9879 |     -9875 |     -9892 |     -9908 |     -9970 |     -9930 |      2507 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |      2507 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1324 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3831 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2507 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2507 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       735 |       801 |       815 |       831 |       843 |       867 |      1018 |      1218 |
|                  jbird                   |       247 |       256 |       260 |       266 |       273 |       300 |       333 |      3753 |
|                    Δ                     |      -488 |      -545 |      -555 |      -565 |      -570 |      -567 |      -685 |      2535 |
|              Improvement %               |        66 |        68 |        68 |        68 |        68 |        65 |        67 |      2535 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       737 |       802 |       817 |       832 |       843 |       859 |      1022 |      1218 |
|                  jbird                   |       248 |       258 |       262 |       268 |       275 |       300 |       327 |      3753 |
|                    Δ                     |      -489 |      -544 |      -555 |      -564 |      -568 |      -559 |      -695 |      2535 |
|              Improvement %               |        66 |        68 |        68 |        68 |        67 |        65 |        68 |      2535 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1360 |      1249 |      1227 |      1204 |      1187 |      1154 |       982 |      1218 |
|                  jbird                   |      4055 |      3909 |      3841 |      3763 |      3669 |      3339 |      3002 |      3753 |
|                    Δ                     |      2695 |      2660 |      2614 |      2559 |      2482 |      2185 |      2020 |      2535 |
|              Improvement %               |       198 |       213 |       213 |       213 |       209 |       189 |       206 |      2535 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1218 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3753 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2535 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3753 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2535 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1218 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3753 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2535 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1218 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3753 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2535 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1218 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3753 |
|                    Δ                     |        15 |        15 |        15 |        15 |        15 |        15 |        15 |      2535 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      2535 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16587 |     16589 |     16589 |     16605 |     16646 |     16794 |     16840 |      1218 |
|                  jbird                   |      6747 |      6750 |      6754 |      6754 |      6767 |      6812 |      6934 |      3753 |
|                    Δ                     |     -9840 |     -9839 |     -9835 |     -9851 |     -9879 |     -9982 |     -9906 |      2535 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        59 |      2535 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1218 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3753 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2535 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1454 |      1567 |      1596 |      1622 |      1640 |      1675 |      1893 |       625 |
|                  jbird                   |       458 |       468 |       476 |       485 |       494 |       520 |       563 |      2074 |
|                    Δ                     |      -996 |     -1099 |     -1120 |     -1137 |     -1146 |     -1155 |     -1330 |      1449 |
|              Improvement %               |        69 |        70 |        70 |        70 |        70 |        69 |        70 |      1449 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1456 |      1569 |      1598 |      1622 |      1640 |      1671 |      1897 |       625 |
|                  jbird                   |       460 |       470 |       478 |       487 |       495 |       518 |       566 |      2074 |
|                    Δ                     |      -996 |     -1099 |     -1120 |     -1135 |     -1145 |     -1153 |     -1331 |      1449 |
|              Improvement %               |        68 |        70 |        70 |        70 |        70 |        69 |        70 |      1449 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       688 |       639 |       627 |       617 |       610 |       597 |       528 |       625 |
|                  jbird                   |      2184 |      2139 |      2099 |      2063 |      2025 |      1922 |      1778 |      2074 |
|                    Δ                     |      1496 |      1500 |      1472 |      1446 |      1415 |      1325 |      1250 |      1449 |
|              Improvement %               |       217 |       235 |       235 |       234 |       232 |       222 |       237 |      1449 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       625 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2074 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1449 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1449 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       625 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1449 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1449 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       625 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2074 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1449 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1449 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       625 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2074 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1449 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1449 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       625 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2074 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1449 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1449 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       625 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |      2074 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1449 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |      1449 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       625 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2074 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1449 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1449 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1460 |      1583 |      1610 |      1637 |      1657 |      1710 |      1936 |       618 |
|                  jbird                   |       490 |       505 |       514 |       523 |       534 |       558 |       607 |      1924 |
|                    Δ                     |      -970 |     -1078 |     -1096 |     -1114 |     -1123 |     -1152 |     -1329 |      1306 |
|              Improvement %               |        66 |        68 |        68 |        68 |        68 |        67 |        69 |      1306 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1465 |      1586 |      1613 |      1639 |      1655 |      1702 |      1939 |       618 |
|                  jbird                   |       492 |       507 |       516 |       525 |       535 |       557 |       610 |      1924 |
|                    Δ                     |      -973 |     -1079 |     -1097 |     -1114 |     -1120 |     -1145 |     -1329 |      1306 |
|              Improvement %               |        66 |        68 |        68 |        68 |        68 |        67 |        69 |      1306 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       685 |       632 |       621 |       611 |       604 |       585 |       517 |       618 |
|                  jbird                   |      2040 |      1981 |      1946 |      1912 |      1875 |      1794 |      1649 |      1924 |
|                    Δ                     |      1355 |      1349 |      1325 |      1301 |      1271 |      1209 |      1132 |      1306 |
|              Improvement %               |       198 |       213 |       213 |       213 |       210 |       207 |       219 |      1306 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       618 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      1924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1306 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1306 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       618 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1306 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1306 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       618 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1924 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1306 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1306 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       618 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1924 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1306 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1306 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       618 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1924 |
|                    Δ                     |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      1306 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      1306 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       618 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        14 |        14 |      1924 |
|                    Δ                     |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |      1306 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        59 |        59 |      1306 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       618 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1924 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      1306 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1306 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14985 |     15393 |     15630 |     15868 |     16253 |     17834 |     17834 |        64 |
|                  jbird                   |      4502 |      4637 |      4682 |      4747 |      4809 |      4952 |      5119 |       213 |
|                    Δ                     |    -10483 |    -10756 |    -10948 |    -11121 |    -11444 |    -12882 |    -12715 |       149 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        72 |        71 |       149 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14976 |     15385 |     15622 |     15860 |     16245 |     17835 |     17835 |        64 |
|                  jbird                   |      4504 |      4637 |      4682 |      4747 |      4809 |      4948 |      5122 |       213 |
|                    Δ                     |    -10472 |    -10748 |    -10940 |    -11113 |    -11436 |    -12887 |    -12713 |       149 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        72 |        71 |       149 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        67 |        65 |        64 |        63 |        62 |        56 |        56 |        64 |
|                  jbird                   |       222 |       216 |       214 |       211 |       208 |       202 |       195 |       213 |
|                    Δ                     |       155 |       151 |       150 |       148 |       146 |       146 |       139 |       149 |
|              Improvement %               |       231 |       232 |       234 |       235 |       235 |       261 |       248 |       149 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        45 |        46 |        46 |        46 |        46 |        46 |        46 |        64 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       213 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        64 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        64 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       213 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        64 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       213 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        64 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       213 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       149 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       149 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       326 |       326 |       326 |       326 |       327 |       328 |       328 |        64 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       130 |       213 |
|                    Δ                     |      -198 |      -198 |      -198 |      -198 |      -199 |      -199 |      -198 |       149 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        60 |       149 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        64 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       213 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       149 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14770 |     15811 |     16024 |     16294 |     16556 |     18615 |     18615 |        62 |
|                  jbird                   |      4933 |      5059 |      5120 |      5181 |      5259 |      5382 |      5492 |       195 |
|                    Δ                     |     -9837 |    -10752 |    -10904 |    -11113 |    -11297 |    -13233 |    -13123 |       133 |
|              Improvement %               |        67 |        68 |        68 |        68 |        68 |        71 |        70 |       133 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14765 |     15802 |     16015 |     16310 |     16556 |     18612 |     18612 |        62 |
|                  jbird                   |      4927 |      5063 |      5120 |      5181 |      5259 |      5386 |      5484 |       195 |
|                    Δ                     |     -9838 |    -10739 |    -10895 |    -11129 |    -11297 |    -13226 |    -13128 |       133 |
|              Improvement %               |        67 |        68 |        68 |        68 |        68 |        71 |        71 |       133 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        68 |        63 |        62 |        61 |        60 |        54 |        54 |        62 |
|                  jbird                   |       203 |       198 |       195 |       193 |       190 |       186 |       182 |       195 |
|                    Δ                     |       135 |       135 |       133 |       132 |       130 |       132 |       128 |       133 |
|              Improvement %               |       199 |       214 |       215 |       216 |       217 |       244 |       237 |       133 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        45 |        46 |        46 |        46 |        46 |        46 |        46 |        62 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|              Improvement %               |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        62 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        62 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       195 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       133 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       133 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       332 |       332 |       332 |       332 |       332 |       334 |       334 |        62 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |      -198 |      -198 |      -198 |      -197 |      -197 |      -198 |      -198 |       133 |
|              Improvement %               |        60 |        60 |        60 |        59 |        59 |        59 |        59 |       133 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        62 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       133 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       172 |       196 |       199 |       204 |       208 |       227 |       258 |      4909 |
|                  jbird                   |        58 |        60 |        60 |        62 |        64 |        78 |       106 |     15393 |
|                    Δ                     |      -114 |      -136 |      -139 |      -142 |      -144 |      -149 |      -152 |     10484 |
|              Improvement %               |        66 |        69 |        70 |        70 |        69 |        66 |        59 |     10484 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       174 |       198 |       201 |       206 |       210 |       221 |       261 |      4909 |
|                  jbird                   |        59 |        61 |        62 |        64 |        66 |        79 |       100 |     15393 |
|                    Δ                     |      -115 |      -137 |      -139 |      -142 |      -144 |      -142 |      -161 |     10484 |
|              Improvement %               |        66 |        69 |        69 |        69 |        69 |        64 |        62 |     10484 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5803 |      5103 |      5015 |      4911 |      4803 |      4415 |      3882 |      4909 |
|                  jbird                   |     17366 |     16783 |     16559 |     16135 |     15687 |     12887 |      9397 |     15393 |
|                    Δ                     |     11563 |     11680 |     11544 |     11224 |     10884 |      8472 |      5515 |     10484 |
|              Improvement %               |       199 |       229 |       230 |       229 |       227 |       192 |       142 |     10484 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4909 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15393 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10484 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10484 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4909 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15393 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10484 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10484 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4909 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15393 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10484 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10484 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4909 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15393 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10484 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10484 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4909 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15393 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     10484 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10484 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4065 |      4065 |      4067 |      4067 |      4084 |      4125 |      4150 |      4909 |
|                  jbird                   |      1629 |      1630 |      1631 |      1631 |      1632 |      1650 |      1681 |     15393 |
|                    Δ                     |     -2436 |     -2435 |     -2436 |     -2436 |     -2452 |     -2475 |     -2469 |     10484 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        59 |     10484 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4909 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15393 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10484 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10484 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       163 |       198 |       201 |       206 |       210 |       228 |       253 |      4881 |
|                  jbird                   |        63 |        65 |        65 |        67 |        69 |        83 |       112 |     14278 |
|                    Δ                     |      -100 |      -133 |      -136 |      -139 |      -141 |      -145 |      -141 |      9397 |
|              Improvement %               |        61 |        67 |        68 |        67 |        67 |        64 |        56 |      9397 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       165 |       199 |       203 |       207 |       212 |       225 |       257 |      4881 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        85 |       105 |     14278 |
|                    Δ                     |      -101 |      -133 |      -136 |      -138 |      -141 |      -140 |      -152 |      9397 |
|              Improvement %               |        61 |        67 |        67 |        67 |        67 |        62 |        59 |      9397 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6137 |      5063 |      4979 |      4867 |      4767 |      4391 |      3947 |      4881 |
|                  jbird                   |     15936 |     15511 |     15319 |     14847 |     14471 |     11999 |      8909 |     14278 |
|                    Δ                     |      9799 |     10448 |     10340 |      9980 |      9704 |      7608 |      4962 |      9397 |
|              Improvement %               |       160 |       206 |       208 |       205 |       204 |       173 |       126 |      9397 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4881 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14278 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9397 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9397 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4881 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14278 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9397 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9397 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4881 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14278 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9397 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9397 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4881 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14278 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9397 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9397 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4881 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14278 |
|                    Δ                     |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      9397 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9397 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4132 |      4133 |      4135 |      4135 |      4149 |      4192 |      4209 |      4881 |
|                  jbird                   |      1707 |      1708 |      1709 |      1709 |      1710 |      1726 |      1760 |     14278 |
|                    Δ                     |     -2425 |     -2425 |     -2426 |     -2426 |     -2439 |     -2466 |     -2449 |      9397 |
|              Improvement %               |        59 |        59 |        59 |        59 |        59 |        59 |        58 |      9397 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4881 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14278 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      9397 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      9397 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        69 |        74 |        77 |        79 |        81 |        93 |       123 |     12415 |
|                  jbird                   |        61 |        66 |        70 |        73 |        75 |        85 |       126 |     13693 |
|                    Δ                     |        -8 |        -8 |        -7 |        -6 |        -6 |        -8 |         3 |      1278 |
|              Improvement %               |        12 |        11 |         9 |         8 |         7 |         9 |        -2 |      1278 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        76 |        79 |        80 |        83 |        92 |       126 |     12415 |
|                  jbird                   |        63 |        68 |        71 |        74 |        77 |        86 |       129 |     13693 |
|                    Δ                     |        -8 |        -8 |        -8 |        -6 |        -6 |        -6 |         3 |      1278 |
|              Improvement %               |        11 |        11 |        10 |         8 |         7 |         7 |        -2 |      1278 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        13 |        13 |        13 |        12 |        11 |         8 |     12415 |
|                  jbird                   |        16 |        15 |        14 |        14 |        13 |        12 |         8 |     13693 |
|                    Δ                     |         2 |         2 |         1 |         1 |         1 |         1 |         0 |      1278 |
|              Improvement %               |        14 |        15 |         8 |         8 |         8 |         9 |         0 |      1278 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     12415 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     13693 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12415 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13693 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12415 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13693 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1278 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12415 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13693 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1278 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1278 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     12415 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     13693 |
|                    Δ                     |       520 |       520 |       520 |       520 |       520 |       520 |       520 |      1278 |
|              Improvement %               |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      -103 |      1278 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2645 |      2646 |      2646 |      2646 |      2646 |      2662 |      2853 |     12415 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2211 |     13693 |
|                    Δ                     |      -691 |      -691 |      -691 |      -691 |      -691 |      -692 |      -642 |      1278 |
|              Improvement %               |        26 |        26 |        26 |        26 |        26 |        26 |        23 |      1278 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     12415 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13693 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      1278 |
|              Improvement %               |         7 |         7 |         7 |         7 |         7 |         7 |         7 |      1278 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6627 |      6726 |      6779 |      6849 |      6889 |      6992 |      7005 |       148 |
|                  jbird                   |      3193 |      3326 |      3373 |      3416 |      3457 |      3549 |      3686 |       296 |
|                    Δ                     |     -3434 |     -3400 |     -3406 |     -3433 |     -3432 |     -3443 |     -3319 |       148 |
|              Improvement %               |        52 |        51 |        50 |        50 |        50 |        49 |        47 |       148 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6621 |      6722 |      6775 |      6844 |      6885 |      6992 |      7007 |       148 |
|                  jbird                   |      3195 |      3328 |      3375 |      3416 |      3455 |      3553 |      3679 |       296 |
|                    Δ                     |     -3426 |     -3394 |     -3400 |     -3428 |     -3430 |     -3439 |     -3328 |       148 |
|              Improvement %               |        52 |        50 |        50 |        50 |        50 |        49 |        47 |       148 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       151 |       149 |       148 |       146 |       145 |       143 |       143 |       148 |
|                  jbird                   |       313 |       301 |       296 |       293 |       289 |       282 |       271 |       296 |
|                    Δ                     |       162 |       152 |       148 |       147 |       144 |       139 |       128 |       148 |
|              Improvement %               |       107 |       102 |       100 |       101 |        99 |        97 |        90 |       148 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       148 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       296 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       296 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       296 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       148 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       148 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       296 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       148 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       148 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       148 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       296 |
|                    Δ                     |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |     -4714 |       148 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       148 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       209 |       209 |       209 |       209 |       209 |       209 |       210 |       148 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       296 |
|                    Δ                     |       -93 |       -93 |       -93 |       -93 |       -93 |       -93 |       -93 |       148 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |       148 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       148 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       296 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       148 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       148 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        48 |        49 |        50 |        51 |        52 |        59 |        89 |     18659 |
|                  jbird                   |        20 |        21 |        21 |        22 |        22 |        30 |        69 |     40240 |
|                    Δ                     |       -28 |       -28 |       -29 |       -29 |       -30 |       -29 |       -20 |     21581 |
|              Improvement %               |        58 |        57 |        58 |        57 |        58 |        49 |        22 |     21581 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        50 |        51 |        53 |        54 |        62 |        82 |     18659 |
|                  jbird                   |        22 |        22 |        22 |        24 |        24 |        32 |        62 |     40240 |
|                    Δ                     |       -27 |       -28 |       -29 |       -29 |       -30 |       -30 |       -20 |     21581 |
|              Improvement %               |        55 |        56 |        57 |        55 |        56 |        48 |        24 |     21581 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        21 |        20 |        19 |        19 |        17 |        11 |     18659 |
|                  jbird                   |        50 |        49 |        48 |        46 |        45 |        34 |        14 |     40240 |
|                    Δ                     |        29 |        28 |        28 |        27 |        26 |        17 |         3 |     21581 |
|              Improvement %               |       138 |       133 |       140 |       142 |       137 |       100 |        27 |     21581 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     18659 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40240 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     21581 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     21581 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18659 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40240 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21581 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21581 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18659 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40240 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21581 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21581 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18659 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40240 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21581 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21581 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     18659 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40240 |
|                    Δ                     |        27 |        27 |        27 |        27 |        27 |        27 |        27 |     21581 |
|              Improvement %               |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |       -75 |     21581 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1578 |      1579 |      1579 |      1579 |      1579 |      1596 |      1645 |     18659 |
|                  jbird                   |       558 |       559 |       559 |       560 |       560 |       570 |       600 |     40240 |
|                    Δ                     |     -1020 |     -1020 |     -1020 |     -1019 |     -1019 |     -1026 |     -1045 |     21581 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        64 |        64 |     21581 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     18659 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40240 |
|                    Δ                     |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |      -138 |     21581 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     21581 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        77 |        81 |        84 |        86 |        87 |        99 |       123 |     11445 |
|                  jbird                   |        53 |        55 |        55 |        57 |        59 |        70 |       105 |     16820 |
|                    Δ                     |       -24 |       -26 |       -29 |       -29 |       -28 |       -29 |       -18 |      5375 |
|              Improvement %               |        31 |        32 |        35 |        34 |        32 |        29 |        15 |      5375 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        79 |        82 |        86 |        87 |        89 |        99 |       126 |     11445 |
|                  jbird                   |        54 |        56 |        57 |        58 |        61 |        72 |       108 |     16820 |
|                    Δ                     |       -25 |       -26 |       -29 |       -29 |       -28 |       -27 |       -18 |      5375 |
|              Improvement %               |        32 |        32 |        34 |        33 |        31 |        27 |        14 |      5375 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        12 |        12 |        12 |        12 |        10 |         8 |     11445 |
|                  jbird                   |        19 |        18 |        18 |        18 |        17 |        14 |        10 |     16820 |
|                    Δ                     |         6 |         6 |         6 |         6 |         5 |         4 |         2 |      5375 |
|              Improvement %               |        46 |        50 |        50 |        50 |        42 |        40 |        25 |      5375 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     11445 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16820 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5375 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5375 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11445 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16820 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5375 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5375 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11445 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16820 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5375 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5375 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11445 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16820 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5375 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5375 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11445 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16820 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |      5375 |
|              Improvement %               |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      5375 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2561 |      2562 |      2562 |      2562 |      2562 |      2605 |      2768 |     11445 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1573 |      1753 |     16820 |
|                    Δ                     |      -999 |      -999 |      -999 |      -999 |      -999 |     -1032 |     -1015 |      5375 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        40 |        37 |      5375 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11445 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16820 |
|                    Δ                     |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      -204 |      5375 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      5375 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        56 |        57 |        58 |        61 |        62 |        70 |       113 |     15921 |
|                  jbird                   |        31 |        33 |        35 |        36 |        38 |        45 |        88 |     25970 |
|                    Δ                     |       -25 |       -24 |       -23 |       -25 |       -24 |       -25 |       -25 |     10049 |
|              Improvement %               |        45 |        42 |        40 |        41 |        39 |        36 |        22 |     10049 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        58 |        59 |        60 |        63 |        63 |        72 |       116 |     15921 |
|                  jbird                   |        33 |        35 |        36 |        38 |        40 |        48 |        80 |     25970 |
|                    Δ                     |       -25 |       -24 |       -24 |       -25 |       -23 |       -24 |       -36 |     10049 |
|              Improvement %               |        43 |        41 |        40 |        40 |        37 |        33 |        31 |     10049 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        17 |        17 |        16 |        16 |        14 |         9 |     15921 |
|                  jbird                   |        32 |        30 |        29 |        28 |        27 |        22 |        11 |     25970 |
|                    Δ                     |        14 |        13 |        12 |        12 |        11 |         8 |         2 |     10049 |
|              Improvement %               |        78 |        76 |        71 |        75 |        69 |        57 |        22 |     10049 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     15921 |
|                  jbird                   |        31 |        31 |        31 |        32 |        32 |        32 |        32 |     25970 |
|                    Δ                     |         0 |         0 |         0 |         1 |         1 |         1 |         1 |     10049 |
|              Improvement %               |         0 |         0 |         0 |        -3 |        -3 |        -3 |        -3 |     10049 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15921 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10049 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10049 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15921 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25970 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10049 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10049 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15921 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25970 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     10049 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     10049 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15921 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     25970 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |     10049 |
|              Improvement %               |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     10049 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1552 |      1552 |      1552 |      1552 |      1568 |      1664 |     15921 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       953 |      1018 |     25970 |
|                    Δ                     |      -605 |      -605 |      -605 |      -605 |      -605 |      -615 |      -646 |     10049 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |     10049 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15921 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     25970 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |     10049 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |     10049 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     91625 |    117695 |    140031 |    142719 |    146303 |    161663 |    187083 |      7271 |
|                  jbird                   |      7333 |      7543 |      7583 |      7835 |      8083 |      9047 |     37542 |     90115 |
|                    Δ                     |    -84292 |   -110152 |   -132448 |   -134884 |   -138220 |   -152616 |   -149541 |     82844 |
|              Improvement %               |        92 |        94 |        95 |        95 |        94 |        94 |        80 |     82844 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     93166 |    119295 |    141567 |    144255 |    147967 |    160127 |    187417 |      7271 |
|                  jbird                   |      8958 |      9215 |      9295 |      9583 |      9879 |     11631 |     32208 |     90115 |
|                    Δ                     |    -84208 |   -110080 |   -132272 |   -134672 |   -138088 |   -148496 |   -155209 |     82844 |
|              Improvement %               |        90 |        92 |        93 |        93 |        93 |        93 |        83 |     82844 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10914 |      8503 |      7147 |      7011 |      6839 |      6191 |      5345 |      7271 |
|                  jbird                   |    136370 |    132735 |    131967 |    127679 |    123775 |    110655 |     26637 |     90115 |
|                    Δ                     |    125456 |    124232 |    124820 |    120668 |    116936 |    104464 |     21292 |     82844 |
|              Improvement %               |      1149 |      1461 |      1746 |      1721 |      1710 |      1687 |       398 |     82844 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      7271 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     90115 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     82844 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     82844 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7271 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90115 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82844 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82844 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7271 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90115 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82844 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82844 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7271 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90115 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     82844 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     82844 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      7271 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     90115 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     82844 |
|              Improvement %               |         6 |         6 |         6 |         6 |         6 |         6 |         6 |     82844 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2040 |      2041 |      2041 |      2041 |      2045 |      2058 |      2081 |      7271 |
|                  jbird                   |       204 |       204 |       204 |       204 |       204 |       209 |       227 |     90115 |
|                    Δ                     |     -1836 |     -1837 |     -1837 |     -1837 |     -1841 |     -1849 |     -1854 |     82844 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        89 |     82844 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7271 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     90115 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |     82844 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     82844 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1869 |      1932 |      1965 |      1997 |      2021 |      2148 |      2298 |       508 |
|                  jbird                   |       625 |       649 |       659 |       672 |       686 |       717 |       800 |      1502 |
|                    Δ                     |     -1244 |     -1283 |     -1306 |     -1325 |     -1335 |     -1431 |     -1498 |       994 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        67 |        65 |       994 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1871 |      1933 |      1966 |      1997 |      2019 |      2150 |      2302 |       508 |
|                  jbird                   |       627 |       651 |       661 |       674 |       687 |       718 |       803 |      1502 |
|                    Δ                     |     -1244 |     -1282 |     -1305 |     -1323 |     -1332 |     -1432 |     -1499 |       994 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        67 |        65 |       994 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       535 |       518 |       509 |       501 |       495 |       466 |       435 |       508 |
|                  jbird                   |      1599 |      1541 |      1518 |      1488 |      1459 |      1394 |      1250 |      1502 |
|                    Δ                     |      1064 |      1023 |      1009 |       987 |       964 |       928 |       815 |       994 |
|              Improvement %               |       199 |       197 |       198 |       197 |       195 |       199 |       187 |       994 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       508 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       508 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1502 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       994 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       508 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1502 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       994 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       994 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       508 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1502 |
|                    Δ                     |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |      -231 |       994 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       994 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       508 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1502 |
|                    Δ                     |       -27 |       -27 |       -27 |       -27 |       -27 |       -26 |       -26 |       994 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        60 |        60 |       994 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       508 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1502 |
|                    Δ                     |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |     -4140 |       994 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       994 |

<p>
</details>

