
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
|                  freddy                  |      3050 |      3328 |      3344 |      3365 |      3385 |      4284 |      4631 |       297 |
|                  jbird                   |       836 |       856 |       874 |       899 |       909 |      1078 |      6767 |      1114 |
|                    Δ                     |     -2214 |     -2472 |     -2470 |     -2466 |     -2476 |     -3206 |      2136 |       817 |
|              Improvement %               |        73 |        74 |        74 |        73 |        73 |        75 |       -46 |       817 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3052 |      3328 |      3344 |      3365 |      3383 |      4289 |      4592 |       297 |
|                  jbird                   |       838 |       858 |       876 |       901 |       911 |      1079 |      1286 |      1114 |
|                    Δ                     |     -2214 |     -2470 |     -2468 |     -2464 |     -2472 |     -3210 |     -3306 |       817 |
|              Improvement %               |        73 |        74 |        74 |        73 |        73 |        75 |        72 |       817 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       328 |       301 |       299 |       297 |       296 |       233 |       216 |       297 |
|                  jbird                   |      1196 |      1169 |      1144 |      1112 |      1100 |       928 |       148 |      1114 |
|                    Δ                     |       868 |       868 |       845 |       815 |       804 |       695 |       -68 |       817 |
|              Improvement %               |       265 |       288 |       283 |       274 |       272 |       298 |       -31 |       817 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       297 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |      1114 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       817 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       817 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       297 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1114 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       297 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1114 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       297 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1114 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       297 |
|                  jbird                   |      4430 |      4430 |      4430 |      4430 |      4430 |      4430 |      4430 |      1114 |
|                    Δ                     |      1912 |      1912 |      1912 |      1912 |      1912 |      1912 |      1912 |       817 |
|              Improvement %               |       -76 |       -76 |       -76 |       -76 |       -76 |       -76 |       -76 |       817 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        66 |        66 |        66 |        66 |        66 |        66 |        66 |       297 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1114 |
|                    Δ                     |       -43 |       -43 |       -43 |       -43 |       -43 |       -43 |       -43 |       817 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |       817 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       297 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      1114 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       817 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3124 |      3373 |      3391 |      3410 |      3434 |      3875 |      3907 |       294 |
|                  jbird                   |       973 |       988 |      1012 |      1054 |      1115 |      1148 |      1167 |       960 |
|                    Δ                     |     -2151 |     -2385 |     -2379 |     -2356 |     -2319 |     -2727 |     -2740 |       666 |
|              Improvement %               |        69 |        71 |        70 |        69 |        68 |        70 |        70 |       666 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3125 |      3371 |      3391 |      3408 |      3432 |      3867 |      3916 |       294 |
|                  jbird                   |       974 |       990 |      1009 |      1056 |      1115 |      1150 |      1172 |       960 |
|                    Δ                     |     -2151 |     -2381 |     -2382 |     -2352 |     -2317 |     -2717 |     -2744 |       666 |
|              Improvement %               |        69 |        71 |        70 |        69 |        68 |        70 |        70 |       666 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       320 |       297 |       295 |       293 |       291 |       258 |       256 |       294 |
|                  jbird                   |      1028 |      1012 |       988 |       949 |       897 |       871 |       857 |       960 |
|                    Δ                     |       708 |       715 |       693 |       656 |       606 |       613 |       601 |       666 |
|              Improvement %               |       221 |       241 |       235 |       224 |       208 |       238 |       235 |       666 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       294 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |       960 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |       666 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       666 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       294 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       666 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       294 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       666 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       294 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       666 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       294 |
|                  jbird                   |      4627 |      4627 |      4627 |      4627 |      4627 |      4627 |      4627 |       960 |
|                    Δ                     |      2109 |      2109 |      2109 |      2109 |      2109 |      2109 |      2109 |       666 |
|              Improvement %               |       -84 |       -84 |       -84 |       -84 |       -84 |       -84 |       -84 |       666 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        67 |        67 |        67 |        67 |        67 |        67 |        67 |       294 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       960 |
|                    Δ                     |       -43 |       -43 |       -43 |       -43 |       -43 |       -43 |       -43 |       666 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |       666 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       294 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       960 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       666 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       666 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       768 |       839 |       845 |       855 |       865 |       887 |       975 |      1174 |
|                  jbird                   |       213 |       227 |       231 |       242 |       260 |       272 |      6070 |      4152 |
|                    Δ                     |      -555 |      -612 |      -614 |      -613 |      -605 |      -615 |      5095 |      2978 |
|              Improvement %               |        72 |        73 |        73 |        72 |        70 |        69 |      -523 |      2978 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       769 |       841 |       847 |       856 |       865 |       881 |       978 |      1174 |
|                  jbird                   |       215 |       228 |       232 |       244 |       262 |       272 |       297 |      4152 |
|                    Δ                     |      -554 |      -613 |      -615 |      -612 |      -603 |      -609 |      -681 |      2978 |
|              Improvement %               |        72 |        73 |        73 |        71 |        70 |        69 |        70 |      2978 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1303 |      1192 |      1183 |      1171 |      1156 |      1127 |      1026 |      1174 |
|                  jbird                   |      4688 |      4415 |      4339 |      4127 |      3841 |      3685 |       165 |      4152 |
|                    Δ                     |      3385 |      3223 |      3156 |      2956 |      2685 |      2558 |      -861 |      2978 |
|              Improvement %               |       260 |       270 |       267 |       252 |       232 |       227 |       -84 |      2978 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1174 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      4152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1174 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1174 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1174 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      4152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1174 |
|                  jbird                   |      1130 |      1130 |      1130 |      1130 |      1130 |      1130 |      1130 |      4152 |
|                    Δ                     |       503 |       503 |       503 |       503 |       503 |       503 |       503 |      2978 |
|              Improvement %               |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |      2978 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16415 |     16417 |     16417 |     16417 |     16433 |     16474 |     16512 |      1174 |
|                  jbird                   |      5797 |      5800 |      5800 |      5800 |      5800 |      5816 |      5876 |      4152 |
|                    Δ                     |    -10618 |    -10617 |    -10617 |    -10617 |    -10633 |    -10658 |    -10636 |      2978 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        64 |      2978 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1174 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      4152 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2978 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       776 |       844 |       849 |       856 |       872 |       894 |      1014 |      1168 |
|                  jbird                   |       244 |       258 |       259 |       265 |       280 |       289 |       320 |      3742 |
|                    Δ                     |      -532 |      -586 |      -590 |      -591 |      -592 |      -605 |      -694 |      2574 |
|              Improvement %               |        69 |        69 |        69 |        69 |        68 |        68 |        68 |      2574 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       783 |       845 |       850 |       858 |       868 |       896 |      1017 |      1168 |
|                  jbird                   |       246 |       260 |       261 |       268 |       281 |       290 |       311 |      3742 |
|                    Δ                     |      -537 |      -585 |      -589 |      -590 |      -587 |      -606 |      -706 |      2574 |
|              Improvement %               |        69 |        69 |        69 |        69 |        68 |        68 |        69 |      2574 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1289 |      1185 |      1178 |      1169 |      1147 |      1119 |       986 |      1168 |
|                  jbird                   |      4092 |      3877 |      3855 |      3769 |      3575 |      3461 |      3123 |      3742 |
|                    Δ                     |      2803 |      2692 |      2677 |      2600 |      2428 |      2342 |      2137 |      2574 |
|              Improvement %               |       217 |       227 |       227 |       222 |       212 |       209 |       217 |      2574 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1168 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      3742 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1168 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3742 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1168 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3742 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1168 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      3742 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1168 |
|                  jbird                   |      1179 |      1179 |      1179 |      1179 |      1179 |      1179 |      1179 |      3742 |
|                    Δ                     |       552 |       552 |       552 |       552 |       552 |       552 |       552 |      2574 |
|              Improvement %               |       -88 |       -88 |       -88 |       -88 |       -88 |       -88 |       -88 |      2574 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16679 |     16687 |     16687 |     16687 |     16703 |     16736 |     16791 |      1168 |
|                  jbird                   |      6047 |      6054 |      6054 |      6054 |      6054 |      6070 |      6145 |      3742 |
|                    Δ                     |    -10632 |    -10633 |    -10633 |    -10633 |    -10649 |    -10666 |    -10646 |      2574 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        63 |      2574 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1168 |
|                  jbird                   |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      3742 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2574 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1565 |      1669 |      1679 |      1691 |      1703 |      1895 |      1921 |       594 |
|                  jbird                   |       430 |       440 |       446 |       457 |       462 |       482 |       491 |      2209 |
|                    Δ                     |     -1135 |     -1229 |     -1233 |     -1234 |     -1241 |     -1413 |     -1430 |      1615 |
|              Improvement %               |        73 |        74 |        73 |        73 |        73 |        75 |        74 |      1615 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1567 |      1670 |      1681 |      1692 |      1701 |      1897 |      1918 |       594 |
|                  jbird                   |       431 |       442 |       447 |       458 |       463 |       478 |       495 |      2209 |
|                    Δ                     |     -1136 |     -1228 |     -1234 |     -1234 |     -1238 |     -1419 |     -1423 |      1615 |
|              Improvement %               |        72 |        74 |        73 |        73 |        73 |        75 |        74 |      1615 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       639 |       599 |       596 |       592 |       587 |       528 |       520 |       594 |
|                  jbird                   |      2328 |      2273 |      2245 |      2191 |      2165 |      2077 |      2035 |      2209 |
|                    Δ                     |      1689 |      1674 |      1649 |      1599 |      1578 |      1549 |      1515 |      1615 |
|              Improvement %               |       264 |       279 |       277 |       270 |       269 |       293 |       291 |      1615 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        35 |        35 |        35 |        35 |        35 |        35 |       594 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      2209 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       594 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       594 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2209 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       594 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      2209 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       594 |
|                  jbird                   |      2224 |      2224 |      2224 |      2224 |      2224 |      2224 |      2224 |      2209 |
|                    Δ                     |       972 |       972 |       972 |       972 |       972 |       972 |       972 |      1615 |
|              Improvement %               |       -78 |       -78 |       -78 |       -78 |       -78 |       -78 |       -78 |      1615 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       594 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      2209 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |      1615 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |      1615 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       594 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      2209 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1615 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1553 |      1688 |      1703 |      1722 |      1734 |      1920 |      1979 |       585 |
|                  jbird                   |       491 |       499 |       505 |       526 |       533 |       551 |       579 |      1940 |
|                    Δ                     |     -1062 |     -1189 |     -1198 |     -1196 |     -1201 |     -1369 |     -1400 |      1355 |
|              Improvement %               |        68 |        70 |        70 |        69 |        69 |        71 |        71 |      1355 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1556 |      1690 |      1705 |      1722 |      1736 |      1922 |      1981 |       585 |
|                  jbird                   |       492 |       500 |       507 |       527 |       535 |       547 |       573 |      1940 |
|                    Δ                     |     -1064 |     -1190 |     -1198 |     -1195 |     -1201 |     -1375 |     -1408 |      1355 |
|              Improvement %               |        68 |        70 |        70 |        69 |        69 |        72 |        71 |      1355 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       644 |       593 |       587 |       581 |       577 |       521 |       505 |       585 |
|                  jbird                   |      2038 |      2006 |      1980 |      1903 |      1877 |      1816 |      1727 |      1940 |
|                    Δ                     |      1394 |      1413 |      1393 |      1322 |      1300 |      1295 |      1222 |      1355 |
|              Improvement %               |       216 |       238 |       237 |       228 |       225 |       249 |       242 |      1355 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        35 |        35 |        35 |        35 |        35 |        35 |       585 |
|                  jbird                   |        34 |        35 |        35 |        35 |        35 |        35 |        35 |      1940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       585 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       585 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       585 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      1940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       585 |
|                  jbird                   |      2323 |      2323 |      2323 |      2323 |      2323 |      2323 |      2323 |      1940 |
|                    Δ                     |      1071 |      1071 |      1071 |      1071 |      1071 |      1071 |      1071 |      1355 |
|              Improvement %               |       -86 |       -86 |       -86 |       -86 |       -86 |       -86 |       -86 |      1355 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        34 |       585 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |      1940 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -22 |      1355 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        65 |      1355 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       585 |
|                  jbird                   |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      1940 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1355 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15949 |     16564 |     16826 |     16957 |     18694 |     19333 |     19333 |        59 |
|                  jbird                   |      4292 |      4375 |      4542 |      4727 |      4780 |      4911 |      5070 |       219 |
|                    Δ                     |    -11657 |    -12189 |    -12284 |    -12230 |    -13914 |    -14422 |    -14263 |       160 |
|              Improvement %               |        73 |        74 |        73 |        72 |        74 |        75 |        74 |       160 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15935 |     16556 |     16826 |     16957 |     18678 |     19333 |     19333 |        59 |
|                  jbird                   |      4294 |      4379 |      4547 |      4731 |      4780 |      4903 |      5073 |       219 |
|                    Δ                     |    -11641 |    -12177 |    -12279 |    -12226 |    -13898 |    -14430 |    -14260 |       160 |
|              Improvement %               |        73 |        74 |        73 |        72 |        74 |        75 |        74 |       160 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        63 |        60 |        59 |        59 |        54 |        52 |        52 |        59 |
|                  jbird                   |       233 |       229 |       220 |       212 |       209 |       204 |       197 |       219 |
|                    Δ                     |       170 |       169 |       161 |       153 |       155 |       152 |       145 |       160 |
|              Improvement %               |       270 |       282 |       273 |       259 |       287 |       292 |       279 |       160 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        47 |        47 |        47 |        47 |        47 |        47 |        59 |
|                  jbird                   |        49 |        51 |        51 |        51 |        51 |        51 |        51 |       219 |
|                    Δ                     |         2 |         4 |         4 |         4 |         4 |         4 |         4 |       160 |
|              Improvement %               |        -4 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       160 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        59 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        59 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       219 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        59 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       219 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        59 |
|                  jbird                   |        22 |        22 |        22 |        22 |        22 |        22 |        22 |       219 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       160 |
|              Improvement %               |       -83 |       -83 |       -83 |       -83 |       -83 |       -83 |       -83 |       160 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       328 |       328 |       328 |       328 |       328 |       329 |       329 |        59 |
|                  jbird                   |       115 |       115 |       115 |       115 |       115 |       115 |       115 |       219 |
|                    Δ                     |      -213 |      -213 |      -213 |      -213 |      -213 |      -214 |      -214 |       160 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |       160 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        59 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       219 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       160 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15357 |     15507 |     15573 |     15630 |     15745 |     19667 |     19667 |        63 |
|                  jbird                   |      4885 |      4952 |      5038 |      5140 |      5243 |      5382 |      5408 |       198 |
|                    Δ                     |    -10472 |    -10555 |    -10535 |    -10490 |    -10502 |    -14285 |    -14259 |       135 |
|              Improvement %               |        68 |        68 |        68 |        67 |        67 |        73 |        73 |       135 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15350 |     15499 |     15565 |     15622 |     15737 |     19668 |     19668 |        63 |
|                  jbird                   |      4886 |      4956 |      5038 |      5136 |      5247 |      5378 |      5408 |       198 |
|                    Δ                     |    -10464 |    -10543 |    -10527 |    -10486 |    -10490 |    -14290 |    -14260 |       135 |
|              Improvement %               |        68 |        68 |        68 |        67 |        67 |        73 |        73 |       135 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        65 |        64 |        64 |        64 |        64 |        51 |        51 |        63 |
|                  jbird                   |       205 |       202 |       199 |       195 |       191 |       186 |       185 |       198 |
|                    Δ                     |       140 |       138 |       135 |       131 |       127 |       135 |       134 |       135 |
|              Improvement %               |       215 |       216 |       211 |       205 |       198 |       265 |       263 |       135 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        47 |        47 |        47 |        47 |        47 |        47 |        63 |
|                  jbird                   |        49 |        51 |        51 |        51 |        51 |        51 |        51 |       198 |
|                    Δ                     |         2 |         4 |         4 |         4 |         4 |         4 |         4 |       135 |
|              Improvement %               |        -4 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       135 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        63 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       198 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       198 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        12 |        12 |        63 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       198 |
|                    Δ                     |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       135 |
|              Improvement %               |       -92 |       -92 |       -92 |       -92 |       -92 |       -92 |       -92 |       135 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       333 |       333 |       333 |       333 |       333 |       335 |       335 |        63 |
|                  jbird                   |       120 |       120 |       120 |       120 |       120 |       120 |       121 |       198 |
|                    Δ                     |      -213 |      -213 |      -213 |      -213 |      -213 |      -215 |      -214 |       135 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |       135 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        53 |        53 |        53 |        53 |        53 |        53 |        53 |        63 |
|                  jbird                   |        53 |        53 |        53 |        53 |        53 |        53 |        53 |       198 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       174 |       207 |       210 |       213 |       217 |       235 |       263 |      4733 |
|                  jbird                   |        56 |        57 |        59 |        59 |        61 |        66 |        94 |     16101 |
|                    Δ                     |      -118 |      -150 |      -151 |      -154 |      -156 |      -169 |      -169 |     11368 |
|              Improvement %               |        68 |        72 |        72 |        72 |        72 |        72 |        64 |     11368 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       176 |       209 |       212 |       215 |       219 |       230 |       264 |      4733 |
|                  jbird                   |        57 |        59 |        60 |        61 |        62 |        69 |        84 |     16101 |
|                    Δ                     |      -119 |      -150 |      -152 |      -154 |      -157 |      -161 |      -180 |     11368 |
|              Improvement %               |        68 |        72 |        72 |        72 |        72 |        70 |        68 |     11368 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5758 |      4839 |      4755 |      4691 |      4603 |      4263 |      3807 |      4733 |
|                  jbird                   |     17937 |     17439 |     17055 |     16879 |     16511 |     15135 |     10648 |     16101 |
|                    Δ                     |     12179 |     12600 |     12300 |     12188 |     11908 |     10872 |      6841 |     11368 |
|              Improvement %               |       212 |       260 |       259 |       260 |       259 |       255 |       180 |     11368 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      4733 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     16101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4733 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4733 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4733 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     16101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4733 |
|                  jbird                   |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     16101 |
|                    Δ                     |       151 |       151 |       151 |       151 |       151 |       151 |       151 |     11368 |
|              Improvement %               |       -96 |       -96 |       -96 |       -96 |       -96 |       -96 |       -96 |     11368 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4099 |      4100 |      4100 |      4100 |      4100 |      4119 |      4132 |      4733 |
|                  jbird                   |      1484 |      1485 |      1486 |      1486 |      1486 |      1493 |      1521 |     16101 |
|                    Δ                     |     -2615 |     -2615 |     -2614 |     -2614 |     -2614 |     -2626 |     -2611 |     11368 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        63 |     11368 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4733 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     16101 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11368 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       173 |       210 |       212 |       213 |       216 |       236 |       264 |      4639 |
|                  jbird                   |        61 |        65 |        67 |        68 |        69 |        76 |       100 |     14210 |
|                    Δ                     |      -112 |      -145 |      -145 |      -145 |      -147 |      -160 |      -164 |      9571 |
|              Improvement %               |        65 |        69 |        68 |        68 |        68 |        68 |        62 |      9571 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       174 |       212 |       213 |       215 |       218 |       230 |       267 |      4639 |
|                  jbird                   |        62 |        67 |        69 |        70 |        71 |        78 |        93 |     14210 |
|                    Δ                     |      -112 |      -145 |      -144 |      -145 |      -147 |      -152 |      -174 |      9571 |
|              Improvement %               |        64 |        68 |        68 |        67 |        67 |        66 |        65 |      9571 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5796 |      4767 |      4727 |      4691 |      4635 |      4247 |      3793 |      4639 |
|                  jbird                   |     16427 |     15319 |     14911 |     14695 |     14535 |     13191 |     10013 |     14210 |
|                    Δ                     |     10631 |     10552 |     10184 |     10004 |      9900 |      8944 |      6220 |      9571 |
|              Improvement %               |       183 |       221 |       215 |       213 |       214 |       211 |       164 |      9571 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      4639 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     14210 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      9571 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      9571 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4639 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14210 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9571 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4639 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14210 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9571 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4639 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     14210 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9571 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4639 |
|                  jbird                   |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     14210 |
|                    Δ                     |       151 |       151 |       151 |       151 |       151 |       151 |       151 |      9571 |
|              Improvement %               |       -96 |       -96 |       -96 |       -96 |       -96 |       -96 |       -96 |      9571 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4167 |      4168 |      4168 |      4168 |      4168 |      4186 |      4202 |      4639 |
|                  jbird                   |      1547 |      1548 |      1548 |      1548 |      1548 |      1559 |      1578 |     14210 |
|                    Δ                     |     -2620 |     -2620 |     -2620 |     -2620 |     -2620 |     -2627 |     -2624 |      9571 |
|              Improvement %               |        63 |        63 |        63 |        63 |        63 |        63 |        62 |      9571 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4639 |
|                  jbird                   |       674 |       674 |       674 |       674 |       674 |       674 |       674 |     14210 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9571 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        74 |        79 |        83 |        83 |        84 |        93 |       119 |     11674 |
|                  jbird                   |        50 |        56 |        57 |        59 |        60 |        72 |       256 |     16419 |
|                    Δ                     |       -24 |       -23 |       -26 |       -24 |       -24 |       -21 |       137 |      4745 |
|              Improvement %               |        32 |        29 |        31 |        29 |        29 |        23 |      -115 |      4745 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        76 |        81 |        85 |        85 |        86 |        95 |       120 |     11674 |
|                  jbird                   |        52 |        57 |        59 |        60 |        62 |        71 |       263 |     16419 |
|                    Δ                     |       -24 |       -24 |       -26 |       -25 |       -24 |       -24 |       143 |      4745 |
|              Improvement %               |        32 |        30 |        31 |        29 |        28 |        25 |      -119 |      4745 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        12 |        12 |        12 |        11 |         8 |     11674 |
|                  jbird                   |        20 |        18 |        18 |        17 |        17 |        14 |         4 |     16419 |
|                    Δ                     |         7 |         5 |         6 |         5 |         5 |         3 |        -4 |      4745 |
|              Improvement %               |        54 |        38 |        50 |        42 |        42 |        27 |       -50 |      4745 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     11674 |
|                  jbird                   |        33 |        34 |        35 |        35 |        35 |        35 |        35 |     16419 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |      4745 |
|              Improvement %               |         0 |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |      4745 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11674 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16419 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4745 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4745 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11674 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16419 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4745 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4745 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11674 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16419 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |      4745 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |      4745 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     11674 |
|                  jbird                   |       551 |       551 |       551 |       551 |       551 |       551 |       551 |     16419 |
|                    Δ                     |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      4745 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |      4745 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2645 |      2646 |      2646 |      2646 |      2646 |      2662 |      2841 |     11674 |
|                  jbird                   |      1586 |      1586 |      1586 |      1586 |      1586 |      1602 |      1865 |     16419 |
|                    Δ                     |     -1059 |     -1060 |     -1060 |     -1060 |     -1060 |     -1060 |      -976 |      4745 |
|              Improvement %               |        40 |        40 |        40 |        40 |        40 |        40 |        34 |      4745 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11674 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     16419 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |      4745 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |      4745 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7333 |      7528 |      7635 |      7705 |      7795 |      7864 |      7904 |       132 |
|                  jbird                   |      3502 |      3572 |      3668 |      3717 |      3764 |      3869 |      3911 |       274 |
|                    Δ                     |     -3831 |     -3956 |     -3967 |     -3988 |     -4031 |     -3995 |     -3993 |       142 |
|              Improvement %               |        52 |        53 |        52 |        52 |        52 |        51 |        51 |       142 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7335 |      7520 |      7635 |      7705 |      7791 |      7860 |      7906 |       132 |
|                  jbird                   |      3503 |      3572 |      3668 |      3719 |      3766 |      3860 |      3904 |       274 |
|                    Δ                     |     -3832 |     -3948 |     -3967 |     -3986 |     -4025 |     -4000 |     -4002 |       142 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        51 |        51 |       142 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       136 |       133 |       131 |       130 |       128 |       127 |       127 |       132 |
|                  jbird                   |       286 |       280 |       273 |       269 |       266 |       258 |       256 |       274 |
|                    Δ                     |       150 |       147 |       142 |       139 |       138 |       131 |       129 |       142 |
|              Improvement %               |       110 |       111 |       108 |       107 |       108 |       103 |       102 |       142 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       132 |
|                  jbird                   |        42 |        44 |        44 |        44 |        44 |        44 |        44 |       274 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       142 |
|              Improvement %               |        -8 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       132 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       132 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       142 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       142 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       132 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       274 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       220 |       220 |       220 |       220 |       220 |       220 |       220 |       132 |
|                  jbird                   |       115 |       116 |       116 |       116 |       116 |       116 |       116 |       274 |
|                    Δ                     |      -105 |      -104 |      -104 |      -104 |      -104 |      -104 |      -104 |       142 |
|              Improvement %               |        48 |        47 |        47 |        47 |        47 |        47 |        47 |       142 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       132 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       274 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       142 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       142 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        52 |        53 |        54 |        56 |        60 |        92 |     17577 |
|                  jbird                   |        21 |        22 |        23 |        23 |        24 |        26 |        53 |     38148 |
|                    Δ                     |       -28 |       -30 |       -30 |       -31 |       -32 |       -34 |       -39 |     20571 |
|              Improvement %               |        57 |        58 |        57 |        57 |        57 |        57 |        42 |     20571 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        50 |        54 |        55 |        55 |        57 |        63 |        84 |     17577 |
|                  jbird                   |        22 |        24 |        24 |        25 |        26 |        28 |        51 |     38148 |
|                    Δ                     |       -28 |       -30 |       -31 |       -30 |       -31 |       -35 |       -33 |     20571 |
|              Improvement %               |        56 |        56 |        56 |        55 |        54 |        56 |        39 |     20571 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        21 |        19 |        19 |        19 |        18 |        17 |        11 |     17577 |
|                  jbird                   |        48 |        45 |        44 |        43 |        42 |        39 |        19 |     38148 |
|                    Δ                     |        27 |        26 |        25 |        24 |        24 |        22 |         8 |     20571 |
|              Improvement %               |       129 |       137 |       132 |       126 |       133 |       129 |        73 |     20571 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     17577 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     38148 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20571 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17577 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38148 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20571 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17577 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38148 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20571 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20571 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     17577 |
|                  jbird                   |       169 |       169 |       169 |       169 |       169 |       169 |       169 |     38148 |
|                    Δ                     |      -139 |      -139 |      -139 |      -139 |      -139 |      -139 |      -139 |     20571 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     20571 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     17577 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     38148 |
|                    Δ                     |       228 |       228 |       228 |       228 |       228 |       228 |       228 |     20571 |
|              Improvement %               |      -633 |      -633 |      -633 |      -633 |      -633 |      -633 |      -633 |     20571 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1612 |      1612 |      1612 |      1612 |      1612 |      1622 |      1644 |     17577 |
|                  jbird                   |       578 |       579 |       579 |       579 |       579 |       588 |       613 |     38148 |
|                    Δ                     |     -1034 |     -1033 |     -1033 |     -1033 |     -1033 |     -1034 |     -1031 |     20571 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        63 |     20571 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     17577 |
|                  jbird                   |       169 |       169 |       169 |       169 |       169 |       169 |       169 |     38148 |
|                    Δ                     |      -139 |      -139 |      -139 |      -139 |      -139 |      -139 |      -139 |     20571 |
|              Improvement %               |        45 |        45 |        45 |        45 |        45 |        45 |        45 |     20571 |

<p>
</details>

### Parse (dictionary) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1514 |      1564 |      1585 |      1619 |      1638 |      1734 |      1931 |       627 |
|                  jbird                   |      1168 |      1198 |      1220 |      1264 |      1289 |      1394 |      1498 |       808 |
|                    Δ                     |      -346 |      -366 |      -365 |      -355 |      -349 |      -340 |      -433 |       181 |
|              Improvement %               |        23 |        23 |        23 |        22 |        21 |        20 |        22 |       181 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1516 |      1565 |      1587 |      1618 |      1640 |      1724 |      1930 |       627 |
|                  jbird                   |      1170 |      1200 |      1221 |      1265 |      1290 |      1400 |      1501 |       808 |
|                    Δ                     |      -346 |      -365 |      -366 |      -353 |      -350 |      -324 |      -429 |       181 |
|              Improvement %               |        23 |        23 |        23 |        22 |        21 |        19 |        22 |       181 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       661 |       640 |       631 |       618 |       611 |       577 |       518 |       627 |
|                  jbird                   |       856 |       835 |       820 |       791 |       776 |       718 |       668 |       808 |
|                    Δ                     |       195 |       195 |       189 |       173 |       165 |       141 |       150 |       181 |
|              Improvement %               |        30 |        30 |        30 |        28 |        27 |        24 |        29 |       181 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        36 |        36 |        36 |        36 |        36 |        36 |       627 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       808 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       181 |
|              Improvement %               |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |       181 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       627 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       808 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       181 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       181 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       627 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       808 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       181 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       181 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5623 |      5623 |      5623 |      5623 |      5623 |      5623 |      5623 |       627 |
|                  jbird                   |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |       808 |
|                    Δ                     |        46 |        46 |        46 |        46 |        46 |        46 |        46 |       181 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       181 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2087 |      2087 |      2087 |      2087 |      2087 |      2087 |      2087 |       627 |
|                  jbird                   |      4904 |      4904 |      4904 |      4904 |      4904 |      4904 |      4904 |       808 |
|                    Δ                     |      2817 |      2817 |      2817 |      2817 |      2817 |      2817 |      2817 |       181 |
|              Improvement %               |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |       181 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        38 |        39 |        39 |        39 |        39 |        39 |        39 |       627 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        26 |       808 |
|                    Δ                     |       -13 |       -14 |       -14 |       -14 |       -14 |       -14 |       -13 |       181 |
|              Improvement %               |        34 |        36 |        36 |        36 |        36 |        36 |        33 |       181 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5623 |      5623 |      5623 |      5623 |      5623 |      5623 |      5623 |       627 |
|                  jbird                   |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |      5669 |       808 |
|                    Δ                     |        46 |        46 |        46 |        46 |        46 |        46 |        46 |       181 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |       181 |

<p>
</details>

### Parse (escapes) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1281 |      1308 |      1319 |      1346 |      1366 |      1395 |      1477 |       751 |
|                  jbird                   |       287 |       313 |       324 |       335 |       349 |       413 |       504 |      3023 |
|                    Δ                     |      -994 |      -995 |      -995 |     -1011 |     -1017 |      -982 |      -973 |      2272 |
|              Improvement %               |        78 |        76 |        75 |        75 |        74 |        70 |        66 |      2272 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1283 |      1309 |      1321 |      1343 |      1368 |      1390 |      1472 |       751 |
|                  jbird                   |       288 |       314 |       325 |       337 |       349 |       415 |       497 |      3023 |
|                    Δ                     |      -995 |      -995 |      -996 |     -1006 |     -1019 |      -975 |      -975 |      2272 |
|              Improvement %               |        78 |        76 |        75 |        75 |        74 |        70 |        66 |      2272 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       780 |       765 |       758 |       744 |       732 |       717 |       677 |       751 |
|                  jbird                   |      3488 |      3201 |      3093 |      2983 |      2867 |      2421 |      1982 |      3023 |
|                    Δ                     |      2708 |      2436 |      2335 |      2239 |      2135 |      1704 |      1305 |      2272 |
|              Improvement %               |       347 |       318 |       308 |       301 |       292 |       238 |       193 |      2272 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |       751 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      3023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2272 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2272 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       751 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2272 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2272 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       751 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3023 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2272 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2272 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     21333 |     21333 |     21333 |     21333 |     21333 |     21333 |     21333 |       751 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      3023 |
|                    Δ                     |    -20425 |    -20425 |    -20425 |    -20425 |    -20425 |    -20425 |    -20425 |      2272 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2272 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       959 |       959 |       959 |       959 |       959 |       959 |       959 |       751 |
|                  jbird                   |      1012 |      1012 |      1012 |      1012 |      1012 |      1012 |      1012 |      3023 |
|                    Δ                     |        53 |        53 |        53 |        53 |        53 |        53 |        53 |      2272 |
|              Improvement %               |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |      2272 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     33382 |     33391 |     33391 |     33391 |     33407 |     33423 |     33465 |       751 |
|                  jbird                   |      6981 |      6984 |      6984 |      6984 |      6984 |      7000 |      7066 |      3023 |
|                    Δ                     |    -26401 |    -26407 |    -26407 |    -26407 |    -26423 |    -26423 |    -26399 |      2272 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        79 |      2272 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     21333 |     21333 |     21333 |     21333 |     21333 |     21333 |     21333 |       751 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      3023 |
|                    Δ                     |    -20425 |    -20425 |    -20425 |    -20425 |    -20425 |    -20425 |    -20425 |      2272 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |      2272 |

<p>
</details>

### Parse (events) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2066 |      2088 |      2101 |      2122 |      2134 |      2171 |      2240 |       474 |
|                  jbird                   |      1493 |      1514 |      1532 |      1546 |      1562 |      1657 |      1745 |       650 |
|                    Δ                     |      -573 |      -574 |      -569 |      -576 |      -572 |      -514 |      -495 |       176 |
|              Improvement %               |        28 |        27 |        27 |        27 |        27 |        24 |        22 |       176 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2068 |      2090 |      2101 |      2120 |      2134 |      2173 |      2233 |       474 |
|                  jbird                   |      1494 |      1517 |      1532 |      1547 |      1562 |      1658 |      1737 |       650 |
|                    Δ                     |      -574 |      -573 |      -569 |      -573 |      -572 |      -515 |      -496 |       176 |
|              Improvement %               |        28 |        27 |        27 |        27 |        27 |        24 |        22 |       176 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       484 |       479 |       476 |       472 |       469 |       461 |       446 |       474 |
|                  jbird                   |       670 |       660 |       653 |       647 |       640 |       604 |       573 |       650 |
|                    Δ                     |       186 |       181 |       177 |       175 |       171 |       143 |       127 |       176 |
|              Improvement %               |        38 |        38 |        37 |        37 |        36 |        31 |        28 |       176 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        35 |        36 |        36 |        36 |        36 |        36 |        36 |       474 |
|                  jbird                   |        36 |        37 |        37 |        37 |        37 |        37 |        37 |       650 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       176 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |       176 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       474 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       650 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       474 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       650 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       176 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7158 |      7158 |      7158 |      7158 |      7158 |      7158 |      7158 |       474 |
|                  jbird                   |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |       650 |
|                    Δ                     |       919 |       919 |       919 |       919 |       919 |       919 |       919 |       176 |
|              Improvement %               |       -13 |       -13 |       -13 |       -13 |       -13 |       -13 |       -13 |       176 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2072 |      2072 |      2072 |      2072 |      2072 |      2072 |      2072 |       474 |
|                  jbird                   |      3375 |      3375 |      3375 |      3375 |      3375 |      3375 |      3375 |       650 |
|                    Δ                     |      1303 |      1303 |      1303 |      1303 |      1303 |      1303 |      1303 |       176 |
|              Improvement %               |       -63 |       -63 |       -63 |       -63 |       -63 |       -63 |       -63 |       176 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        47 |        47 |        47 |        47 |        47 |        47 |        47 |       474 |
|                  jbird                   |        29 |        29 |        29 |        29 |        29 |        30 |        30 |       650 |
|                    Δ                     |       -18 |       -18 |       -18 |       -18 |       -18 |       -17 |       -17 |       176 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        36 |        36 |       176 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7158 |      7158 |      7158 |      7158 |      7158 |      7158 |      7158 |       474 |
|                  jbird                   |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |      8077 |       650 |
|                    Δ                     |       919 |       919 |       919 |       919 |       919 |       919 |       919 |       176 |
|              Improvement %               |       -13 |       -13 |       -13 |       -13 |       -13 |       -13 |       -13 |       176 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        82 |        83 |        84 |        85 |        85 |        96 |       126 |     11399 |
|                  jbird                   |        35 |        39 |        39 |        41 |        41 |        47 |        73 |     23207 |
|                    Δ                     |       -47 |       -44 |       -45 |       -44 |       -44 |       -49 |       -53 |     11808 |
|              Improvement %               |        57 |        53 |        54 |        52 |        52 |        51 |        42 |     11808 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        84 |        85 |        85 |        86 |        87 |        98 |       119 |     11399 |
|                  jbird                   |        37 |        41 |        41 |        42 |        43 |        49 |        74 |     23207 |
|                    Δ                     |       -47 |       -44 |       -44 |       -44 |       -44 |       -49 |       -45 |     11808 |
|              Improvement %               |        56 |        52 |        52 |        51 |        51 |        50 |        38 |     11808 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        12 |        12 |        12 |        12 |        12 |        10 |         8 |     11399 |
|                  jbird                   |        29 |        26 |        25 |        25 |        25 |        21 |        14 |     23207 |
|                    Δ                     |        17 |        14 |        13 |        13 |        13 |        11 |         6 |     11808 |
|              Improvement %               |       142 |       117 |       108 |       108 |       108 |       110 |        75 |     11808 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     11399 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     23207 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     11808 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |     11808 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11399 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23207 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11808 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11808 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11399 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     23207 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11808 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11808 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11399 |
|                  jbird                   |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     23207 |
|                    Δ                     |      -209 |      -209 |      -209 |      -209 |      -209 |      -209 |      -209 |     11808 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     11808 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11399 |
|                  jbird                   |       317 |       317 |       317 |       317 |       317 |       317 |       317 |     23207 |
|                    Δ                     |      -205 |      -205 |      -205 |      -205 |      -205 |      -205 |      -205 |     11808 |
|              Improvement %               |        39 |        39 |        39 |        39 |        39 |        39 |        39 |     11808 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2587 |      2589 |      2589 |      2589 |      2589 |      2603 |      2753 |     11399 |
|                  jbird                   |      1040 |      1040 |      1040 |      1040 |      1040 |      1043 |      1182 |     23207 |
|                    Δ                     |     -1547 |     -1549 |     -1549 |     -1549 |     -1549 |     -1560 |     -1571 |     11808 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        60 |        57 |     11808 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11399 |
|                  jbird                   |         7 |         7 |         7 |         7 |         7 |         7 |         7 |     23207 |
|                    Δ                     |      -209 |      -209 |      -209 |      -209 |      -209 |      -209 |      -209 |     11808 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     11808 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        57 |        61 |        62 |        62 |        63 |        71 |        97 |     15284 |
|                  jbird                   |        24 |        26 |        27 |        27 |        28 |        30 |        72 |     33009 |
|                    Δ                     |       -33 |       -35 |       -35 |       -35 |       -35 |       -41 |       -25 |     17725 |
|              Improvement %               |        58 |        57 |        56 |        56 |        56 |        58 |        26 |     17725 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        58 |        63 |        63 |        64 |        65 |        73 |        95 |     15284 |
|                  jbird                   |        26 |        28 |        29 |        29 |        29 |        32 |        71 |     33009 |
|                    Δ                     |       -32 |       -35 |       -34 |       -35 |       -36 |       -41 |       -24 |     17725 |
|              Improvement %               |        55 |        56 |        54 |        55 |        55 |        56 |        25 |     17725 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        16 |        16 |        16 |        16 |        14 |        10 |     15284 |
|                  jbird                   |        41 |        38 |        37 |        37 |        36 |        34 |        14 |     33009 |
|                    Δ                     |        23 |        22 |        21 |        21 |        20 |        20 |         4 |     17725 |
|              Improvement %               |       128 |       138 |       131 |       131 |       125 |       143 |        40 |     17725 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     15284 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |     33009 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17725 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17725 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15284 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33009 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17725 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17725 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15284 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33009 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17725 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17725 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15284 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     33009 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     17725 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     17725 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15284 |
|                  jbird                   |       198 |       198 |       198 |       198 |       198 |       198 |       198 |     33009 |
|                    Δ                     |       -47 |       -47 |       -47 |       -47 |       -47 |       -47 |       -47 |     17725 |
|              Improvement %               |        19 |        19 |        19 |        19 |        19 |        19 |        19 |     17725 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1552 |      1552 |      1552 |      1552 |      1564 |      1631 |     15284 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       737 |     33009 |
|                    Δ                     |      -870 |      -870 |      -870 |      -870 |      -870 |      -882 |      -894 |     17725 |
|              Improvement %               |        56 |        56 |        56 |        56 |        56 |        56 |        55 |     17725 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15284 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     33009 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     17725 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     17725 |

<p>
</details>

### Parse (small) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4500 |      4751 |      4835 |      4875 |      4959 |      5375 |     72958 |    124688 |
|                  jbird                   |      5416 |      5627 |      5711 |      5751 |      5875 |      6295 |     33750 |    111915 |
|                    Δ                     |       916 |       876 |       876 |       876 |       916 |       920 |    -39208 |    -12773 |
|              Improvement %               |       -20 |       -18 |       -18 |       -18 |       -18 |       -17 |        54 |    -12773 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6042 |      6335 |      6419 |      6503 |      6587 |      7291 |     64958 |    124688 |
|                  jbird                   |      6959 |      7251 |      7335 |      7375 |      7503 |      8127 |     32292 |    111915 |
|                    Δ                     |       917 |       916 |       916 |       872 |       916 |       836 |    -32666 |    -12773 |
|              Improvement %               |       -15 |       -14 |       -14 |       -13 |       -14 |       -11 |        50 |    -12773 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       222 |       211 |       207 |       205 |       202 |       186 |        14 |    124688 |
|                  jbird                   |       185 |       178 |       175 |       174 |       170 |       159 |        30 |    111915 |
|                    Δ                     |       -37 |       -33 |       -32 |       -31 |       -32 |       -27 |        16 |    -12773 |
|              Improvement %               |       -17 |       -16 |       -15 |       -15 |       -16 |       -15 |       114 |    -12773 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    124688 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |    111915 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12773 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12773 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    124688 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    111915 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12773 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12773 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    124688 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    111915 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12773 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12773 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |    124688 |
|                  jbird                   |        50 |        50 |        50 |        50 |        50 |        50 |        50 |    111915 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |    -12773 |
|              Improvement %               |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |    -12773 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|          Malloc (bytes total) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      6681 |      6681 |      6681 |      6681 |      6681 |      6681 |      6681 |    124688 |
|                  jbird                   |     33816 |     33816 |     33816 |     33816 |     33816 |     33816 |     33816 |    111915 |
|                    Δ                     |     27135 |     27135 |     27135 |     27135 |     27135 |     27135 |     27135 |    -12773 |
|              Improvement %               |      -406 |      -406 |      -406 |      -406 |      -406 |      -406 |      -406 |    -12773 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       107 |       107 |       108 |       108 |       108 |       108 |       128 |    124688 |
|                  jbird                   |       139 |       139 |       139 |       139 |       139 |       140 |       158 |    111915 |
|                    Δ                     |        32 |        32 |        31 |        31 |        31 |        32 |        30 |    -12773 |
|              Improvement %               |       -30 |       -30 |       -29 |       -29 |       -29 |       -30 |       -23 |    -12773 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |    124688 |
|                  jbird                   |        50 |        50 |        50 |        50 |        50 |        50 |        50 |    111915 |
|                    Δ                     |        19 |        19 |        19 |        19 |        19 |        19 |        19 |    -12773 |
|              Improvement %               |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |    -12773 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     92791 |    122303 |    147199 |    150143 |    152191 |    163967 |    248708 |      7109 |
|                  jbird                   |      7417 |      8003 |      8043 |      8167 |      8335 |      8751 |     38167 |     88308 |
|                    Δ                     |    -85374 |   -114300 |   -139156 |   -141976 |   -143856 |   -155216 |   -210541 |     81199 |
|              Improvement %               |        92 |        93 |        95 |        95 |        95 |        95 |        85 |     81199 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     94417 |    124031 |    148863 |    151807 |    153983 |    163327 |    195458 |      7109 |
|                  jbird                   |      8916 |      9583 |      9671 |      9799 |      9959 |     10543 |     39749 |     88308 |
|                    Δ                     |    -85501 |   -114448 |   -139192 |   -142008 |   -144024 |   -152784 |   -155709 |     81199 |
|              Improvement %               |        91 |        92 |        94 |        94 |        94 |        94 |        80 |     81199 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10777 |      8179 |      6799 |      6667 |      6575 |      6103 |      4021 |      7109 |
|                  jbird                   |    134825 |    125055 |    124351 |    122495 |    119999 |    114303 |     26201 |     88308 |
|                    Δ                     |    124048 |    116876 |    117552 |    115828 |    113424 |    108200 |     22180 |     81199 |
|              Improvement %               |      1151 |      1429 |      1729 |      1737 |      1725 |      1773 |       552 |     81199 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      7109 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |     88308 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81199 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81199 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88308 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81199 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81199 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7109 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     88308 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81199 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     81199 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7109 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     88308 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |     81199 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |     81199 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      7109 |
|                  jbird                   |       191 |       191 |       191 |       191 |       191 |       191 |       191 |     88308 |
|                    Δ                     |       120 |       120 |       120 |       120 |       120 |       120 |       120 |     81199 |
|              Improvement %               |      -169 |      -169 |      -169 |      -169 |      -169 |      -169 |      -169 |     81199 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2043 |      2044 |      2044 |      2044 |      2044 |      2061 |      2088 |      7109 |
|                  jbird                   |       203 |       203 |       203 |       203 |       203 |       203 |       246 |     88308 |
|                    Δ                     |     -1840 |     -1841 |     -1841 |     -1841 |     -1841 |     -1858 |     -1842 |     81199 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        88 |     81199 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7109 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     88308 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |     81199 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |     81199 |

<p>
</details>

### Parse (tree) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3697 |      3744 |      3789 |      3836 |      3867 |      3971 |      4020 |       263 |
|                  jbird                   |      1800 |      1848 |      1873 |      1918 |      1963 |      2023 |      2086 |       529 |
|                    Δ                     |     -1897 |     -1896 |     -1916 |     -1918 |     -1904 |     -1948 |     -1934 |       266 |
|              Improvement %               |        51 |        51 |        51 |        50 |        49 |        49 |        48 |       266 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3699 |      3746 |      3783 |      3834 |      3867 |      3973 |      4026 |       263 |
|                  jbird                   |      1801 |      1850 |      1874 |      1920 |      1966 |      2023 |      2079 |       529 |
|                    Δ                     |     -1898 |     -1896 |     -1909 |     -1914 |     -1901 |     -1950 |     -1947 |       266 |
|              Improvement %               |        51 |        51 |        50 |        50 |        49 |        49 |        48 |       266 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       270 |       267 |       264 |       261 |       259 |       252 |       249 |       263 |
|                  jbird                   |       556 |       541 |       534 |       521 |       510 |       494 |       479 |       529 |
|                    Δ                     |       286 |       274 |       270 |       260 |       251 |       242 |       230 |       266 |
|              Improvement %               |       106 |       103 |       102 |       100 |        97 |        96 |        92 |       266 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       263 |
|                  jbird                   |        39 |        41 |        41 |        41 |        41 |        41 |        41 |       529 |
|                    Δ                     |         1 |         3 |         3 |         3 |         3 |         3 |         3 |       266 |
|              Improvement %               |        -3 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |       266 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       263 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       266 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       266 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       263 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       529 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       266 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       266 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       263 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       529 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |       266 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       266 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4399 |      4399 |      4399 |      4399 |      4399 |      4399 |      4399 |       263 |
|                  jbird                   |      7578 |      7578 |      7578 |      7578 |      7578 |      7578 |      7578 |       529 |
|                    Δ                     |      3179 |      3179 |      3179 |      3179 |      3179 |      3179 |      3179 |       266 |
|              Improvement %               |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       -72 |       266 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        94 |        94 |        94 |        94 |        94 |        95 |        95 |       263 |
|                  jbird                   |        42 |        42 |        42 |        42 |        42 |        42 |        42 |       529 |
|                    Δ                     |       -52 |       -52 |       -52 |       -52 |       -52 |       -53 |       -53 |       266 |
|              Improvement %               |        55 |        55 |        55 |        55 |        55 |        56 |        56 |       266 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       263 |
|                  jbird                   |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       529 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |       266 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       266 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1942 |      2016 |      2033 |      2055 |      2080 |      2253 |      2332 |       490 |
|                  jbird                   |       593 |       617 |       621 |       626 |       645 |       666 |       734 |      1593 |
|                    Δ                     |     -1349 |     -1399 |     -1412 |     -1429 |     -1435 |     -1587 |     -1598 |      1103 |
|              Improvement %               |        69 |        69 |        69 |        70 |        69 |        70 |        69 |      1103 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1944 |      2018 |      2033 |      2054 |      2081 |      2255 |      2335 |       490 |
|                  jbird                   |       595 |       618 |       623 |       628 |       643 |       666 |       736 |      1593 |
|                    Δ                     |     -1349 |     -1400 |     -1410 |     -1426 |     -1438 |     -1589 |     -1599 |      1103 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        70 |        68 |      1103 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       515 |       496 |       492 |       487 |       481 |       444 |       429 |       490 |
|                  jbird                   |      1686 |      1622 |      1611 |      1597 |      1552 |      1503 |      1362 |      1593 |
|                    Δ                     |      1171 |      1126 |      1119 |      1110 |      1071 |      1059 |       933 |      1103 |
|              Improvement %               |       227 |       227 |       227 |       228 |       223 |       239 |       217 |      1103 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        35 |        35 |        35 |        35 |        35 |        35 |        35 |       490 |
|                  jbird                   |        35 |        36 |        36 |        36 |        36 |        36 |        36 |      1593 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      1103 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      1103 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       490 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1593 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1103 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1103 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       490 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1593 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1103 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1103 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       490 |
|                  jbird                   |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      1593 |
|                    Δ                     |     -4097 |     -4097 |     -4097 |     -4097 |     -4097 |     -4097 |     -4097 |      1103 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1103 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       490 |
|                  jbird                   |      3261 |      3261 |      3261 |      3261 |      3261 |      3261 |      3261 |      1593 |
|                    Δ                     |      1711 |      1711 |      1711 |      1711 |      1711 |      1711 |      1711 |      1103 |
|              Improvement %               |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      -110 |      1103 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       490 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        15 |      1593 |
|                    Δ                     |       -29 |       -29 |       -29 |       -29 |       -29 |       -29 |       -28 |      1103 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        65 |      1103 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       490 |
|                  jbird                   |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      4090 |      1593 |
|                    Δ                     |     -4097 |     -4097 |     -4097 |     -4097 |     -4097 |     -4097 |     -4097 |      1103 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |      1103 |

<p>
</details>

### Parse (unicode) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       394 |       447 |       496 |       508 |       587 |       618 |       634 |      2021 |
|                  jbird                   |       132 |       143 |       147 |       150 |       156 |       175 |       254 |      6604 |
|                    Δ                     |      -262 |      -304 |      -349 |      -358 |      -431 |      -443 |      -380 |      4583 |
|              Improvement %               |        66 |        68 |        70 |        70 |        73 |        72 |        60 |      4583 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       395 |       449 |       498 |       510 |       589 |       622 |       634 |      2021 |
|                  jbird                   |       134 |       144 |       148 |       151 |       158 |       173 |       251 |      6604 |
|                    Δ                     |      -261 |      -305 |      -350 |      -359 |      -431 |      -449 |      -383 |      4583 |
|              Improvement %               |        66 |        68 |        70 |        70 |        73 |        72 |        60 |      4583 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2540 |      2237 |      2016 |      1969 |      1703 |      1617 |      1578 |      2021 |
|                  jbird                   |      7561 |      7015 |      6827 |      6683 |      6403 |      5731 |      3936 |      6604 |
|                    Δ                     |      5021 |      4778 |      4811 |      4714 |      4700 |      4114 |      2358 |      4583 |
|              Improvement %               |       198 |       214 |       239 |       239 |       276 |       254 |       149 |      4583 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2021 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      6604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4583 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2021 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4583 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2021 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6604 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4583 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       917 |       917 |       917 |       917 |       917 |       917 |       917 |      2021 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      6604 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |      4583 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      4583 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       263 |       263 |       263 |       263 |       263 |       263 |       263 |      2021 |
|                  jbird                   |       766 |       766 |       766 |       766 |       766 |       766 |       766 |      6604 |
|                    Δ                     |       503 |       503 |       503 |       503 |       503 |       503 |       503 |      4583 |
|              Improvement %               |      -191 |      -191 |      -191 |      -191 |      -191 |      -191 |      -191 |      4583 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7988 |      7991 |      7991 |      7991 |      7995 |      8012 |      8022 |      2021 |
|                  jbird                   |      3429 |      3430 |      3430 |      3430 |      3430 |      3447 |      3472 |      6604 |
|                    Δ                     |     -4559 |     -4561 |     -4561 |     -4561 |     -4565 |     -4565 |     -4550 |      4583 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        57 |        57 |      4583 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       917 |       917 |       917 |       917 |       917 |       917 |       917 |      2021 |
|                  jbird                   |       908 |       908 |       908 |       908 |       908 |       908 |       908 |      6604 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |      4583 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      4583 |

<p>
</details>

