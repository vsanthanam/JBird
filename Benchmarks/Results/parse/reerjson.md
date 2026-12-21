
## Comparing results between 'reerjson' and 'jbird'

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
|                 reerjson                 |       208 |       217 |       224 |       226 |       236 |       276 |       369 |      4390 |
|                  jbird                   |       884 |       908 |       923 |       942 |       962 |      1248 |      6754 |      1053 |
|                    Δ                     |       676 |       691 |       699 |       716 |       726 |       972 |      6385 |     -3337 |
|              Improvement %               |      -325 |      -318 |      -312 |      -317 |      -308 |      -352 |     -1730 |     -3337 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       210 |       219 |       226 |       228 |       238 |       280 |       373 |      4390 |
|                  jbird                   |       886 |       910 |       925 |       943 |       961 |      1249 |      1433 |      1053 |
|                    Δ                     |       676 |       691 |       699 |       715 |       723 |       969 |      1060 |     -3337 |
|              Improvement %               |      -322 |      -316 |      -309 |      -314 |      -304 |      -346 |      -284 |     -3337 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      4803 |      4607 |      4471 |      4431 |      4235 |      3619 |      2711 |      4390 |
|                  jbird                   |      1131 |      1101 |      1083 |      1062 |      1040 |       801 |       148 |      1053 |
|                    Δ                     |     -3672 |     -3506 |     -3388 |     -3369 |     -3195 |     -2818 |     -2563 |     -3337 |
|              Improvement %               |       -76 |       -76 |       -76 |       -76 |       -75 |       -78 |       -95 |     -3337 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      4390 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |      1053 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |     -3337 |
|              Improvement %               |        -6 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -3337 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4390 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3337 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3337 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4390 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1053 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3337 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3337 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      4390 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1053 |
|                    Δ                     |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     -3337 |
|              Improvement %               |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |     -3337 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3403 |      3403 |      3403 |      3403 |      3403 |      3403 |      3403 |      4390 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1053 |
|                    Δ                     |      -853 |      -853 |      -853 |      -853 |      -853 |      -853 |      -853 |     -3337 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |     -3337 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      6059 |      6062 |      6062 |      6062 |      6066 |      6083 |      6462 |      4390 |
|                  jbird                   |     25638 |     25657 |     25657 |     25657 |     25674 |     25838 |     26272 |      1053 |
|                    Δ                     |     19579 |     19595 |     19595 |     19595 |     19608 |     19755 |     19810 |     -3337 |
|              Improvement %               |      -323 |      -323 |      -323 |      -323 |      -323 |      -325 |      -307 |     -3337 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      4390 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1053 |
|                    Δ                     |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     -3337 |
|              Improvement %               |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |     -3337 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       197 |       206 |       211 |       213 |       217 |       240 |       331 |      4661 |
|                  jbird                   |       971 |      1001 |      1020 |      1037 |      1054 |      1107 |      6822 |       969 |
|                    Δ                     |       774 |       795 |       809 |       824 |       837 |       867 |      6491 |     -3692 |
|              Improvement %               |      -393 |      -386 |      -383 |      -387 |      -386 |      -361 |     -1961 |     -3692 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       199 |       208 |       213 |       215 |       220 |       240 |       332 |      4661 |
|                  jbird                   |       973 |      1003 |      1022 |      1038 |      1053 |      1107 |      1211 |       969 |
|                    Δ                     |       774 |       795 |       809 |       823 |       833 |       867 |       879 |     -3692 |
|              Improvement %               |      -389 |      -382 |      -380 |      -383 |      -379 |      -361 |      -265 |     -3692 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      5071 |      4855 |      4735 |      4699 |      4607 |      4167 |      3025 |      4661 |
|                  jbird                   |      1030 |       999 |       980 |       964 |       949 |       904 |       147 |       969 |
|                    Δ                     |     -4041 |     -3856 |     -3755 |     -3735 |     -3658 |     -3263 |     -2878 |     -3692 |
|              Improvement %               |       -80 |       -79 |       -79 |       -79 |       -79 |       -78 |       -95 |     -3692 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      4661 |
|                  jbird                   |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       969 |
|                    Δ                     |         3 |         1 |         1 |         1 |         1 |         1 |         1 |     -3692 |
|              Improvement %               |       -10 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -3692 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4661 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3692 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3692 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4661 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       969 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3692 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3692 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      4661 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       969 |
|                    Δ                     |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     -3692 |
|              Improvement %               |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |     -3692 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      2053 |      2053 |      2053 |      2053 |      2053 |      2053 |      2053 |      4661 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       969 |
|                    Δ                     |       497 |       497 |       497 |       497 |       497 |       497 |       497 |     -3692 |
|              Improvement %               |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |     -3692 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      5913 |      5915 |      5915 |      5915 |      5919 |      5935 |      6623 |      4661 |
|                  jbird                   |     26892 |     26903 |     26919 |     26919 |     26935 |     27083 |     27546 |       969 |
|                    Δ                     |     20979 |     20988 |     21004 |     21004 |     21016 |     21148 |     20923 |     -3692 |
|              Improvement %               |      -355 |      -355 |      -355 |      -355 |      -355 |      -356 |      -316 |     -3692 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      4661 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       969 |
|                    Δ                     |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     -3692 |
|              Improvement %               |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |     -3692 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        53 |        54 |        56 |        57 |        58 |        74 |       150 |     16704 |
|                  jbird                   |       224 |       230 |       234 |       239 |       245 |       266 |       407 |      4159 |
|                    Δ                     |       171 |       176 |       178 |       182 |       187 |       192 |       257 |    -12545 |
|              Improvement %               |      -323 |      -326 |      -318 |      -319 |      -322 |      -259 |      -171 |    -12545 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        54 |        56 |        58 |        59 |        59 |        75 |       152 |     16704 |
|                  jbird                   |       225 |       231 |       236 |       241 |       247 |       263 |       409 |      4159 |
|                    Δ                     |       171 |       175 |       178 |       182 |       188 |       188 |       257 |    -12545 |
|              Improvement %               |      -317 |      -312 |      -307 |      -308 |      -319 |      -251 |      -169 |    -12545 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     19002 |     18591 |     17727 |     17599 |     17375 |     13463 |      6661 |     16704 |
|                  jbird                   |      4472 |      4355 |      4271 |      4191 |      4083 |      3767 |      2457 |      4159 |
|                    Δ                     |    -14530 |    -14236 |    -13456 |    -13408 |    -13292 |     -9696 |     -4204 |    -12545 |
|              Improvement %               |       -76 |       -77 |       -76 |       -76 |       -77 |       -72 |       -63 |    -12545 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16704 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      4159 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |    -12545 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |    -12545 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16704 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12545 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12545 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16704 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4159 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12545 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12545 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     16704 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |    -12545 |
|              Improvement %               |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -12545 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       851 |       851 |       851 |       851 |       851 |       851 |       851 |     16704 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4159 |
|                    Δ                     |      -209 |      -209 |      -209 |      -209 |      -209 |      -209 |      -209 |    -12545 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |    -12545 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1520 |      1521 |      1521 |      1521 |      1521 |      1535 |      1686 |     16704 |
|                  jbird                   |      6430 |      6435 |      6439 |      6439 |      6447 |      6496 |      6612 |      4159 |
|                    Δ                     |      4910 |      4914 |      4918 |      4918 |      4926 |      4961 |      4926 |    -12545 |
|              Improvement %               |      -323 |      -323 |      -323 |      -323 |      -324 |      -323 |      -292 |    -12545 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     16704 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4159 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |    -12545 |
|              Improvement %               |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -12545 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        49 |        51 |        53 |        54 |        54 |        68 |        97 |     17658 |
|                  jbird                   |       249 |       254 |       260 |       265 |       272 |       298 |       347 |      3772 |
|                    Δ                     |       200 |       203 |       207 |       211 |       218 |       230 |       250 |    -13886 |
|              Improvement %               |      -408 |      -398 |      -391 |      -391 |      -404 |      -338 |      -258 |    -13886 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        51 |        53 |        55 |        55 |        56 |        69 |       101 |     17658 |
|                  jbird                   |       250 |       256 |       262 |       267 |       274 |       298 |       348 |      3772 |
|                    Δ                     |       199 |       203 |       207 |       212 |       218 |       229 |       247 |    -13886 |
|              Improvement %               |      -390 |      -383 |      -376 |      -385 |      -389 |      -332 |      -245 |    -13886 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     20219 |     19503 |     18799 |     18671 |     18495 |     14767 |     10265 |     17658 |
|                  jbird                   |      4020 |      3931 |      3847 |      3775 |      3679 |      3351 |      2884 |      3772 |
|                    Δ                     |    -16199 |    -15572 |    -14952 |    -14896 |    -14816 |    -11416 |     -7381 |    -13886 |
|              Improvement %               |       -80 |       -80 |       -80 |       -80 |       -80 |       -77 |       -72 |    -13886 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     17658 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      3772 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |    -13886 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |    -13886 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17658 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13886 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13886 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17658 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13886 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13886 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     17658 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |    -13886 |
|              Improvement %               |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -13886 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       513 |       513 |       513 |       513 |       513 |       513 |       513 |     17658 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3772 |
|                    Δ                     |       129 |       129 |       129 |       129 |       129 |       129 |       129 |    -13886 |
|              Improvement %               |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |    -13886 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1483 |      1484 |      1484 |      1484 |      1484 |      1495 |      1659 |     17658 |
|                  jbird                   |      6742 |      6750 |      6750 |      6754 |      6762 |      6812 |      6933 |      3772 |
|                    Δ                     |      5259 |      5266 |      5266 |      5270 |      5278 |      5317 |      5274 |    -13886 |
|              Improvement %               |      -355 |      -355 |      -355 |      -355 |      -356 |      -356 |      -318 |    -13886 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     17658 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3772 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |    -13886 |
|              Improvement %               |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -13886 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       105 |       108 |       112 |       113 |       115 |       133 |       163 |      8694 |
|                  jbird                   |       449 |       463 |       470 |       480 |       490 |       519 |       642 |      2099 |
|                    Δ                     |       344 |       355 |       358 |       367 |       375 |       386 |       479 |     -6595 |
|              Improvement %               |      -328 |      -329 |      -320 |      -325 |      -326 |      -290 |      -294 |     -6595 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       106 |       110 |       114 |       114 |       117 |       131 |       166 |      8694 |
|                  jbird                   |       451 |       465 |       472 |       482 |       491 |       520 |       643 |      2099 |
|                    Δ                     |       345 |       355 |       358 |       368 |       374 |       389 |       477 |     -6595 |
|              Improvement %               |      -325 |      -323 |      -314 |      -323 |      -320 |      -297 |      -287 |     -6595 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      9550 |      9263 |      8935 |      8887 |      8687 |      7535 |      6151 |      8694 |
|                  jbird                   |      2227 |      2161 |      2129 |      2085 |      2043 |      1927 |      1558 |      2099 |
|                    Δ                     |     -7323 |     -7102 |     -6806 |     -6802 |     -6644 |     -5608 |     -4593 |     -6595 |
|              Improvement %               |       -77 |       -77 |       -76 |       -77 |       -76 |       -74 |       -75 |     -6595 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      8694 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        33 |        33 |      2099 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     -6595 |
|              Improvement %               |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -6595 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8694 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6595 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6595 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8694 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2099 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6595 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6595 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      8694 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |     -6595 |
|              Improvement %               |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |     -6595 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1702 |      1702 |      1702 |      1702 |      1702 |      1702 |      1702 |      8694 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      2099 |
|                    Δ                     |      -424 |      -424 |      -424 |      -424 |      -424 |      -424 |      -424 |     -6595 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |     -6595 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3033 |      3035 |      3035 |      3035 |      3035 |      3052 |      3371 |      8694 |
|                  jbird                   |     12832 |     12845 |     12845 |     12845 |     12861 |     12943 |     13188 |      2099 |
|                    Δ                     |      9799 |      9810 |      9810 |      9810 |      9826 |      9891 |      9817 |     -6595 |
|              Improvement %               |      -323 |      -323 |      -323 |      -323 |      -324 |      -324 |      -291 |     -6595 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      8694 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      2099 |
|                    Δ                     |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |     -6595 |
|              Improvement %               |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |     -6595 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        99 |       102 |       106 |       106 |       109 |       127 |       207 |      9183 |
|                  jbird                   |       490 |       504 |       516 |       525 |       536 |       569 |       667 |      1921 |
|                    Δ                     |       391 |       402 |       410 |       419 |       427 |       442 |       460 |     -7262 |
|              Improvement %               |      -395 |      -394 |      -387 |      -395 |      -392 |      -348 |      -222 |     -7262 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       100 |       104 |       108 |       108 |       111 |       124 |       209 |      9183 |
|                  jbird                   |       491 |       506 |       518 |       527 |       537 |       570 |       669 |      1921 |
|                    Δ                     |       391 |       402 |       410 |       419 |       426 |       446 |       460 |     -7262 |
|              Improvement %               |      -391 |      -387 |      -380 |      -388 |      -384 |      -360 |      -220 |     -7262 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     10131 |      9831 |      9455 |      9407 |      9215 |      7883 |      4823 |      9183 |
|                  jbird                   |      2043 |      1983 |      1939 |      1907 |      1868 |      1757 |      1499 |      1921 |
|                    Δ                     |     -8088 |     -7848 |     -7516 |     -7500 |     -7347 |     -6126 |     -3324 |     -7262 |
|              Improvement %               |       -80 |       -80 |       -79 |       -80 |       -80 |       -78 |       -69 |     -7262 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      9183 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1921 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |     -7262 |
|              Improvement %               |        -6 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -7262 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9183 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7262 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7262 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9183 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1921 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7262 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7262 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      9183 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |     -7262 |
|              Improvement %               |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |     -7262 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1026 |      1026 |      1026 |      1026 |      1026 |      1026 |      1026 |      9183 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1921 |
|                    Δ                     |       252 |       252 |       252 |       252 |       252 |       252 |       252 |     -7262 |
|              Improvement %               |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |     -7262 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      2960 |      2961 |      2961 |      2961 |      2961 |      2978 |      3330 |      9183 |
|                  jbird                   |     13457 |     13459 |     13468 |     13468 |     13484 |     13574 |     13790 |      1921 |
|                    Δ                     |     10497 |     10498 |     10507 |     10507 |     10523 |     10596 |     10460 |     -7262 |
|              Improvement %               |      -355 |      -355 |      -355 |      -355 |      -355 |      -356 |      -314 |     -7262 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      9183 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1921 |
|                    Δ                     |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |     -7262 |
|              Improvement %               |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |     -7262 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1052 |      1105 |      1133 |      1147 |      1163 |      1249 |      1288 |       883 |
|                  jbird                   |      4492 |      4616 |      4678 |      4735 |      4805 |      4948 |      5039 |       214 |
|                    Δ                     |      3440 |      3511 |      3545 |      3588 |      3642 |      3699 |      3751 |      -669 |
|              Improvement %               |      -327 |      -318 |      -313 |      -313 |      -313 |      -296 |      -291 |      -669 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1054 |      1107 |      1135 |      1149 |      1163 |      1248 |      1290 |       883 |
|                  jbird                   |      4494 |      4616 |      4678 |      4735 |      4801 |      4948 |      5034 |       214 |
|                    Δ                     |      3440 |      3509 |      3543 |      3586 |      3638 |      3700 |      3744 |      -669 |
|              Improvement %               |      -326 |      -317 |      -312 |      -312 |      -313 |      -296 |      -290 |      -669 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       950 |       906 |       883 |       872 |       860 |       801 |       776 |       883 |
|                  jbird                   |       223 |       217 |       214 |       211 |       208 |       202 |       198 |       214 |
|                    Δ                     |      -727 |      -689 |      -669 |      -661 |      -652 |      -599 |      -578 |      -669 |
|              Improvement %               |       -77 |       -76 |       -76 |       -76 |       -76 |       -75 |       -74 |      -669 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        39 |        39 |        39 |        39 |        39 |        39 |        39 |       883 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       214 |
|                    Δ                     |         5 |         7 |         7 |         7 |         7 |         7 |         7 |      -669 |
|              Improvement %               |       -13 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      -669 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       883 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -669 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -669 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       883 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       214 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -669 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -669 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       883 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       214 |
|                    Δ                     |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |      -669 |
|              Improvement %               |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |      -669 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       883 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       214 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      -669 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      -669 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        30 |        30 |        30 |        30 |        30 |        30 |        30 |       883 |
|                  jbird                   |       128 |       128 |       128 |       128 |       128 |       129 |       129 |       214 |
|                    Δ                     |        98 |        98 |        98 |        98 |        98 |        99 |        99 |      -669 |
|              Improvement %               |      -327 |      -327 |      -327 |      -327 |      -327 |      -330 |      -330 |      -669 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       883 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       214 |
|                    Δ                     |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |      -669 |
|              Improvement %               |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |      -669 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1012 |      1059 |      1080 |      1089 |      1105 |      1185 |      1374 |       926 |
|                  jbird                   |      4920 |      5071 |      5124 |      5181 |      5243 |      5394 |      5533 |       195 |
|                    Δ                     |      3908 |      4012 |      4044 |      4092 |      4138 |      4209 |      4159 |      -731 |
|              Improvement %               |      -386 |      -379 |      -374 |      -376 |      -374 |      -355 |      -303 |      -731 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1014 |      1061 |      1082 |      1091 |      1106 |      1188 |      1376 |       926 |
|                  jbird                   |      4921 |      5071 |      5124 |      5181 |      5247 |      5399 |      5535 |       195 |
|                    Δ                     |      3907 |      4010 |      4042 |      4090 |      4141 |      4211 |      4159 |      -731 |
|              Improvement %               |      -385 |      -378 |      -374 |      -375 |      -374 |      -354 |      -302 |      -731 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       988 |       945 |       926 |       919 |       906 |       845 |       728 |       926 |
|                  jbird                   |       203 |       197 |       195 |       193 |       191 |       185 |       181 |       195 |
|                    Δ                     |      -785 |      -748 |      -731 |      -726 |      -715 |      -660 |      -547 |      -731 |
|              Improvement %               |       -79 |       -79 |       -79 |       -79 |       -79 |       -78 |       -75 |      -731 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        39 |        42 |        42 |        42 |        42 |        42 |        42 |       926 |
|                  jbird                   |        44 |        46 |        46 |        46 |        46 |        46 |        46 |       195 |
|                    Δ                     |         5 |         4 |         4 |         4 |         4 |         4 |         4 |      -731 |
|              Improvement %               |       -13 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      -731 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -731 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -731 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       926 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       195 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -731 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -731 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       926 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       195 |
|                    Δ                     |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |      -731 |
|              Improvement %               |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |      -731 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       926 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       195 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      -731 |
|              Improvement %               |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |      -731 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        30 |        30 |        30 |        30 |        30 |        30 |        31 |       926 |
|                  jbird                   |       134 |       134 |       134 |       135 |       135 |       136 |       136 |       195 |
|                    Δ                     |       104 |       104 |       104 |       105 |       105 |       106 |       105 |      -731 |
|              Improvement %               |      -347 |      -347 |      -347 |      -350 |      -350 |      -353 |      -339 |      -731 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       926 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       195 |
|                    Δ                     |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |      -731 |
|              Improvement %               |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |      -731 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        14 |        14 |        15 |        15 |        15 |        20 |        52 |     54091 |
|                  jbird                   |        58 |        59 |        60 |        62 |        64 |        78 |       147 |     15523 |
|                    Δ                     |        44 |        45 |        45 |        47 |        49 |        58 |        95 |    -38568 |
|              Improvement %               |      -314 |      -321 |      -300 |      -313 |      -327 |      -290 |      -183 |    -38568 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        16 |        16 |        17 |        17 |        17 |        23 |        54 |     54091 |
|                  jbird                   |        59 |        60 |        61 |        64 |        66 |        79 |       154 |     15523 |
|                    Δ                     |        43 |        44 |        44 |        47 |        49 |        56 |       100 |    -38568 |
|              Improvement %               |      -269 |      -275 |      -259 |      -276 |      -288 |      -243 |      -185 |    -38568 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        72 |        70 |        66 |        66 |        65 |        51 |        19 |     54091 |
|                  jbird                   |        17 |        17 |        17 |        16 |        16 |        13 |         7 |     15523 |
|                    Δ                     |       -55 |       -53 |       -49 |       -50 |       -49 |       -38 |       -12 |    -38568 |
|              Improvement %               |       -76 |       -76 |       -74 |       -76 |       -75 |       -75 |       -63 |    -38568 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     54091 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15523 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |    -38568 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |    -38568 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     54091 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38568 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38568 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     54091 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15523 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38568 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38568 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     54091 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |    -38568 |
|              Improvement %               |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -38568 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       212 |       212 |       212 |       212 |       212 |       212 |       212 |     54091 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     15523 |
|                    Δ                     |       -48 |       -48 |       -48 |       -48 |       -48 |       -48 |       -48 |    -38568 |
|              Improvement %               |        23 |        23 |        23 |        23 |        23 |        23 |        23 |    -38568 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       382 |       382 |       382 |       382 |       382 |       387 |       430 |     54091 |
|                  jbird                   |      1628 |      1629 |      1630 |      1631 |      1631 |      1649 |      1686 |     15523 |
|                    Δ                     |      1246 |      1247 |      1248 |      1249 |      1249 |      1262 |      1256 |    -38568 |
|              Improvement %               |      -326 |      -326 |      -327 |      -327 |      -327 |      -326 |      -292 |    -38568 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     54091 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15523 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |    -38568 |
|              Improvement %               |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -38568 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        13 |        14 |        14 |        15 |        15 |        20 |        49 |     56408 |
|                  jbird                   |        62 |        64 |        65 |        68 |        69 |        85 |       106 |     14287 |
|                    Δ                     |        49 |        50 |        51 |        53 |        54 |        65 |        57 |    -42121 |
|              Improvement %               |      -377 |      -357 |      -364 |      -353 |      -360 |      -325 |      -116 |    -42121 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        15 |        15 |        16 |        16 |        16 |        23 |        45 |     56408 |
|                  jbird                   |        64 |        66 |        67 |        69 |        71 |        86 |       102 |     14287 |
|                    Δ                     |        49 |        51 |        51 |        53 |        55 |        63 |        57 |    -42121 |
|              Improvement %               |      -327 |      -340 |      -319 |      -331 |      -344 |      -274 |      -127 |    -42121 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        75 |        73 |        69 |        69 |        68 |        50 |        20 |     56408 |
|                  jbird                   |        16 |        16 |        15 |        15 |        14 |        12 |         9 |     14287 |
|                    Δ                     |       -59 |       -57 |       -54 |       -54 |       -54 |       -38 |       -11 |    -42121 |
|              Improvement %               |       -79 |       -78 |       -78 |       -78 |       -79 |       -76 |       -55 |    -42121 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     56408 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14287 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |    -42121 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |    -42121 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56408 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -42121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -42121 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56408 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14287 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -42121 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -42121 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     56408 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |    -42121 |
|              Improvement %               |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -42121 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       128 |       128 |       128 |       128 |       128 |       128 |       128 |     56408 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14287 |
|                    Δ                     |        36 |        36 |        36 |        36 |        36 |        36 |        36 |    -42121 |
|              Improvement %               |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |    -42121 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       373 |       373 |       373 |       373 |       374 |       378 |       422 |     56408 |
|                  jbird                   |      1706 |      1707 |      1708 |      1709 |      1709 |      1727 |      1762 |     14287 |
|                    Δ                     |      1333 |      1334 |      1335 |      1336 |      1335 |      1349 |      1340 |    -42121 |
|              Improvement %               |      -357 |      -358 |      -358 |      -358 |      -357 |      -357 |      -318 |    -42121 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     56408 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14287 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |    -42121 |
|              Improvement %               |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -42121 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        27 |        29 |        29 |        29 |        29 |        39 |        89 |     31001 |
|                  jbird                   |        57 |        64 |        66 |        69 |        71 |        84 |       128 |     14197 |
|                    Δ                     |        30 |        35 |        37 |        40 |        42 |        45 |        39 |    -16804 |
|              Improvement %               |      -111 |      -121 |      -128 |      -138 |      -145 |      -115 |       -44 |    -16804 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        28 |        30 |        31 |        31 |        31 |        41 |        90 |     31001 |
|                  jbird                   |        59 |        66 |        68 |        71 |        73 |        85 |       132 |     14197 |
|                    Δ                     |        31 |        36 |        37 |        40 |        42 |        44 |        42 |    -16804 |
|              Improvement %               |      -111 |      -120 |      -119 |      -129 |      -135 |      -107 |       -47 |    -16804 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        37 |        35 |        35 |        35 |        34 |        25 |        11 |     31001 |
|                  jbird                   |        18 |        16 |        15 |        14 |        14 |        12 |         8 |     14197 |
|                    Δ                     |       -19 |       -19 |       -20 |       -21 |       -20 |       -13 |        -3 |    -16804 |
|              Improvement %               |       -51 |       -54 |       -57 |       -60 |       -59 |       -52 |       -27 |    -16804 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     31001 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16804 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16804 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31001 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16804 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16804 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31001 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14197 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16804 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16804 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     31001 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -16804 |
|              Improvement %               |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |    -16804 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       375 |       375 |       375 |       375 |       375 |       375 |       375 |     31001 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     14197 |
|                    Δ                     |       652 |       652 |       652 |       652 |       652 |       652 |       652 |    -16804 |
|              Improvement %               |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |    -16804 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1044 |      1044 |      1044 |      1044 |      1044 |      1051 |      1113 |     31001 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1970 |      2237 |     14197 |
|                    Δ                     |       910 |       911 |       911 |       911 |       911 |       919 |      1124 |    -16804 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -87 |      -101 |    -16804 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     31001 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     14197 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -16804 |
|              Improvement %               |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |    -16804 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       972 |      1028 |      1038 |      1046 |      1059 |      1119 |      1193 |       961 |
|                  jbird                   |      3199 |      3351 |      3404 |      3459 |      3508 |      3672 |      3716 |       293 |
|                    Δ                     |      2227 |      2323 |      2366 |      2413 |      2449 |      2553 |      2523 |      -668 |
|              Improvement %               |      -229 |      -226 |      -228 |      -231 |      -231 |      -228 |      -211 |      -668 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       974 |      1029 |      1040 |      1048 |      1060 |      1123 |      1195 |       961 |
|                  jbird                   |      3201 |      3353 |      3402 |      3455 |      3506 |      3678 |      3719 |       293 |
|                    Δ                     |      2227 |      2324 |      2362 |      2407 |      2446 |      2555 |      2524 |      -668 |
|              Improvement %               |      -229 |      -226 |      -227 |      -230 |      -231 |      -228 |      -211 |      -668 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1028 |       973 |       963 |       956 |       945 |       894 |       838 |       961 |
|                  jbird                   |       313 |       299 |       294 |       289 |       285 |       272 |       269 |       293 |
|                    Δ                     |      -715 |      -674 |      -669 |      -667 |      -660 |      -622 |      -569 |      -668 |
|              Improvement %               |       -70 |       -69 |       -69 |       -70 |       -70 |       -70 |       -68 |      -668 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        36 |        36 |        36 |        36 |        36 |        36 |        36 |       961 |
|                  jbird                   |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       293 |
|                    Δ                     |         1 |         3 |         3 |         3 |         3 |         3 |         3 |      -668 |
|              Improvement %               |        -3 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |      -668 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       961 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -668 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       961 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       293 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -668 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -668 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       961 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       293 |
|                    Δ                     |     56076 |     56076 |     56076 |     56076 |     56076 |     56076 |     56076 |      -668 |
|              Improvement %               |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |      -668 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      8254 |      8254 |      8254 |      8254 |      8254 |      8254 |      8254 |       961 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       293 |
|                    Δ                     |     -1655 |     -1655 |     -1655 |     -1655 |     -1655 |     -1655 |     -1655 |      -668 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |      -668 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       961 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       117 |       293 |
|                    Δ                     |        83 |        83 |        83 |        83 |        83 |        83 |        84 |      -668 |
|              Improvement %               |      -252 |      -252 |      -252 |      -252 |      -252 |      -252 |      -255 |      -668 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       961 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       293 |
|                    Δ                     |     56076 |     56076 |     56076 |     56076 |     56076 |     56076 |     56076 |      -668 |
|              Improvement %               |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |      -668 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        17 |        17 |        17 |        18 |        18 |        24 |        54 |     47917 |
|                  jbird                   |        20 |        21 |        21 |        21 |        22 |        30 |        63 |     40619 |
|                    Δ                     |         3 |         4 |         4 |         3 |         4 |         6 |         9 |     -7298 |
|              Improvement %               |       -18 |       -24 |       -24 |       -17 |       -22 |       -25 |       -17 |     -7298 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        18 |        19 |        19 |        19 |        20 |        27 |        78 |     47917 |
|                  jbird                   |        22 |        22 |        22 |        23 |        24 |        33 |        71 |     40619 |
|                    Δ                     |         4 |         3 |         3 |         4 |         4 |         6 |        -7 |     -7298 |
|              Improvement %               |       -22 |       -16 |       -16 |       -21 |       -20 |       -22 |         9 |     -7298 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        60 |        59 |        59 |        57 |        55 |        42 |        18 |     47917 |
|                  jbird                   |        50 |        49 |        49 |        47 |        45 |        33 |        16 |     40619 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |        -9 |        -2 |     -7298 |
|              Improvement %               |       -17 |       -17 |       -17 |       -18 |       -18 |       -21 |       -11 |     -7298 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     47917 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     40619 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     -7298 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -7298 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47917 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7298 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7298 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47917 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40619 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7298 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7298 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     47917 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     -7298 |
|              Improvement %               |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -7298 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       185 |       185 |       185 |       185 |       185 |       185 |       185 |     47917 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     40619 |
|                    Δ                     |      -122 |      -122 |      -122 |      -122 |      -122 |      -122 |      -122 |     -7298 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |     -7298 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       346 |       346 |       346 |       346 |       346 |       351 |       394 |     47917 |
|                  jbird                   |       557 |       558 |       558 |       559 |       559 |       568 |       602 |     40619 |
|                    Δ                     |       211 |       212 |       212 |       213 |       213 |       217 |       208 |     -7298 |
|              Improvement %               |       -61 |       -61 |       -61 |       -62 |       -62 |       -62 |       -53 |     -7298 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     47917 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     40619 |
|                    Δ                     |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     -7298 |
|              Improvement %               |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -7298 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        28 |        30 |        30 |        30 |        31 |        42 |        97 |     29942 |
|                  jbird                   |        49 |        52 |        54 |        55 |        57 |        69 |       134 |     17459 |
|                    Δ                     |        21 |        22 |        24 |        25 |        26 |        27 |        37 |    -12483 |
|              Improvement %               |       -75 |       -73 |       -80 |       -83 |       -84 |       -64 |       -38 |    -12483 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        29 |        31 |        32 |        32 |        32 |        44 |        99 |     29942 |
|                  jbird                   |        51 |        54 |        55 |        57 |        58 |        70 |       136 |     17459 |
|                    Δ                     |        22 |        23 |        23 |        25 |        26 |        26 |        37 |    -12483 |
|              Improvement %               |       -76 |       -74 |       -72 |       -78 |       -81 |       -59 |       -37 |    -12483 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        36 |        34 |        34 |        33 |        33 |        24 |        10 |     29942 |
|                  jbird                   |        20 |        19 |        19 |        18 |        18 |        14 |         7 |     17459 |
|                    Δ                     |       -16 |       -15 |       -15 |       -15 |       -15 |       -10 |        -3 |    -12483 |
|              Improvement %               |       -44 |       -44 |       -44 |       -45 |       -45 |       -42 |       -30 |    -12483 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     29942 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12483 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12483 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29942 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12483 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12483 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29942 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17459 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12483 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12483 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     29942 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -12483 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |    -12483 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       277 |       277 |       277 |       277 |       277 |       277 |       277 |     29942 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     17459 |
|                    Δ                     |       254 |       254 |       254 |       254 |       254 |       254 |       254 |    -12483 |
|              Improvement %               |       -92 |       -92 |       -92 |       -92 |       -92 |       -92 |       -92 |    -12483 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       985 |       986 |       986 |       986 |       986 |       991 |      1061 |     29942 |
|                  jbird                   |      1561 |      1562 |      1562 |      1562 |      1562 |      1574 |      1773 |     17459 |
|                    Δ                     |       576 |       576 |       576 |       576 |       576 |       583 |       712 |    -12483 |
|              Improvement %               |       -58 |       -58 |       -58 |       -58 |       -58 |       -59 |       -67 |    -12483 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     29942 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     17459 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -12483 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |    -12483 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        20 |        21 |        21 |        21 |        21 |        30 |        60 |     40803 |
|                  jbird                   |        32 |        33 |        34 |        35 |        36 |        46 |        87 |     26403 |
|                    Δ                     |        12 |        12 |        13 |        14 |        15 |        16 |        27 |    -14400 |
|              Improvement %               |       -60 |       -57 |       -62 |       -67 |       -71 |       -53 |       -45 |    -14400 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        21 |        23 |        23 |        23 |        23 |        32 |        60 |     40803 |
|                  jbird                   |        34 |        35 |        35 |        37 |        38 |        48 |        90 |     26403 |
|                    Δ                     |        13 |        12 |        12 |        14 |        15 |        16 |        30 |    -14400 |
|              Improvement %               |       -62 |       -52 |       -52 |       -61 |       -65 |       -50 |       -50 |    -14400 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        51 |        48 |        48 |        47 |        47 |        34 |        17 |     40803 |
|                  jbird                   |        31 |        30 |        30 |        28 |        28 |        22 |        12 |     26403 |
|                    Δ                     |       -20 |       -18 |       -18 |       -19 |       -19 |       -12 |        -5 |    -14400 |
|              Improvement %               |       -39 |       -38 |       -38 |       -40 |       -40 |       -35 |       -29 |    -14400 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     40803 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     26403 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |    -14400 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |    -14400 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40803 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -14400 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -14400 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40803 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26403 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -14400 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -14400 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     40803 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |    -14400 |
|              Improvement %               |      -267 |      -267 |      -267 |      -267 |      -267 |      -267 |      -267 |    -14400 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       188 |       188 |       188 |       188 |       188 |       188 |       188 |     40803 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     26403 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |    -14400 |
|              Improvement %               |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |    -14400 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       689 |       689 |       689 |       690 |       690 |       695 |       737 |     40803 |
|                  jbird                   |       947 |       947 |       947 |       947 |       947 |       952 |      1017 |     26403 |
|                    Δ                     |       258 |       258 |       258 |       257 |       257 |       257 |       280 |    -14400 |
|              Improvement %               |       -37 |       -37 |       -37 |       -37 |       -37 |       -37 |       -38 |    -14400 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     40803 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     26403 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |    -14400 |
|              Improvement %               |      -267 |      -267 |      -267 |      -267 |      -267 |      -267 |      -267 |    -14400 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     10041 |     10335 |     10423 |     10959 |     11087 |     13959 |     53083 |     69840 |
|                  jbird                   |      7292 |      7543 |      7627 |      7875 |      8083 |     10047 |     43750 |     89326 |
|                    Δ                     |     -2749 |     -2792 |     -2796 |     -3084 |     -3004 |     -3912 |     -9333 |     19486 |
|              Improvement %               |        27 |        27 |        27 |        28 |        27 |        28 |        18 |     19486 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |     11750 |     12127 |     12255 |     12879 |     13007 |     17391 |     48250 |     69840 |
|                  jbird                   |      8958 |      9215 |      9335 |      9631 |      9879 |     12503 |     40292 |     89326 |
|                    Δ                     |     -2792 |     -2912 |     -2920 |     -3248 |     -3128 |     -4888 |     -7958 |     19486 |
|              Improvement %               |        24 |        24 |        24 |        25 |        24 |        28 |        16 |     19486 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       100 |        97 |        96 |        91 |        90 |        72 |        19 |     69840 |
|                  jbird                   |       137 |       133 |       131 |       127 |       124 |       100 |        23 |     89326 |
|                    Δ                     |        37 |        36 |        35 |        36 |        34 |        28 |         4 |     19486 |
|              Improvement %               |        37 |        37 |        36 |        40 |        38 |        39 |        21 |     19486 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     69840 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     89326 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     19486 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     19486 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     69840 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19486 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19486 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     69840 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     89326 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19486 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     19486 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     69840 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     19486 |
|              Improvement %               |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     19486 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       202 |       202 |       202 |       202 |       202 |       202 |       202 |     69840 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     89326 |
|                    Δ                     |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |     19486 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     19486 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       245 |       245 |       245 |       245 |       245 |       245 |       279 |     69840 |
|                  jbird                   |       203 |       203 |       204 |       204 |       204 |       208 |       244 |     89326 |
|                    Δ                     |       -42 |       -42 |       -41 |       -41 |       -41 |       -37 |       -35 |     19486 |
|              Improvement %               |        17 |        17 |        17 |        17 |        17 |        15 |        13 |     19486 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     69840 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     89326 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     19486 |
|              Improvement %               |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     19486 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       119 |       123 |       126 |       129 |       132 |       151 |       257 |      7673 |
|                  jbird                   |       629 |       644 |       655 |       670 |       687 |       735 |       836 |      1506 |
|                    Δ                     |       510 |       521 |       529 |       541 |       555 |       584 |       579 |     -6167 |
|              Improvement %               |      -429 |      -424 |      -420 |      -419 |      -420 |      -387 |      -225 |     -6167 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |       121 |       124 |       128 |       131 |       134 |       149 |       260 |      7673 |
|                  jbird                   |       630 |       646 |       657 |       671 |       688 |       737 |       839 |      1506 |
|                    Δ                     |       509 |       522 |       529 |       540 |       554 |       588 |       579 |     -6167 |
|              Improvement %               |      -421 |      -421 |      -413 |      -412 |      -413 |      -395 |      -223 |     -6167 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      8380 |      8163 |      7927 |      7735 |      7587 |      6619 |      3887 |      7673 |
|                  jbird                   |      1591 |      1554 |      1527 |      1494 |      1457 |      1361 |      1197 |      1506 |
|                    Δ                     |     -6789 |     -6609 |     -6400 |     -6241 |     -6130 |     -5258 |     -2690 |     -6167 |
|              Improvement %               |       -81 |       -81 |       -81 |       -81 |       -81 |       -79 |       -69 |     -6167 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      7673 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1506 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |     -6167 |
|              Improvement %               |        -6 |         0 |         0 |         0 |         0 |         0 |         0 |     -6167 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7673 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6167 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6167 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7673 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1506 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6167 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6167 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      7673 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |      4044 |      4044 |      4044 |      4044 |      4044 |      4044 |      4044 |     -6167 |
|              Improvement %               |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |     -6167 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      1263 |      1263 |      1263 |      1263 |      1263 |      1263 |      1263 |      7673 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1506 |
|                    Δ                     |        56 |        56 |        56 |        56 |        56 |        56 |        56 |     -6167 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     -6167 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |      3538 |      3539 |      3539 |      3539 |      3539 |      3557 |      4025 |      7673 |
|                  jbird                   |     16344 |     16359 |     16359 |     16376 |     16392 |     16703 |     16749 |      1506 |
|                    Δ                     |     12806 |     12820 |     12820 |     12837 |     12853 |     13146 |     12724 |     -6167 |
|              Improvement %               |      -362 |      -362 |      -362 |      -363 |      -363 |      -370 |      -316 |     -6167 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                 reerjson                 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      7673 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1506 |
|                    Δ                     |      4044 |      4044 |      4044 |      4044 |      4044 |      4044 |      4044 |     -6167 |
|              Improvement %               |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |     -6167 |

<p>
</details>

