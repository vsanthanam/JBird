
## Comparing results between 'yyjson' and 'jbird'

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
|                  yyjson                  |       210 |       220 |       226 |       230 |       236 |       281 |       398 |      4338 |
|                  jbird                   |       904 |       932 |       945 |       958 |       976 |      1213 |      1444 |      1045 |
|                    Δ                     |       694 |       712 |       719 |       728 |       740 |       932 |      1046 |     -3293 |
|              Improvement %               |      -330 |      -324 |      -318 |      -317 |      -314 |      -332 |      -263 |     -3293 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       212 |       222 |       228 |       231 |       238 |       283 |       404 |      4338 |
|                  jbird                   |       906 |       933 |       946 |       959 |       976 |      1215 |      1441 |      1045 |
|                    Δ                     |       694 |       711 |       718 |       728 |       738 |       932 |      1037 |     -3293 |
|              Improvement %               |      -327 |      -320 |      -315 |      -315 |      -310 |      -329 |      -257 |     -3293 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      4752 |      4543 |      4431 |      4359 |      4247 |      3561 |      2510 |      4338 |
|                  jbird                   |      1106 |      1074 |      1058 |      1043 |      1025 |       825 |       693 |      1045 |
|                    Δ                     |     -3646 |     -3469 |     -3373 |     -3316 |     -3222 |     -2736 |     -1817 |     -3293 |
|              Improvement %               |       -77 |       -76 |       -76 |       -76 |       -76 |       -77 |       -72 |     -3293 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4338 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |      1045 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |     -3293 |
|              Improvement %               |        -6 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -3293 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4338 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3293 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3293 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4338 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1045 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3293 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3293 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      4338 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1045 |
|                    Δ                     |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     -3293 |
|              Improvement %               |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |     -3293 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      3403 |      3403 |      3403 |      3403 |      3403 |      3403 |      3403 |      4338 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      1045 |
|                    Δ                     |      -853 |      -853 |      -853 |      -853 |      -853 |      -853 |      -853 |     -3293 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |     -3293 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      6059 |      6062 |      6062 |      6062 |      6066 |      6083 |      6487 |      4338 |
|                  jbird                   |     25718 |     25723 |     25739 |     25739 |     25756 |     25919 |     26364 |      1045 |
|                    Δ                     |     19659 |     19661 |     19677 |     19677 |     19690 |     19836 |     19877 |     -3293 |
|              Improvement %               |      -324 |      -324 |      -325 |      -325 |      -325 |      -326 |      -306 |     -3293 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      4338 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |      1045 |
|                    Δ                     |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     -3293 |
|              Improvement %               |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |     -3293 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       195 |       206 |       210 |       214 |       220 |       240 |       372 |      4665 |
|                  jbird                   |       976 |      1018 |      1038 |      1059 |      1086 |      1147 |      1198 |       955 |
|                    Δ                     |       781 |       812 |       828 |       845 |       866 |       907 |       826 |     -3710 |
|              Improvement %               |      -401 |      -394 |      -394 |      -395 |      -394 |      -378 |      -222 |     -3710 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       197 |       208 |       212 |       216 |       221 |       238 |       374 |      4665 |
|                  jbird                   |       978 |      1020 |      1039 |      1061 |      1085 |      1140 |      1185 |       955 |
|                    Δ                     |       781 |       812 |       827 |       845 |       864 |       902 |       811 |     -3710 |
|              Improvement %               |      -396 |      -390 |      -390 |      -391 |      -391 |      -379 |      -217 |     -3710 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      5127 |      4855 |      4755 |      4679 |      4559 |      4175 |      2686 |      4665 |
|                  jbird                   |      1025 |       982 |       964 |       945 |       921 |       873 |       835 |       955 |
|                    Δ                     |     -4102 |     -3873 |     -3791 |     -3734 |     -3638 |     -3302 |     -1851 |     -3710 |
|              Improvement %               |       -80 |       -80 |       -80 |       -80 |       -80 |       -79 |       -69 |     -3710 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      4665 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       955 |
|                    Δ                     |         3 |         1 |         1 |         1 |         1 |         1 |         1 |     -3710 |
|              Improvement %               |       -10 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -3710 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4665 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3710 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3710 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4665 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       955 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3710 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -3710 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      4665 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     -3710 |
|              Improvement %               |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |     -3710 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      2053 |      2053 |      2053 |      2053 |      2053 |      2053 |      2053 |      4665 |
|                  jbird                   |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |      2550 |       955 |
|                    Δ                     |       497 |       497 |       497 |       497 |       497 |       497 |       497 |     -3710 |
|              Improvement %               |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |       -24 |     -3710 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      5913 |      5915 |      5915 |      5915 |      5919 |      5935 |      6647 |      4665 |
|                  jbird                   |     26973 |     26984 |     27001 |     27001 |     27017 |     27197 |     27629 |       955 |
|                    Δ                     |     21060 |     21069 |     21086 |     21086 |     21098 |     21262 |     20982 |     -3710 |
|              Improvement %               |      -356 |      -356 |      -356 |      -356 |      -356 |      -358 |      -316 |     -3710 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      4665 |
|                  jbird                   |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |     10532 |       955 |
|                    Δ                     |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     10529 |     -3710 |
|              Improvement %               |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |   -350967 |     -3710 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        53 |        54 |        57 |        57 |        58 |        74 |       114 |     16690 |
|                  jbird                   |       229 |       236 |       240 |       248 |       257 |       278 |       557 |      4049 |
|                    Δ                     |       176 |       182 |       183 |       191 |       199 |       204 |       443 |    -12641 |
|              Improvement %               |      -332 |      -337 |      -321 |      -335 |      -343 |      -276 |      -389 |    -12641 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        54 |        56 |        58 |        59 |        60 |        73 |       116 |     16690 |
|                  jbird                   |       231 |       238 |       242 |       249 |       258 |       275 |       431 |      4049 |
|                    Δ                     |       177 |       182 |       184 |       190 |       198 |       202 |       315 |    -12641 |
|              Improvement %               |      -328 |      -325 |      -317 |      -322 |      -330 |      -277 |      -272 |    -12641 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |     18898 |     18479 |     17647 |     17487 |     17119 |     13455 |      8734 |     16690 |
|                  jbird                   |      4368 |      4235 |      4167 |      4041 |      3899 |      3603 |      1797 |      4049 |
|                    Δ                     |    -14530 |    -14244 |    -13480 |    -13446 |    -13220 |     -9852 |     -6937 |    -12641 |
|              Improvement %               |       -77 |       -77 |       -76 |       -77 |       -77 |       -73 |       -79 |    -12641 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16690 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      4049 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |    -12641 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |    -12641 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16690 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12641 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12641 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16690 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4049 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12641 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -12641 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     16690 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |    -12641 |
|              Improvement %               |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -12641 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       851 |       851 |       851 |       851 |       851 |       851 |       851 |     16690 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      4049 |
|                    Δ                     |      -209 |      -209 |      -209 |      -209 |      -209 |      -209 |      -209 |    -12641 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |    -12641 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1520 |      1521 |      1521 |      1521 |      1521 |      1532 |      1685 |     16690 |
|                  jbird                   |      6456 |      6459 |      6459 |      6463 |      6472 |      6517 |      6649 |      4049 |
|                    Δ                     |      4936 |      4938 |      4938 |      4942 |      4951 |      4985 |      4964 |    -12641 |
|              Improvement %               |      -325 |      -325 |      -325 |      -325 |      -326 |      -325 |      -295 |    -12641 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     16690 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      4049 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |    -12641 |
|              Improvement %               |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -12641 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        49 |        51 |        53 |        53 |        55 |        71 |       340 |     17679 |
|                  jbird                   |       250 |       260 |       264 |       274 |       283 |       306 |       408 |      3682 |
|                    Δ                     |       201 |       209 |       211 |       221 |       228 |       235 |        68 |    -13997 |
|              Improvement %               |      -410 |      -410 |      -398 |      -417 |      -415 |      -331 |       -20 |    -13997 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        50 |        53 |        55 |        55 |        57 |        69 |       204 |     17679 |
|                  jbird                   |       252 |       261 |       266 |       276 |       284 |       303 |       332 |      3682 |
|                    Δ                     |       202 |       208 |       211 |       221 |       227 |       234 |       128 |    -13997 |
|              Improvement %               |      -404 |      -392 |      -384 |      -402 |      -398 |      -339 |       -63 |    -13997 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |     20408 |     19439 |     18943 |     18751 |     18079 |     14143 |      2943 |     17679 |
|                  jbird                   |      3998 |      3851 |      3785 |      3655 |      3533 |      3269 |      2452 |      3682 |
|                    Δ                     |    -16410 |    -15588 |    -15158 |    -15096 |    -14546 |    -10874 |      -491 |    -13997 |
|              Improvement %               |       -80 |       -80 |       -80 |       -81 |       -80 |       -77 |       -17 |    -13997 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     17679 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |      3682 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |    -13997 |
|              Improvement %               |        -3 |         0 |         0 |         0 |         0 |         0 |         0 |    -13997 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17679 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13997 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13997 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17679 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3682 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13997 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13997 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     17679 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |    -13997 |
|              Improvement %               |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -13997 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       513 |       513 |       513 |       513 |       513 |       513 |       513 |     17679 |
|                  jbird                   |       642 |       642 |       642 |       642 |       642 |       642 |       642 |      3682 |
|                    Δ                     |       129 |       129 |       129 |       129 |       129 |       129 |       129 |    -13997 |
|              Improvement %               |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |    -13997 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1483 |      1484 |      1484 |      1484 |      1484 |      1499 |      1671 |     17679 |
|                  jbird                   |      6769 |      6771 |      6775 |      6775 |      6787 |      6832 |      6952 |      3682 |
|                    Δ                     |      5286 |      5287 |      5291 |      5291 |      5303 |      5333 |      5281 |    -13997 |
|              Improvement %               |      -356 |      -356 |      -357 |      -357 |      -357 |      -356 |      -316 |    -13997 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     17679 |
|                  jbird                   |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      2646 |      3682 |
|                    Δ                     |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |      2643 |    -13997 |
|              Improvement %               |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -88100 |    -13997 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       106 |       110 |       114 |       115 |       118 |       135 |       395 |      8528 |
|                  jbird                   |       459 |       482 |       498 |       508 |       520 |       667 |      1241 |      1985 |
|                    Δ                     |       353 |       372 |       384 |       393 |       402 |       532 |       846 |     -6543 |
|              Improvement %               |      -333 |      -338 |      -337 |      -342 |      -341 |      -394 |      -214 |     -6543 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       108 |       112 |       115 |       117 |       120 |       132 |       247 |      8528 |
|                  jbird                   |       460 |       484 |       499 |       509 |       520 |       613 |       792 |      1985 |
|                    Δ                     |       352 |       372 |       384 |       392 |       400 |       481 |       545 |     -6543 |
|              Improvement %               |      -326 |      -332 |      -334 |      -335 |      -333 |      -364 |      -221 |     -6543 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      9453 |      9103 |      8815 |      8703 |      8455 |      7419 |      2531 |      8528 |
|                  jbird                   |      2180 |      2075 |      2010 |      1970 |      1924 |      1500 |       806 |      1985 |
|                    Δ                     |     -7273 |     -7028 |     -6805 |     -6733 |     -6531 |     -5919 |     -1725 |     -6543 |
|              Improvement %               |       -77 |       -77 |       -77 |       -77 |       -77 |       -80 |       -68 |     -6543 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      8528 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1985 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |     -6543 |
|              Improvement %               |        -7 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -6543 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8528 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6543 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6543 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8528 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1985 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6543 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6543 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      8528 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |     -6543 |
|              Improvement %               |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |     -6543 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1702 |      1702 |      1702 |      1702 |      1702 |      1702 |      1702 |      8528 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1985 |
|                    Δ                     |      -424 |      -424 |      -424 |      -424 |      -424 |      -424 |      -424 |     -6543 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |     -6543 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      3033 |      3035 |      3035 |      3035 |      3035 |      3052 |      3356 |      8528 |
|                  jbird                   |     12877 |     12878 |     12886 |     12894 |     12902 |     12993 |     13263 |      1985 |
|                    Δ                     |      9844 |      9843 |      9851 |      9859 |      9867 |      9941 |      9907 |     -6543 |
|              Improvement %               |      -325 |      -324 |      -325 |      -325 |      -325 |      -326 |      -295 |     -6543 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      8528 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1985 |
|                    Δ                     |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |     -6543 |
|              Improvement %               |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |     -6543 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        98 |       103 |       105 |       107 |       109 |       126 |       204 |      9178 |
|                  jbird                   |       507 |       541 |       546 |       553 |       564 |       593 |       725 |      1814 |
|                    Δ                     |       409 |       438 |       441 |       446 |       455 |       467 |       521 |     -7364 |
|              Improvement %               |      -417 |      -425 |      -420 |      -417 |      -417 |      -371 |      -255 |     -7364 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       100 |       105 |       107 |       109 |       111 |       122 |       205 |      9178 |
|                  jbird                   |       509 |       542 |       548 |       554 |       563 |       586 |       717 |      1814 |
|                    Δ                     |       409 |       437 |       441 |       445 |       452 |       464 |       512 |     -7364 |
|              Improvement %               |      -409 |      -416 |      -412 |      -408 |      -407 |      -380 |      -250 |     -7364 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |     10217 |      9703 |      9503 |      9367 |      9159 |      7947 |      4914 |      9178 |
|                  jbird                   |      1972 |      1851 |      1833 |      1810 |      1775 |      1686 |      1380 |      1814 |
|                    Δ                     |     -8245 |     -7852 |     -7670 |     -7557 |     -7384 |     -6261 |     -3534 |     -7364 |
|              Improvement %               |       -81 |       -81 |       -81 |       -81 |       -81 |       -79 |       -72 |     -7364 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |      9178 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1814 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |     -7364 |
|              Improvement %               |        -7 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     -7364 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9178 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7364 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7364 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9178 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1814 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7364 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -7364 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      9178 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |     -7364 |
|              Improvement %               |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |     -7364 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1026 |      1026 |      1026 |      1026 |      1026 |      1026 |      1026 |      9178 |
|                  jbird                   |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1278 |      1814 |
|                    Δ                     |       252 |       252 |       252 |       252 |       252 |       252 |       252 |     -7364 |
|              Improvement %               |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |       -25 |     -7364 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      2960 |      2961 |      2961 |      2961 |      2961 |      2976 |      3308 |      9178 |
|                  jbird                   |     13498 |     13500 |     13509 |     13517 |     13525 |     13607 |     13843 |      1814 |
|                    Δ                     |     10538 |     10539 |     10548 |     10556 |     10564 |     10631 |     10535 |     -7364 |
|              Improvement %               |      -356 |      -356 |      -356 |      -357 |      -357 |      -357 |      -318 |     -7364 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      9178 |
|                  jbird                   |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      5275 |      1814 |
|                    Δ                     |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |      5272 |     -7364 |
|              Improvement %               |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |   -175733 |     -7364 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1065 |      1125 |      1148 |      1160 |      1172 |      1200 |      1270 |       872 |
|                  jbird                   |      4766 |      4948 |      5001 |      5063 |      5124 |      5779 |      6194 |       199 |
|                    Δ                     |      3701 |      3823 |      3853 |      3903 |      3952 |      4579 |      4924 |      -673 |
|              Improvement %               |      -348 |      -340 |      -336 |      -336 |      -337 |      -382 |      -388 |      -673 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1067 |      1126 |      1150 |      1162 |      1172 |      1199 |      1263 |       872 |
|                  jbird                   |      4768 |      4944 |      4997 |      5063 |      5116 |      5788 |      6188 |       199 |
|                    Δ                     |      3701 |      3818 |      3847 |      3901 |      3944 |      4589 |      4925 |      -673 |
|              Improvement %               |      -347 |      -339 |      -335 |      -336 |      -337 |      -383 |      -390 |      -673 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       939 |       889 |       871 |       862 |       853 |       834 |       788 |       872 |
|                  jbird                   |       210 |       202 |       200 |       198 |       195 |       173 |       161 |       199 |
|                    Δ                     |      -729 |      -687 |      -671 |      -664 |      -658 |      -661 |      -627 |      -673 |
|              Improvement %               |       -78 |       -77 |       -77 |       -77 |       -77 |       -79 |       -80 |      -673 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        38 |        38 |        38 |        38 |        38 |        38 |        38 |       872 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       199 |
|                    Δ                     |         6 |         7 |         7 |         7 |         7 |         7 |         7 |      -673 |
|              Improvement %               |       -16 |       -18 |       -18 |       -18 |       -18 |       -18 |       -18 |      -673 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       872 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -673 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -673 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       872 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       199 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -673 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -673 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       872 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       199 |
|                    Δ                     |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |      -673 |
|              Improvement %               |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |      -673 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        17 |        17 |        17 |        17 |        17 |        17 |        17 |       872 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       199 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      -673 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      -673 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        30 |        30 |        30 |        30 |        30 |        31 |       872 |
|                  jbird                   |       129 |       129 |       129 |       129 |       129 |       130 |       132 |       199 |
|                    Δ                     |        99 |        99 |        99 |        99 |        99 |       100 |       101 |      -673 |
|              Improvement %               |      -330 |      -330 |      -330 |      -330 |      -330 |      -333 |      -326 |      -673 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       872 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       199 |
|                    Δ                     |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |      -673 |
|              Improvement %               |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |      -673 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       999 |      1048 |      1071 |      1079 |      1090 |      1113 |      1226 |       937 |
|                  jbird                   |      5170 |      5427 |      5472 |      5497 |      5538 |      5685 |      5735 |       183 |
|                    Δ                     |      4171 |      4379 |      4401 |      4418 |      4448 |      4572 |      4509 |      -754 |
|              Improvement %               |      -418 |      -418 |      -411 |      -409 |      -408 |      -411 |      -368 |      -754 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1001 |      1048 |      1072 |      1080 |      1090 |      1115 |      1227 |       937 |
|                  jbird                   |      5176 |      5427 |      5472 |      5493 |      5538 |      5652 |      5660 |       183 |
|                    Δ                     |      4175 |      4379 |      4400 |      4413 |      4448 |      4537 |      4433 |      -754 |
|              Improvement %               |      -417 |      -418 |      -410 |      -409 |      -408 |      -407 |      -361 |      -754 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1001 |       955 |       934 |       927 |       918 |       898 |       816 |       937 |
|                  jbird                   |       193 |       184 |       183 |       182 |       181 |       176 |       174 |       183 |
|                    Δ                     |      -808 |      -771 |      -751 |      -745 |      -737 |      -722 |      -642 |      -754 |
|              Improvement %               |       -81 |       -81 |       -80 |       -80 |       -80 |       -80 |       -79 |      -754 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        38 |        41 |        41 |        41 |        41 |        41 |        41 |       937 |
|                  jbird                   |        44 |        45 |        45 |        45 |        45 |        45 |        45 |       183 |
|                    Δ                     |         6 |         4 |         4 |         4 |         4 |         4 |         4 |      -754 |
|              Improvement %               |       -16 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |      -754 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       937 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -754 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -754 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       937 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       183 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -754 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -754 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       937 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       183 |
|                    Δ                     |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |      -754 |
|              Improvement %               |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |      -754 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       937 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |       183 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      -754 |
|              Improvement %               |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |       -30 |      -754 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        30 |        30 |        30 |        30 |        30 |        31 |       937 |
|                  jbird                   |       135 |       135 |       135 |       135 |       135 |       136 |       136 |       183 |
|                    Δ                     |       105 |       105 |       105 |       105 |       105 |       106 |       105 |      -754 |
|              Improvement %               |      -350 |      -350 |      -350 |      -350 |      -350 |      -353 |      -339 |      -754 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       937 |
|                  jbird                   |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |     52582 |       183 |
|                    Δ                     |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |     52579 |      -754 |
|              Improvement %               |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |  -1752633 |      -754 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        14 |        15 |        15 |        15 |        16 |        19 |        50 |     53415 |
|                  jbird                   |        59 |        64 |        65 |        66 |        67 |        80 |       137 |     14535 |
|                    Δ                     |        45 |        49 |        50 |        51 |        51 |        61 |        87 |    -38880 |
|              Improvement %               |      -321 |      -327 |      -333 |      -340 |      -319 |      -321 |      -174 |    -38880 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        16 |        16 |        17 |        17 |        17 |        23 |        52 |     53415 |
|                  jbird                   |        61 |        66 |        67 |        67 |        69 |        80 |       134 |     14535 |
|                    Δ                     |        45 |        50 |        50 |        50 |        52 |        57 |        82 |    -38880 |
|              Improvement %               |      -281 |      -312 |      -294 |      -294 |      -306 |      -248 |      -158 |    -38880 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        71 |        69 |        66 |        65 |        64 |        52 |        20 |     53415 |
|                  jbird                   |        17 |        16 |        15 |        15 |        15 |        13 |         7 |     14535 |
|                    Δ                     |       -54 |       -53 |       -51 |       -50 |       -49 |       -39 |       -13 |    -38880 |
|              Improvement %               |       -76 |       -77 |       -77 |       -77 |       -77 |       -75 |       -65 |    -38880 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     53415 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38880 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38880 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     53415 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38880 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38880 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     53415 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14535 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38880 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -38880 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     53415 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |    -38880 |
|              Improvement %               |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -38880 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       212 |       212 |       212 |       212 |       212 |       212 |       212 |     53415 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     14535 |
|                    Δ                     |       -48 |       -48 |       -48 |       -48 |       -48 |       -48 |       -48 |    -38880 |
|              Improvement %               |        23 |        23 |        23 |        23 |        23 |        23 |        23 |    -38880 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       381 |       382 |       382 |       382 |       382 |       386 |       431 |     53415 |
|                  jbird                   |      1633 |      1634 |      1636 |      1637 |      1638 |      1655 |      1771 |     14535 |
|                    Δ                     |      1252 |      1252 |      1254 |      1255 |      1256 |      1269 |      1340 |    -38880 |
|              Improvement %               |      -329 |      -328 |      -328 |      -329 |      -329 |      -329 |      -311 |    -38880 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     53415 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     14535 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |    -38880 |
|              Improvement %               |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -38880 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        13 |        14 |        14 |        15 |        15 |        18 |        49 |     56417 |
|                  jbird                   |        65 |        70 |        70 |        71 |        73 |        86 |       153 |     13397 |
|                    Δ                     |        52 |        56 |        56 |        56 |        58 |        68 |       104 |    -43020 |
|              Improvement %               |      -400 |      -400 |      -400 |      -373 |      -387 |      -378 |      -212 |    -43020 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        15 |        15 |        16 |        16 |        17 |        22 |        50 |     56417 |
|                  jbird                   |        66 |        71 |        72 |        73 |        75 |        86 |       154 |     13397 |
|                    Δ                     |        51 |        56 |        56 |        57 |        58 |        64 |       104 |    -43020 |
|              Improvement %               |      -340 |      -373 |      -350 |      -356 |      -341 |      -291 |      -208 |    -43020 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        75 |        73 |        70 |        69 |        68 |        55 |        21 |     56417 |
|                  jbird                   |        15 |        14 |        14 |        14 |        14 |        12 |         7 |     13397 |
|                    Δ                     |       -60 |       -59 |       -56 |       -55 |       -54 |       -43 |       -14 |    -43020 |
|              Improvement %               |       -80 |       -81 |       -80 |       -80 |       -79 |       -78 |       -67 |    -43020 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     56417 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -43020 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -43020 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56417 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -43020 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -43020 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     56417 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13397 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -43020 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -43020 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     56417 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |    -43020 |
|              Improvement %               |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -43020 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       128 |       128 |       128 |       128 |       128 |       128 |       128 |     56417 |
|                  jbird                   |       164 |       164 |       164 |       164 |       164 |       164 |       164 |     13397 |
|                    Δ                     |        36 |        36 |        36 |        36 |        36 |        36 |        36 |    -43020 |
|              Improvement %               |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |       -28 |    -43020 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       373 |       374 |       374 |       374 |       374 |       374 |       421 |     56417 |
|                  jbird                   |      1711 |      1712 |      1714 |      1715 |      1717 |      1735 |      1770 |     13397 |
|                    Δ                     |      1338 |      1338 |      1340 |      1341 |      1343 |      1361 |      1349 |    -43020 |
|              Improvement %               |      -359 |      -358 |      -358 |      -359 |      -359 |      -364 |      -320 |    -43020 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     56417 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     13397 |
|                    Δ                     |       667 |       667 |       667 |       667 |       667 |       667 |       667 |    -43020 |
|              Improvement %               |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -22233 |    -43020 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        27 |        29 |        29 |        29 |        30 |        41 |        66 |     30616 |
|                  jbird                   |        63 |        71 |        74 |        76 |        78 |        89 |       142 |     12914 |
|                    Δ                     |        36 |        42 |        45 |        47 |        48 |        48 |        76 |    -17702 |
|              Improvement %               |      -133 |      -145 |      -155 |      -162 |      -160 |      -117 |      -115 |    -17702 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        29 |        31 |        31 |        31 |        31 |        41 |        63 |     30616 |
|                  jbird                   |        64 |        73 |        76 |        77 |        80 |        89 |       125 |     12914 |
|                    Δ                     |        35 |        42 |        45 |        46 |        49 |        48 |        62 |    -17702 |
|              Improvement %               |      -121 |      -135 |      -145 |      -148 |      -158 |      -117 |       -98 |    -17702 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        37 |        35 |        34 |        34 |        34 |        24 |        15 |     30616 |
|                  jbird                   |        16 |        14 |        14 |        13 |        13 |        11 |         7 |     12914 |
|                    Δ                     |       -21 |       -21 |       -20 |       -21 |       -21 |       -13 |        -8 |    -17702 |
|              Improvement %               |       -57 |       -60 |       -59 |       -62 |       -62 |       -54 |       -53 |    -17702 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     30616 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17702 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17702 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30616 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17702 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17702 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     30616 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12914 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17702 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -17702 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     30616 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -17702 |
|              Improvement %               |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |    -17702 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       375 |       375 |       375 |       375 |       375 |       375 |       375 |     30616 |
|                  jbird                   |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |      1027 |     12914 |
|                    Δ                     |       652 |       652 |       652 |       652 |       652 |       652 |       652 |    -17702 |
|              Improvement %               |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |    -17702 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1045 |      1045 |      1045 |      1045 |      1045 |      1051 |      1144 |     30616 |
|                  jbird                   |      1954 |      1955 |      1955 |      1955 |      1955 |      1972 |      2204 |     12914 |
|                    Δ                     |       909 |       910 |       910 |       910 |       910 |       921 |      1060 |    -17702 |
|              Improvement %               |       -87 |       -87 |       -87 |       -87 |       -87 |       -88 |       -93 |    -17702 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         4 |         4 |         4 |         4 |         4 |         4 |         4 |     30616 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12914 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -17702 |
|              Improvement %               |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |      -225 |    -17702 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       962 |      1022 |      1030 |      1037 |      1046 |      1063 |      1076 |       972 |
|                  jbird                   |      3510 |      3615 |      3662 |      3736 |      3789 |      3871 |      4162 |       272 |
|                    Δ                     |      2548 |      2593 |      2632 |      2699 |      2743 |      2808 |      3086 |      -700 |
|              Improvement %               |      -265 |      -254 |      -256 |      -260 |      -262 |      -264 |      -287 |      -700 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       964 |      1022 |      1031 |      1039 |      1045 |      1061 |      1078 |       972 |
|                  jbird                   |      3500 |      3611 |      3660 |      3736 |      3779 |      3860 |      4150 |       272 |
|                    Δ                     |      2536 |      2589 |      2629 |      2697 |      2734 |      2799 |      3072 |      -700 |
|              Improvement %               |      -263 |      -253 |      -255 |      -260 |      -262 |      -264 |      -285 |      -700 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1039 |       978 |       971 |       964 |       956 |       941 |       929 |       972 |
|                  jbird                   |       285 |       277 |       273 |       268 |       264 |       258 |       240 |       272 |
|                    Δ                     |      -754 |      -701 |      -698 |      -696 |      -692 |      -683 |      -689 |      -700 |
|              Improvement %               |       -73 |       -72 |       -72 |       -72 |       -72 |       -73 |       -74 |      -700 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        35 |        35 |        35 |        35 |        35 |        35 |        35 |       972 |
|                  jbird                   |        36 |        38 |        38 |        38 |        38 |        38 |        38 |       272 |
|                    Δ                     |         1 |         3 |         3 |         3 |         3 |         3 |         3 |      -700 |
|              Improvement %               |        -3 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |      -700 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       972 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -700 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       972 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       272 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -700 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      -700 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       972 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       272 |
|                    Δ                     |     56076 |     56076 |     56076 |     56076 |     56076 |     56076 |     56076 |      -700 |
|              Improvement %               |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |      -700 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      8254 |      8254 |      8254 |      8254 |      8254 |      8254 |      8254 |       972 |
|                  jbird                   |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |      6599 |       272 |
|                    Δ                     |     -1655 |     -1655 |     -1655 |     -1655 |     -1655 |     -1655 |     -1655 |      -700 |
|              Improvement %               |        20 |        20 |        20 |        20 |        20 |        20 |        20 |      -700 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       972 |
|                  jbird                   |       117 |       117 |       117 |       117 |       117 |       117 |       118 |       272 |
|                    Δ                     |        84 |        84 |        84 |        84 |        84 |        84 |        85 |      -700 |
|              Improvement %               |      -255 |      -255 |      -255 |      -255 |      -255 |      -255 |      -258 |      -700 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       972 |
|                  jbird                   |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |     56079 |       272 |
|                    Δ                     |     56076 |     56076 |     56076 |     56076 |     56076 |     56076 |     56076 |      -700 |
|              Improvement %               |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |  -1869200 |      -700 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        17 |        17 |        17 |        18 |        18 |        25 |       203 |     47562 |
|                  jbird                   |        21 |        22 |        22 |        22 |        23 |        32 |       157 |     38518 |
|                    Δ                     |         4 |         5 |         5 |         4 |         5 |         7 |       -46 |     -9044 |
|              Improvement %               |       -24 |       -29 |       -29 |       -22 |       -28 |       -28 |        23 |     -9044 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        18 |        19 |        19 |        20 |        20 |        27 |        85 |     47562 |
|                  jbird                   |        22 |        24 |        24 |        24 |        24 |        34 |       140 |     38518 |
|                    Δ                     |         4 |         5 |         5 |         4 |         4 |         7 |        55 |     -9044 |
|              Improvement %               |       -22 |       -26 |       -26 |       -20 |       -20 |       -26 |       -65 |     -9044 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        60 |        59 |        59 |        55 |        55 |        40 |         5 |     47562 |
|                  jbird                   |        48 |        46 |        45 |        45 |        44 |        31 |         6 |     38518 |
|                    Δ                     |       -12 |       -13 |       -14 |       -10 |       -11 |        -9 |         1 |     -9044 |
|              Improvement %               |       -20 |       -22 |       -24 |       -18 |       -20 |       -22 |        20 |     -9044 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     47562 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -9044 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -9044 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47562 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -9044 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -9044 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47562 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38518 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -9044 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -9044 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     47562 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     -9044 |
|              Improvement %               |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -9044 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       185 |       185 |       185 |       185 |       185 |       185 |       185 |     47562 |
|                  jbird                   |        63 |        63 |        63 |        63 |        63 |        63 |        63 |     38518 |
|                    Δ                     |      -122 |      -122 |      -122 |      -122 |      -122 |      -122 |      -122 |     -9044 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |     -9044 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       346 |       346 |       346 |       347 |       347 |       352 |       432 |     47562 |
|                  jbird                   |       557 |       558 |       558 |       558 |       558 |       568 |       606 |     38518 |
|                    Δ                     |       211 |       212 |       212 |       211 |       211 |       216 |       174 |     -9044 |
|              Improvement %               |       -61 |       -61 |       -61 |       -61 |       -61 |       -61 |       -40 |     -9044 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     47562 |
|                  jbird                   |       170 |       170 |       170 |       170 |       170 |       170 |       170 |     38518 |
|                    Δ                     |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     -9044 |
|              Improvement %               |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -5567 |     -9044 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        28 |        30 |        30 |        31 |        31 |        42 |       110 |     29364 |
|                  jbird                   |        51 |        56 |        58 |        60 |        63 |        73 |       510 |     16236 |
|                    Δ                     |        23 |        26 |        28 |        29 |        32 |        31 |       400 |    -13128 |
|              Improvement %               |       -82 |       -87 |       -93 |       -94 |      -103 |       -74 |      -364 |    -13128 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        29 |        32 |        32 |        33 |        33 |        42 |       112 |     29364 |
|                  jbird                   |        52 |        57 |        59 |        61 |        64 |        72 |       237 |     16236 |
|                    Δ                     |        23 |        25 |        27 |        28 |        31 |        30 |       125 |    -13128 |
|              Improvement %               |       -79 |       -78 |       -84 |       -85 |       -94 |       -71 |      -112 |    -13128 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        36 |        33 |        33 |        33 |        32 |        24 |         9 |     29364 |
|                  jbird                   |        20 |        18 |        17 |        17 |        16 |        14 |         2 |     16236 |
|                    Δ                     |       -16 |       -15 |       -16 |       -16 |       -16 |       -10 |        -7 |    -13128 |
|              Improvement %               |       -44 |       -45 |       -48 |       -48 |       -50 |       -42 |       -78 |    -13128 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     29364 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13128 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13128 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29364 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13128 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13128 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29364 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16236 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13128 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -13128 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     29364 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -13128 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |    -13128 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       277 |       277 |       277 |       277 |       277 |       277 |       277 |     29364 |
|                  jbird                   |       531 |       531 |       531 |       531 |       531 |       531 |       531 |     16236 |
|                    Δ                     |       254 |       254 |       254 |       254 |       254 |       254 |       254 |    -13128 |
|              Improvement %               |       -92 |       -92 |       -92 |       -92 |       -92 |       -92 |       -92 |    -13128 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       985 |       986 |       986 |       986 |       986 |       993 |      1066 |     29364 |
|                  jbird                   |      1562 |      1563 |      1563 |      1563 |      1563 |      1578 |      1798 |     16236 |
|                    Δ                     |       577 |       577 |       577 |       577 |       577 |       585 |       732 |    -13128 |
|              Improvement %               |       -59 |       -59 |       -59 |       -59 |       -59 |       -59 |       -69 |    -13128 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     29364 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     16236 |
|                    Δ                     |         9 |         9 |         9 |         9 |         9 |         9 |         9 |    -13128 |
|              Improvement %               |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |      -300 |    -13128 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        20 |        21 |        21 |        21 |        21 |        28 |        66 |     40744 |
|                  jbird                   |        33 |        35 |        36 |        37 |        40 |        54 |       886 |     24521 |
|                    Δ                     |        13 |        14 |        15 |        16 |        19 |        26 |       820 |    -16223 |
|              Improvement %               |       -65 |       -67 |       -71 |       -76 |       -90 |       -93 |     -1242 |    -16223 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        21 |        23 |        23 |        23 |        23 |        31 |        68 |     40744 |
|                  jbird                   |        34 |        37 |        38 |        39 |        42 |        54 |       141 |     24521 |
|                    Δ                     |        13 |        14 |        15 |        16 |        19 |        23 |        73 |    -16223 |
|              Improvement %               |       -62 |       -61 |       -65 |       -70 |       -83 |       -74 |      -107 |    -16223 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        51 |        48 |        47 |        47 |        47 |        36 |        15 |     40744 |
|                  jbird                   |        31 |        28 |        28 |        27 |        25 |        18 |         1 |     24521 |
|                    Δ                     |       -20 |       -20 |       -19 |       -20 |       -22 |       -18 |       -14 |    -16223 |
|              Improvement %               |       -39 |       -42 |       -40 |       -43 |       -47 |       -50 |       -93 |    -16223 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     40744 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16223 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16223 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40744 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16223 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16223 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     40744 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24521 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16223 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |    -16223 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     40744 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |    -16223 |
|              Improvement %               |      -267 |      -267 |      -267 |      -267 |      -267 |      -267 |      -267 |    -16223 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       188 |       188 |       188 |       188 |       188 |       188 |       188 |     40744 |
|                  jbird                   |       264 |       264 |       264 |       264 |       264 |       264 |       264 |     24521 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |    -16223 |
|              Improvement %               |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |       -40 |    -16223 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       689 |       689 |       689 |       689 |       689 |       693 |       736 |     40744 |
|                  jbird                   |       947 |       947 |       948 |       948 |       948 |       959 |      1070 |     24521 |
|                    Δ                     |       258 |       258 |       259 |       259 |       259 |       266 |       334 |    -16223 |
|              Improvement %               |       -37 |       -37 |       -38 |       -38 |       -38 |       -38 |       -45 |    -16223 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     40744 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     24521 |
|                    Δ                     |         8 |         8 |         8 |         8 |         8 |         8 |         8 |    -16223 |
|              Improvement %               |      -267 |      -267 |      -267 |      -267 |      -267 |      -267 |      -267 |    -16223 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      9875 |     10215 |     10711 |     10879 |     11007 |     13631 |     71000 |     71683 |
|                  jbird                   |      7708 |      8295 |      8335 |      8423 |      8543 |     12167 |    109042 |     84022 |
|                    Δ                     |     -2167 |     -1920 |     -2376 |     -2456 |     -2464 |     -1464 |     38042 |     12339 |
|              Improvement %               |        22 |        19 |        22 |        23 |        22 |        11 |       -54 |     12339 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        11 |        12 |        12 |        13 |        13 |        16 |        49 |     71683 |
|                  jbird                   |         9 |        10 |        10 |        10 |        10 |        15 |        79 |     84022 |
|                    Δ                     |        -2 |        -2 |        -2 |        -3 |        -3 |        -1 |        30 |     12339 |
|              Improvement %               |        18 |        17 |        17 |        23 |        23 |         6 |       -61 |     12339 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       101 |        98 |        93 |        92 |        91 |        73 |        14 |     71683 |
|                  jbird                   |       130 |       121 |       120 |       119 |       117 |        82 |         9 |     84022 |
|                    Δ                     |        29 |        23 |        27 |        27 |        26 |         9 |        -5 |     12339 |
|              Improvement %               |        29 |        23 |        29 |        29 |        29 |        12 |       -36 |     12339 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     71683 |
|                  jbird                   |        30 |        31 |        31 |        31 |        31 |        31 |        31 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12339 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12339 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     71683 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12339 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12339 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     71683 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     84022 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12339 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12339 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     71683 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     12339 |
|              Improvement %               |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     12339 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       202 |       202 |       202 |       202 |       202 |       202 |       202 |     71683 |
|                  jbird                   |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     84022 |
|                    Δ                     |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |      -135 |     12339 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        67 |        67 |     12339 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       245 |       245 |       245 |       245 |       245 |       245 |       282 |     71683 |
|                  jbird                   |       205 |       205 |       205 |       205 |       205 |       210 |       258 |     84022 |
|                    Δ                     |       -40 |       -40 |       -40 |       -40 |       -40 |       -35 |       -24 |     12339 |
|              Improvement %               |        16 |        16 |        16 |        16 |        16 |        14 |         9 |     12339 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |     71683 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     84022 |
|                    Δ                     |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     12339 |
|              Improvement %               |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     -2533 |     12339 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       117 |       121 |       125 |       128 |       130 |       148 |       253 |      7749 |
|                  jbird                   |       633 |       682 |       696 |       718 |       835 |      1364 |      2357 |      1345 |
|                    Δ                     |       516 |       561 |       571 |       590 |       705 |      1216 |      2104 |     -6404 |
|              Improvement %               |      -441 |      -464 |      -457 |      -461 |      -542 |      -822 |      -832 |     -6404 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |       118 |       123 |       127 |       129 |       132 |       144 |       254 |      7749 |
|                  jbird                   |       634 |       684 |       698 |       718 |       803 |      1177 |      1317 |      1345 |
|                    Δ                     |       516 |       561 |       571 |       589 |       671 |      1033 |      1063 |     -6404 |
|              Improvement %               |      -437 |      -456 |      -450 |      -457 |      -508 |      -717 |      -419 |     -6404 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      8578 |      8239 |      7995 |      7839 |      7675 |      6743 |      3958 |      7749 |
|                  jbird                   |      1580 |      1466 |      1437 |      1393 |      1199 |       734 |       424 |      1345 |
|                    Δ                     |     -6998 |     -6773 |     -6558 |     -6446 |     -6476 |     -6009 |     -3534 |     -6404 |
|              Improvement %               |       -82 |       -82 |       -82 |       -82 |       -84 |       -89 |       -89 |     -6404 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |        30 |        32 |        32 |        32 |        32 |        32 |        32 |      7749 |
|                  jbird                   |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1345 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |     -6404 |
|              Improvement %               |        -7 |         0 |         0 |         0 |         0 |         0 |         0 |     -6404 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7749 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6404 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6404 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7749 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1345 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6404 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     -6404 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      7749 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |      4044 |      4044 |      4044 |      4044 |      4044 |      4044 |      4044 |     -6404 |
|              Improvement %               |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |     -6404 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      1263 |      1263 |      1263 |      1263 |      1263 |      1263 |      1263 |      7749 |
|                  jbird                   |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1319 |      1345 |
|                    Δ                     |        56 |        56 |        56 |        56 |        56 |        56 |        56 |     -6404 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     -6404 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |      3538 |      3539 |      3539 |      3539 |      3539 |      3557 |      4000 |      7749 |
|                  jbird                   |     16379 |     16400 |     16409 |     16417 |     16490 |     16761 |     16938 |      1345 |
|                    Δ                     |     12841 |     12861 |     12870 |     12878 |     12951 |     13204 |     12938 |     -6404 |
|              Improvement %               |      -363 |      -363 |      -364 |      -364 |      -366 |      -371 |      -323 |     -6404 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  yyjson                  |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      7749 |
|                  jbird                   |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      4047 |      1345 |
|                    Δ                     |      4044 |      4044 |      4044 |      4044 |      4044 |      4044 |      4044 |     -6404 |
|              Improvement %               |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |   -134800 |     -6404 |

<p>
</details>

