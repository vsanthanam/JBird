
## Comparing results between 'swiftyjson' and 'jbird'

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
|                swiftyjson                |      8801 |      9019 |      9110 |      9183 |      9282 |     10191 |     10792 |       110 |
|                  jbird                   |       125 |       134 |       135 |       137 |       141 |       171 |      4181 |      7088 |
|                    Δ                     |     -8676 |     -8885 |     -8975 |     -9046 |     -9141 |    -10020 |     -6611 |      6978 |
|              Improvement %               |        99 |        99 |        99 |        99 |        98 |        98 |        61 |      6978 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8798 |      9019 |      9110 |      9183 |      9273 |     10199 |     10796 |       110 |
|                  jbird                   |       126 |       136 |       137 |       139 |       143 |       173 |       275 |      7088 |
|                    Δ                     |     -8672 |     -8883 |     -8973 |     -9044 |     -9130 |    -10026 |    -10521 |      6978 |
|              Improvement %               |        99 |        98 |        98 |        98 |        98 |        98 |        97 |      6978 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       114 |       111 |       110 |       109 |       108 |        98 |        93 |       110 |
|                  jbird                   |      8019 |      7471 |      7391 |      7287 |      7107 |      5847 |       239 |      7088 |
|                    Δ                     |      7905 |      7360 |      7281 |      7178 |      6999 |      5749 |       146 |      6978 |
|              Improvement %               |      6934 |      6631 |      6619 |      6585 |      6481 |      5866 |       157 |      6978 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        82 |       131 |       178 |       207 |       223 |       226 |       110 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7088 |
|                    Δ                     |        -4 |       -50 |       -99 |      -146 |      -175 |      -191 |      -194 |      6978 |
|              Improvement %               |        11 |        61 |        76 |        82 |        85 |        86 |        86 |      6978 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       110 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |      6978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6978 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       110 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |      6978 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6978 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21147 |     21149 |     21149 |     21149 |     21149 |     21149 |     21149 |       110 |
|                  jbird                   |       699 |       699 |       699 |       699 |       699 |       699 |       699 |      7088 |
|                    Δ                     |    -20448 |    -20450 |    -20450 |    -20450 |    -20450 |    -20450 |    -20450 |      6978 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      6978 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       110 |
|                  jbird                   |       490 |       490 |       490 |       490 |       490 |       490 |       490 |      7088 |
|                    Δ                     |     -4073 |     -4074 |     -4074 |     -4074 |     -4074 |     -4074 |     -4074 |      6978 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      6978 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    247280 |    247333 |    247464 |    247595 |    247595 |    251265 |    254192 |       110 |
|                  jbird                   |      3020 |      3021 |      3021 |      3021 |      3021 |      3039 |      3255 |      7088 |
|                    Δ                     |   -244260 |   -244312 |   -244443 |   -244574 |   -244574 |   -248226 |   -250937 |      6978 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      6978 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       110 |
|                  jbird                   |       699 |       699 |       699 |       699 |       699 |       699 |       699 |      7088 |
|                    Δ                     |     -5650 |     -5650 |     -5650 |     -5650 |     -5650 |     -5650 |     -5650 |      6978 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      6978 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9047 |      9150 |      9232 |      9576 |      9986 |     10158 |     10228 |       107 |
|                  jbird                   |       175 |       185 |       190 |       196 |       201 |       220 |      5999 |      5116 |
|                    Δ                     |     -8872 |     -8965 |     -9042 |     -9380 |     -9785 |     -9938 |     -4229 |      5009 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        41 |      5009 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9044 |      9150 |      9224 |      9568 |      9978 |     10158 |     10235 |       107 |
|                  jbird                   |       176 |       187 |       191 |       198 |       203 |       215 |       256 |      5116 |
|                    Δ                     |     -8868 |     -8963 |     -9033 |     -9370 |     -9775 |     -9943 |     -9979 |      5009 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |      5009 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       111 |       109 |       108 |       104 |       100 |        98 |        98 |       107 |
|                  jbird                   |      5725 |      5407 |      5275 |      5091 |      4967 |      4547 |       167 |      5116 |
|                    Δ                     |      5614 |      5298 |      5167 |      4987 |      4867 |      4449 |        69 |      5009 |
|              Improvement %               |      5058 |      4861 |      4784 |      4795 |      4867 |      4540 |        70 |      5009 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        35 |        82 |       127 |       174 |       202 |       219 |       221 |       107 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      5116 |
|                    Δ                     |        -4 |       -50 |       -95 |      -142 |      -170 |      -187 |      -189 |      5009 |
|              Improvement %               |        11 |        61 |        75 |        82 |        84 |        85 |        86 |      5009 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1398064 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |   1398224 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5116 |
|                    Δ                     |  -1398064 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |  -1398224 |      5009 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5009 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     14798 |     14799 |     14799 |     14799 |     14799 |     14799 |     14800 |       107 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5116 |
|                    Δ                     |    -14798 |    -14799 |    -14799 |    -14799 |    -14799 |    -14799 |    -14800 |      5009 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5009 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21147 |     21149 |     21149 |     21149 |     21149 |     21149 |     21149 |       107 |
|                  jbird                   |       693 |       693 |       693 |       693 |       693 |       693 |       693 |      5116 |
|                    Δ                     |    -20454 |    -20456 |    -20456 |    -20456 |    -20456 |    -20456 |    -20456 |      5009 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      5009 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4563 |      4564 |      4564 |      4564 |      4564 |      4564 |      4564 |       107 |
|                  jbird                   |       488 |       488 |       488 |       488 |       488 |       488 |       488 |      5116 |
|                    Δ                     |     -4075 |     -4076 |     -4076 |     -4076 |     -4076 |     -4076 |     -4076 |      5009 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      5009 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    248320 |    248381 |    248381 |    248513 |    248644 |    260702 |    260797 |       107 |
|                  jbird                   |      3370 |      3371 |      3371 |      3373 |      3373 |      3389 |      3502 |      5116 |
|                    Δ                     |   -244950 |   -245010 |   -245010 |   -245140 |   -245271 |   -257313 |   -257295 |      5009 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      5009 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |      6349 |       107 |
|                  jbird                   |       693 |       693 |       693 |       693 |       693 |       693 |       693 |      5116 |
|                    Δ                     |     -5656 |     -5656 |     -5656 |     -5656 |     -5656 |     -5656 |     -5656 |      5009 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      5009 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2322 |      2417 |      2441 |      2466 |      2484 |      2626 |      2854 |       409 |
|                  jbird                   |        73 |        79 |        82 |        84 |        86 |        94 |      6777 |     11706 |
|                    Δ                     |     -2249 |     -2338 |     -2359 |     -2382 |     -2398 |     -2532 |      3923 |     11297 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        96 |      -137 |     11297 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2323 |      2417 |      2443 |      2466 |      2486 |      2632 |      2857 |       409 |
|                  jbird                   |        74 |        80 |        83 |        85 |        88 |        96 |       154 |     11706 |
|                    Δ                     |     -2249 |     -2337 |     -2360 |     -2381 |     -2398 |     -2536 |     -2703 |     11297 |
|              Improvement %               |        97 |        97 |        97 |        97 |        96 |        96 |        95 |     11297 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       431 |       414 |       410 |       406 |       403 |       381 |       350 |       409 |
|                  jbird                   |     13714 |     12711 |     12271 |     11935 |     11639 |     10671 |       148 |     11706 |
|                    Δ                     |     13283 |     12297 |     11861 |     11529 |     11236 |     10290 |      -202 |     11297 |
|              Improvement %               |      3082 |      2970 |      2893 |      2840 |      2788 |      2701 |       -58 |     11297 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        78 |       120 |       167 |       194 |       210 |       212 |       409 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     11706 |
|                    Δ                     |        -1 |       -46 |       -88 |      -135 |      -162 |      -178 |      -180 |     11297 |
|              Improvement %               |         3 |        59 |        73 |        81 |        84 |        85 |        85 |     11297 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       409 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |     11297 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11297 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       409 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |     11297 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11297 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       409 |
|                  jbird                   |       673 |       673 |       673 |       673 |       673 |       673 |       673 |     11706 |
|                    Δ                     |     -4668 |     -4670 |     -4670 |     -4670 |     -4670 |     -4670 |     -4670 |     11297 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |     11297 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       409 |
|                  jbird                   |       325 |       325 |       325 |       325 |       325 |       325 |       325 |     11706 |
|                    Δ                     |      -827 |      -828 |      -828 |      -828 |      -828 |      -828 |      -831 |     11297 |
|              Improvement %               |        72 |        72 |        72 |        72 |        72 |        72 |        72 |     11297 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     64051 |     64094 |     64127 |     64160 |     64258 |     67214 |     67214 |       409 |
|                  jbird                   |      1849 |      1849 |      1850 |      1850 |      1850 |      1865 |      1931 |     11706 |
|                    Δ                     |    -62202 |    -62245 |    -62277 |    -62310 |    -62408 |    -65349 |    -65283 |     11297 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     11297 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       409 |
|                  jbird                   |       673 |       673 |       673 |       673 |       673 |       673 |       673 |     11706 |
|                    Δ                     |      -922 |      -922 |      -922 |      -922 |      -922 |      -922 |      -922 |     11297 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |     11297 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2256 |      2345 |      2382 |      2417 |      2449 |      2593 |      2612 |       419 |
|                  jbird                   |        84 |        90 |        91 |        92 |        95 |       104 |       137 |     10549 |
|                    Δ                     |     -2172 |     -2255 |     -2291 |     -2325 |     -2354 |     -2489 |     -2475 |     10130 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        95 |     10130 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2258 |      2347 |      2384 |      2415 |      2451 |      2597 |      2619 |       419 |
|                  jbird                   |        85 |        92 |        93 |        94 |        97 |       106 |       129 |     10549 |
|                    Δ                     |     -2173 |     -2255 |     -2291 |     -2321 |     -2354 |     -2491 |     -2490 |     10130 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        95 |     10130 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       443 |       427 |       420 |       414 |       408 |       386 |       383 |       419 |
|                  jbird                   |     11946 |     11127 |     10991 |     10847 |     10487 |      9647 |      7277 |     10549 |
|                    Δ                     |     11503 |     10700 |     10571 |     10433 |     10079 |      9261 |      6894 |     10130 |
|              Improvement %               |      2597 |      2506 |      2517 |      2520 |      2470 |      2399 |      1800 |     10130 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        32 |        79 |       125 |       171 |       198 |       214 |       217 |       419 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     10549 |
|                    Δ                     |        -1 |       -47 |       -93 |      -139 |      -166 |      -182 |      -185 |     10130 |
|              Improvement %               |         3 |        59 |        74 |        81 |        84 |        85 |        85 |     10130 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    354736 |    354815 |    354815 |    354815 |    354815 |    354815 |    358832 |       419 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10549 |
|                    Δ                     |   -354736 |   -354815 |   -354815 |   -354815 |   -354815 |   -354815 |   -358832 |     10130 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10130 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3746 |      3747 |      3747 |      3747 |      3747 |      3747 |      3748 |       419 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10549 |
|                    Δ                     |     -3746 |     -3747 |     -3747 |     -3747 |     -3747 |     -3747 |     -3748 |     10130 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10130 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      5341 |      5343 |      5343 |      5343 |      5343 |      5343 |      5343 |       419 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     10549 |
|                    Δ                     |     -4671 |     -4673 |     -4673 |     -4673 |     -4673 |     -4673 |     -4673 |     10130 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |     10130 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1152 |      1153 |      1153 |      1153 |      1153 |      1153 |      1156 |       419 |
|                  jbird                   |       324 |       324 |       324 |       324 |       324 |       324 |       324 |     10549 |
|                    Δ                     |      -828 |      -829 |      -829 |      -829 |      -829 |      -829 |      -832 |     10130 |
|              Improvement %               |        72 |        72 |        72 |        72 |        72 |        72 |        72 |     10130 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     62912 |     62980 |     62980 |     63013 |     63078 |     66060 |     66112 |       419 |
|                  jbird                   |      1958 |      1959 |      1959 |      1959 |      1960 |      1974 |      2033 |     10549 |
|                    Δ                     |    -60954 |    -61021 |    -61021 |    -61054 |    -61118 |    -64086 |    -64079 |     10130 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |     10130 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |      1595 |       419 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     10549 |
|                    Δ                     |      -925 |      -925 |      -925 |      -925 |      -925 |      -925 |      -925 |     10130 |
|              Improvement %               |        58 |        58 |        58 |        58 |        58 |        58 |        58 |     10130 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4434 |      4588 |      4645 |      4706 |      4755 |      5243 |      5769 |       214 |
|                  jbird                   |        92 |        98 |        99 |       100 |       101 |       118 |       186 |      9772 |
|                    Δ                     |     -4342 |     -4490 |     -4546 |     -4606 |     -4654 |     -5125 |     -5583 |      9558 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |      9558 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4441 |      4583 |      4641 |      4706 |      4755 |      5235 |      5770 |       214 |
|                  jbird                   |        93 |       100 |       101 |       102 |       103 |       114 |       189 |      9772 |
|                    Δ                     |     -4348 |     -4483 |     -4540 |     -4604 |     -4652 |     -5121 |     -5581 |      9558 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |      9558 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       226 |       218 |       215 |       213 |       210 |       191 |       173 |       214 |
|                  jbird                   |     10889 |     10167 |     10079 |      9999 |      9903 |      8495 |      5388 |      9772 |
|                    Δ                     |     10663 |      9949 |      9864 |      9786 |      9693 |      8304 |      5215 |      9558 |
|              Improvement %               |      4718 |      4564 |      4588 |      4594 |      4616 |      4348 |      3014 |      9558 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        80 |       127 |       173 |       201 |       218 |       218 |       214 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      9772 |
|                    Δ                     |        -2 |       -48 |       -95 |      -141 |      -169 |      -186 |      -186 |      9558 |
|              Improvement %               |         6 |        60 |        75 |        82 |        84 |        85 |        85 |      9558 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       214 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9772 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      9558 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9558 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       214 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9772 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      9558 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9558 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       214 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      9772 |
|                    Δ                     |     -9928 |     -9930 |     -9930 |     -9930 |     -9930 |     -9930 |     -9930 |      9558 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      9558 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       214 |
|                  jbird                   |       445 |       445 |       445 |       445 |       445 |       445 |       445 |      9772 |
|                    Δ                     |     -1844 |     -1844 |     -1844 |     -1844 |     -1844 |     -1844 |     -1844 |      9558 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      9558 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    123443 |    123535 |    123535 |    123601 |    123666 |    129747 |    129747 |       214 |
|                  jbird                   |      2243 |      2245 |      2245 |      2245 |      2245 |      2261 |      2508 |      9772 |
|                    Δ                     |   -121200 |   -121290 |   -121290 |   -121356 |   -121421 |   -127486 |   -127239 |      9558 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |      9558 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       214 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      9772 |
|                    Δ                     |     -2498 |     -2498 |     -2498 |     -2498 |     -2498 |     -2498 |     -2498 |      9558 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        79 |      9558 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4485 |      4633 |      4714 |      4784 |      4878 |      5153 |      5337 |       212 |
|                  jbird                   |       113 |       122 |       123 |       124 |       126 |       146 |       163 |      7907 |
|                    Δ                     |     -4372 |     -4511 |     -4591 |     -4660 |     -4752 |     -5007 |     -5174 |      7695 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      7695 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4490 |      4633 |      4714 |      4784 |      4878 |      5145 |      5345 |       212 |
|                  jbird                   |       115 |       123 |       125 |       126 |       128 |       140 |       158 |      7907 |
|                    Δ                     |     -4375 |     -4510 |     -4589 |     -4658 |     -4750 |     -5005 |     -5187 |      7695 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      7695 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       223 |       216 |       212 |       209 |       205 |       194 |       187 |       212 |
|                  jbird                   |      8820 |      8223 |      8107 |      8043 |      7947 |      6879 |      6137 |      7907 |
|                    Δ                     |      8597 |      8007 |      7895 |      7834 |      7742 |      6685 |      5950 |      7695 |
|              Improvement %               |      3855 |      3707 |      3724 |      3748 |      3777 |      3446 |      3182 |      7695 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        78 |       124 |       171 |       200 |       216 |       219 |       212 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7907 |
|                    Δ                     |        -2 |       -46 |       -92 |      -139 |      -168 |      -184 |      -187 |      7695 |
|              Improvement %               |         6 |        59 |        74 |        81 |        84 |        85 |        85 |      7695 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    702512 |    702672 |    702672 |    702672 |    702672 |    702672 |    702672 |       212 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7907 |
|                    Δ                     |   -702512 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |   -702672 |      7695 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7695 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7430 |      7431 |      7431 |      7431 |      7431 |      7431 |      7432 |       212 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7907 |
|                    Δ                     |     -7430 |     -7431 |     -7431 |     -7431 |     -7431 |     -7431 |     -7432 |      7695 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7695 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     10610 |     10612 |     10612 |     10612 |     10612 |     10612 |     10612 |       212 |
|                  jbird                   |       679 |       679 |       679 |       679 |       679 |       679 |       679 |      7907 |
|                    Δ                     |     -9931 |     -9933 |     -9933 |     -9933 |     -9933 |     -9933 |     -9933 |      7695 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |      7695 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |      2289 |       212 |
|                  jbird                   |       444 |       444 |       444 |       444 |       444 |       444 |       444 |      7907 |
|                    Δ                     |     -1845 |     -1845 |     -1845 |     -1845 |     -1845 |     -1845 |     -1845 |      7695 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      7695 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    124163 |    124256 |    124256 |    124322 |    124387 |    130449 |    130449 |       212 |
|                  jbird                   |      2440 |      2441 |      2441 |      2441 |      2441 |      2458 |      2542 |      7907 |
|                    Δ                     |   -121723 |   -121815 |   -121815 |   -121881 |   -121946 |   -127991 |   -127907 |      7695 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |      7695 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |      3180 |       212 |
|                  jbird                   |       679 |       679 |       679 |       679 |       679 |       679 |       679 |      7907 |
|                    Δ                     |     -2501 |     -2501 |     -2501 |     -2501 |     -2501 |     -2501 |     -2501 |      7695 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        79 |      7695 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     46499 |     46924 |     46989 |     47055 |     47251 |     47754 |     47754 |        22 |
|                  jbird                   |       361 |       383 |       390 |       393 |       398 |       418 |       466 |      2553 |
|                    Δ                     |    -46138 |    -46541 |    -46599 |    -46662 |    -46853 |    -47336 |    -47288 |      2531 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      2531 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     46480 |     46891 |     46957 |     47022 |     47219 |     47741 |     47741 |        22 |
|                  jbird                   |       362 |       385 |       391 |       395 |       400 |       412 |       469 |      2553 |
|                    Δ                     |    -46118 |    -46506 |    -46566 |    -46627 |    -46819 |    -47329 |    -47272 |      2531 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      2531 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        21 |        21 |        21 |        21 |        21 |        21 |        22 |
|                  jbird                   |      2772 |      2609 |      2567 |      2543 |      2515 |      2393 |      2148 |      2553 |
|                    Δ                     |      2750 |      2588 |      2546 |      2522 |      2494 |      2372 |      2127 |      2531 |
|              Improvement %               |     12500 |     12324 |     12124 |     12010 |     11876 |     11295 |     10129 |      2531 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        58 |       102 |       145 |       197 |       223 |       240 |       240 |        22 |
|                  jbird                   |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      2553 |
|                    Δ                     |       -27 |       -69 |      -112 |      -164 |      -190 |      -207 |      -207 |      2531 |
|              Improvement %               |        47 |        68 |        77 |        83 |        85 |        86 |        86 |      2531 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2553 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |      2531 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2531 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2553 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |      2531 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2531 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    105437 |    105439 |    105439 |    105439 |    105439 |    105439 |    105439 |        22 |
|                  jbird                   |       695 |       695 |       695 |       695 |       695 |       695 |       695 |      2553 |
|                    Δ                     |   -104742 |   -104744 |   -104744 |   -104744 |   -104744 |   -104744 |   -104744 |      2531 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      2531 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     22692 |     22693 |     22693 |     22693 |     22693 |     22693 |     22693 |        22 |
|                  jbird                   |      1186 |      1186 |      1186 |      1186 |      1186 |      1186 |      1186 |      2553 |
|                    Δ                     |    -21506 |    -21507 |    -21507 |    -21507 |    -21507 |    -21507 |    -21507 |      2531 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      2531 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   1247368 |   1247805 |   1247805 |   1248242 |   1248242 |   1248242 |   1248242 |        22 |
|                  jbird                   |      8611 |      8618 |      8618 |      8618 |      8618 |      8634 |      9045 |      2553 |
|                    Δ                     |  -1238757 |  -1239187 |  -1239187 |  -1239624 |  -1239624 |  -1239608 |  -1239197 |      2531 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      2531 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     31695 |     31695 |     31695 |     31695 |     31695 |     31695 |     31695 |        22 |
|                  jbird                   |       695 |       695 |       695 |       695 |       695 |       695 |       695 |      2553 |
|                    Δ                     |    -31000 |    -31000 |    -31000 |    -31000 |    -31000 |    -31000 |    -31000 |      2531 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |      2531 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45950 |     46203 |     46793 |     47317 |     47841 |     49796 |     49796 |        22 |
|                  jbird                   |       602 |       618 |       637 |       649 |       654 |       675 |       721 |      1567 |
|                    Δ                     |    -45348 |    -45585 |    -46156 |    -46668 |    -47187 |    -49121 |    -49075 |      1545 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      1545 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     45935 |     46170 |     46760 |     47284 |     47809 |     49790 |     49790 |        22 |
|                  jbird                   |       604 |       620 |       639 |       650 |       655 |       670 |       725 |      1567 |
|                    Δ                     |    -45331 |    -45550 |    -46121 |    -46634 |    -47154 |    -49120 |    -49065 |      1545 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      1545 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        22 |        22 |        21 |        21 |        21 |        20 |        20 |        22 |
|                  jbird                   |      1661 |      1618 |      1570 |      1543 |      1529 |      1482 |      1386 |      1567 |
|                    Δ                     |      1639 |      1596 |      1549 |      1522 |      1508 |      1462 |      1366 |      1545 |
|              Improvement %               |      7450 |      7255 |      7376 |      7248 |      7181 |      7310 |      6830 |      1545 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        58 |       102 |       145 |       197 |       223 |       240 |       240 |        22 |
|                  jbird                   |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1567 |
|                    Δ                     |       -27 |       -69 |      -112 |      -164 |      -190 |      -207 |      -207 |      1545 |
|              Improvement %               |        47 |        68 |        77 |        83 |        85 |        86 |        86 |      1545 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   6962480 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |   6962640 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1567 |
|                    Δ                     |  -6962480 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |  -6962640 |      1545 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1545 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     73742 |     73744 |     73744 |     73744 |     73744 |     73744 |     73744 |        22 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1567 |
|                    Δ                     |    -73742 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |    -73744 |      1545 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1545 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    105437 |    105439 |    105439 |    105439 |    105439 |    105439 |    105439 |        22 |
|                  jbird                   |       687 |       687 |       687 |       687 |       687 |       687 |       687 |      1567 |
|                    Δ                     |   -104750 |   -104752 |   -104752 |   -104752 |   -104752 |   -104752 |   -104752 |      1545 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      1545 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     22692 |     22693 |     22693 |     22693 |     22693 |     22693 |     22693 |        22 |
|                  jbird                   |      1183 |      1183 |      1183 |      1183 |      1183 |      1183 |      1183 |      1567 |
|                    Δ                     |    -21509 |    -21510 |    -21510 |    -21510 |    -21510 |    -21510 |    -21510 |      1545 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      1545 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1247 |      1248 |      1248 |      1248 |      1248 |      1248 |      1248 |        22 |
|                  jbird                   |        10 |        10 |        10 |        10 |        10 |        10 |        11 |      1567 |
|                    Δ                     |     -1237 |     -1238 |     -1238 |     -1238 |     -1238 |     -1238 |     -1237 |      1545 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      1545 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     31695 |     31695 |     31695 |     31695 |     31695 |     31695 |     31695 |        22 |
|                  jbird                   |       687 |       687 |       687 |       687 |       687 |       687 |       687 |      1567 |
|                    Δ                     |    -31008 |    -31008 |    -31008 |    -31008 |    -31008 |    -31008 |    -31008 |      1545 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |      1545 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       539 |       577 |       585 |       598 |       606 |       633 |       708 |      1693 |
|                  jbird                   |        52 |        57 |        58 |        59 |        61 |        67 |        93 |     16314 |
|                    Δ                     |      -487 |      -520 |      -527 |      -539 |      -545 |      -566 |      -615 |     14621 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        87 |     14621 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       540 |       579 |       586 |       599 |       607 |       634 |       702 |      1693 |
|                  jbird                   |        53 |        58 |        59 |        61 |        63 |        70 |        88 |     16314 |
|                    Δ                     |      -487 |      -521 |      -527 |      -538 |      -544 |      -564 |      -614 |     14621 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        87 |     14621 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1857 |      1733 |      1711 |      1673 |      1651 |      1581 |      1412 |      1693 |
|                  jbird                   |     19277 |     17647 |     17375 |     16911 |     16311 |     14871 |     10806 |     16314 |
|                    Δ                     |     17420 |     15914 |     15664 |     15238 |     14660 |     13290 |      9394 |     14621 |
|              Improvement %               |       938 |       918 |       915 |       911 |       888 |       841 |       665 |     14621 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        78 |       130 |       178 |       208 |       226 |       229 |      1693 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16314 |
|                    Δ                     |         0 |       -46 |       -98 |      -146 |      -176 |      -194 |      -197 |     14621 |
|              Improvement %               |         0 |        59 |        75 |        82 |        85 |        86 |        86 |     14621 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1693 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16314 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     14621 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14621 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1693 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16314 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     14621 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14621 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1693 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     16314 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     14621 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     14621 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1693 |
|                  jbird                   |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     16314 |
|                    Δ                     |      -131 |      -131 |      -131 |      -131 |      -131 |      -131 |      -135 |     14621 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        45 |     14621 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15544 |     15581 |     15589 |     15598 |     15614 |     16351 |     16383 |      1693 |
|                  jbird                   |      1417 |      1418 |      1418 |      1418 |      1418 |      1427 |      1444 |     16314 |
|                    Δ                     |    -14127 |    -14163 |    -14171 |    -14180 |    -14196 |    -14924 |    -14939 |     14621 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |     14621 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1693 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     16314 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     14621 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     14621 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       528 |       565 |       570 |       577 |       588 |       614 |       653 |      1740 |
|                  jbird                   |        53 |        58 |        60 |        61 |        62 |        70 |        96 |     15887 |
|                    Δ                     |      -475 |      -507 |      -510 |      -516 |      -526 |      -544 |      -557 |     14147 |
|              Improvement %               |        90 |        90 |        89 |        89 |        89 |        89 |        85 |     14147 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       529 |       567 |       572 |       578 |       587 |       616 |       650 |      1740 |
|                  jbird                   |        55 |        60 |        61 |        62 |        64 |        71 |        88 |     15887 |
|                    Δ                     |      -474 |      -507 |      -511 |      -516 |      -523 |      -545 |      -562 |     14147 |
|              Improvement %               |        90 |        89 |        89 |        89 |        89 |        88 |        86 |     14147 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1896 |      1771 |      1755 |      1736 |      1702 |      1628 |      1531 |      1740 |
|                  jbird                   |     18809 |     17247 |     16703 |     16495 |     16119 |     14383 |     10467 |     15887 |
|                    Δ                     |     16913 |     15476 |     14948 |     14759 |     14417 |     12755 |      8936 |     14147 |
|              Improvement %               |       892 |       874 |       852 |       850 |       847 |       783 |       584 |     14147 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        80 |       132 |       184 |       214 |       232 |       232 |      1740 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15887 |
|                    Δ                     |         0 |       -48 |      -100 |      -152 |      -182 |      -200 |      -200 |     14147 |
|              Improvement %               |         0 |        60 |        76 |        83 |        85 |        86 |        86 |     14147 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     93744 |     93759 |     93759 |     93759 |     93759 |     93759 |     97840 |      1740 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15887 |
|                    Δ                     |    -93744 |    -93759 |    -93759 |    -93759 |    -93759 |    -93759 |    -97840 |     14147 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14147 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       981 |       981 |       981 |       981 |       981 |       981 |       983 |      1740 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15887 |
|                    Δ                     |      -981 |      -981 |      -981 |      -981 |      -981 |      -981 |      -983 |     14147 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14147 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1384 |      1384 |      1384 |      1384 |      1384 |      1384 |      1386 |      1740 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15887 |
|                    Δ                     |      -714 |      -714 |      -714 |      -714 |      -714 |      -714 |      -716 |     14147 |
|              Improvement %               |        52 |        52 |        52 |        52 |        52 |        52 |        52 |     14147 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       298 |       298 |       298 |       298 |       298 |       298 |       302 |      1740 |
|                  jbird                   |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     15887 |
|                    Δ                     |      -131 |      -131 |      -131 |      -131 |      -131 |      -131 |      -135 |     14147 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        45 |     14147 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     15609 |     15647 |     15655 |     15663 |     15679 |     16425 |     16465 |      1740 |
|                  jbird                   |      1475 |      1476 |      1476 |      1476 |      1476 |      1485 |      1502 |     15887 |
|                    Δ                     |    -14134 |    -14171 |    -14179 |    -14187 |    -14203 |    -14940 |    -14963 |     14147 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        91 |     14147 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       403 |       403 |       403 |       403 |       403 |       403 |       403 |      1740 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15887 |
|                    Δ                     |       267 |       267 |       267 |       267 |       267 |       267 |       267 |     14147 |
|              Improvement %               |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |       -66 |     14147 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2349 |      2462 |      2497 |      2544 |      2576 |      2986 |      3088 |       398 |
|                  jbird                   |        25 |        27 |        31 |        32 |        35 |        37 |        59 |     29504 |
|                    Δ                     |     -2324 |     -2435 |     -2466 |     -2512 |     -2541 |     -2949 |     -3029 |     29106 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        98 |     29106 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2356 |      2464 |      2497 |      2546 |      2576 |      2988 |      3095 |       398 |
|                  jbird                   |        27 |        29 |        33 |        34 |        37 |        39 |        59 |     29504 |
|                    Δ                     |     -2329 |     -2435 |     -2464 |     -2512 |     -2539 |     -2949 |     -3036 |     29106 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        98 |     29106 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       426 |       406 |       401 |       393 |       388 |       335 |       324 |       398 |
|                  jbird                   |     39933 |     36671 |     32175 |     31055 |     28479 |     27279 |     16890 |     29504 |
|                    Δ                     |     39507 |     36265 |     31774 |     30662 |     28091 |     26944 |     16566 |     29106 |
|              Improvement %               |      9274 |      8932 |      7924 |      7802 |      7240 |      8043 |      5113 |     29106 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        40 |        48 |        56 |        61 |        64 |        65 |       398 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     29504 |
|                    Δ                     |         0 |        -8 |       -16 |       -24 |       -29 |       -32 |       -33 |     29106 |
|              Improvement %               |         0 |        20 |        33 |        43 |        48 |        50 |        51 |     29106 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     80032 |     80063 |     80063 |     80063 |     80063 |     80063 |     84128 |       398 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29504 |
|                    Δ                     |    -80032 |    -80063 |    -80063 |    -80063 |    -80063 |    -80063 |    -84128 |     29106 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29106 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         2 |         2 |         2 |         2 |         2 |         2 |         4 |       398 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29504 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -4 |     29106 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29106 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        19 |       398 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     29504 |
|                    Δ                     |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |       -11 |     29106 |
|              Improvement %               |        53 |        53 |        53 |        53 |        53 |        53 |        58 |     29106 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       990 |       990 |       990 |       990 |       990 |       990 |       994 |       398 |
|                  jbird                   |       252 |       252 |       252 |       252 |       252 |       252 |       252 |     29504 |
|                    Δ                     |      -738 |      -738 |      -738 |      -738 |      -738 |      -738 |      -742 |     29106 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     29106 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     76386 |     76481 |     76481 |     76481 |     76481 |     81330 |     81539 |       398 |
|                  jbird                   |       788 |       788 |       788 |       788 |       788 |       788 |       896 |     29504 |
|                    Δ                     |    -75598 |    -75693 |    -75693 |    -75693 |    -75693 |    -80542 |    -80643 |     29106 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     29106 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       398 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     29504 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |     29106 |
|              Improvement %               |        47 |        47 |        47 |        47 |        47 |        47 |        47 |     29106 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     58263 |     58556 |     58720 |     59671 |     60218 |     60218 |     60218 |        17 |
|                  jbird                   |      1727 |      1763 |      1774 |      1785 |      1797 |      1938 |      2065 |       561 |
|                    Δ                     |    -56536 |    -56793 |    -56946 |    -57886 |    -58421 |    -58280 |    -58153 |       544 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |       544 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     58226 |     58524 |     58687 |     59638 |     60190 |     60190 |     60190 |        17 |
|                  jbird                   |      3461 |      3492 |      3506 |      3531 |      3555 |      4008 |      4429 |       561 |
|                    Δ                     |    -54765 |    -55032 |    -55181 |    -56107 |    -56635 |    -56182 |    -55761 |       544 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        93 |        93 |       544 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        17 |        17 |        17 |        17 |        17 |        17 |        17 |        17 |
|                  jbird                   |       579 |       567 |       564 |       561 |       556 |       516 |       484 |       561 |
|                    Δ                     |       562 |       550 |       547 |       544 |       539 |       499 |       467 |       544 |
|              Improvement %               |      3306 |      3235 |      3218 |      3200 |      3171 |      2935 |      2747 |       544 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        57 |        92 |       126 |       160 |       186 |       194 |       194 |        17 |
|                  jbird                   |        39 |        41 |        41 |        42 |        42 |        42 |        42 |       561 |
|                    Δ                     |       -18 |       -51 |       -85 |      -118 |      -144 |      -152 |      -152 |       544 |
|              Improvement %               |        32 |        55 |        67 |        74 |        77 |        78 |        78 |       544 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |   5790800 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |   5790960 |        17 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |  -5790800 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |  -5790960 |       544 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       544 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    167131 |    167133 |    167133 |    167133 |    167133 |    167133 |    167133 |        17 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |   -167131 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |   -167133 |       544 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       544 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       279 |       279 |       279 |       279 |       279 |       279 |       279 |        17 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       561 |
|                    Δ                     |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |      -223 |       544 |
|              Improvement %               |        80 |        80 |        80 |        80 |        80 |        80 |        80 |       544 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |     21182 |        17 |
|                  jbird                   |      9395 |      9560 |      9560 |      9560 |      9560 |      9568 |      9609 |       561 |
|                    Δ                     |    -11787 |    -11622 |    -11622 |    -11622 |    -11622 |    -11614 |    -11573 |       544 |
|              Improvement %               |        56 |        55 |        55 |        55 |        55 |        55 |        55 |       544 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1698 |      1699 |      1699 |      1699 |      1699 |      1699 |      1699 |        17 |
|                  jbird                   |       107 |       107 |       107 |       107 |       107 |       107 |       108 |       561 |
|                    Δ                     |     -1591 |     -1592 |     -1592 |     -1592 |     -1592 |     -1592 |     -1591 |       544 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        94 |       544 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       112 |       112 |       112 |       112 |       112 |       112 |       112 |        17 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       561 |
|                    Δ                     |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       -56 |       544 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |       544 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       133 |       142 |       146 |       149 |       151 |       169 |       186 |      6708 |
|                  jbird                   |        20 |        22 |        22 |        23 |        23 |        25 |        71 |     38643 |
|                    Δ                     |      -113 |      -120 |      -124 |      -126 |      -128 |      -144 |      -115 |     31935 |
|              Improvement %               |        85 |        85 |        85 |        85 |        85 |        85 |        62 |     31935 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       135 |       143 |       148 |       150 |       153 |       164 |       188 |      6708 |
|                  jbird                   |        22 |        24 |        24 |        25 |        25 |        28 |        65 |     38643 |
|                    Δ                     |      -113 |      -119 |      -124 |      -125 |      -128 |      -136 |      -123 |     31935 |
|              Improvement %               |        84 |        83 |        84 |        83 |        84 |        83 |        65 |     31935 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      7493 |      7059 |      6851 |      6731 |      6619 |      5915 |      5372 |      6708 |
|                  jbird                   |     48881 |     45375 |     44959 |     43103 |     42655 |     39935 |     14176 |     38643 |
|                    Δ                     |     41388 |     38316 |     38108 |     36372 |     36036 |     34020 |      8804 |     31935 |
|              Improvement %               |       552 |       543 |       556 |       540 |       544 |       575 |       164 |     31935 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        44 |        56 |        68 |        76 |        80 |        80 |      6708 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     38643 |
|                    Δ                     |         0 |       -12 |       -24 |       -36 |       -44 |       -48 |       -48 |     31935 |
|              Improvement %               |         0 |        27 |        43 |        53 |        58 |        60 |        60 |     31935 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      4864 |      4867 |      4867 |      4867 |      4867 |      4867 |      8960 |      6708 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38643 |
|                    Δ                     |     -4864 |     -4867 |     -4867 |     -4867 |     -4867 |     -4867 |     -8960 |     31935 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31935 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       152 |       152 |       152 |       152 |       152 |       152 |       155 |      6708 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38643 |
|                    Δ                     |      -152 |      -152 |      -152 |      -152 |      -152 |      -152 |      -155 |     31935 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31935 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       456 |       456 |       456 |       456 |       456 |       456 |       459 |      6708 |
|                  jbird                   |       178 |       178 |       178 |       178 |       178 |       178 |       178 |     38643 |
|                    Δ                     |      -278 |      -278 |      -278 |      -278 |      -278 |      -278 |      -281 |     31935 |
|              Improvement %               |        61 |        61 |        61 |        61 |        61 |        61 |        61 |     31935 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        64 |        64 |        64 |        64 |        64 |        64 |        68 |      6708 |
|                  jbird                   |        96 |        96 |        96 |        96 |        96 |        96 |        96 |     38643 |
|                    Δ                     |        32 |        32 |        32 |        32 |        32 |        32 |        28 |     31935 |
|              Improvement %               |       -50 |       -50 |       -50 |       -50 |       -50 |       -50 |       -41 |     31935 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3049 |      3049 |      3052 |      3058 |      3060 |      3156 |      3178 |      6708 |
|                  jbird                   |       548 |       548 |       548 |       548 |       548 |       560 |       582 |     38643 |
|                    Δ                     |     -2501 |     -2501 |     -2504 |     -2510 |     -2512 |     -2596 |     -2596 |     31935 |
|              Improvement %               |        82 |        82 |        82 |        82 |        82 |        82 |        82 |     31935 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       304 |       304 |       304 |       304 |       304 |       304 |       304 |      6708 |
|                  jbird                   |       178 |       178 |       178 |       178 |       178 |       178 |       178 |     38643 |
|                    Δ                     |      -126 |      -126 |      -126 |      -126 |      -126 |      -126 |      -126 |     31935 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |     31935 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1504 |      1630 |      1662 |      1690 |      1720 |      1894 |      2085 |       600 |
|                  jbird                   |        23 |        25 |        26 |        27 |        28 |        29 |        64 |     33833 |
|                    Δ                     |     -1481 |     -1605 |     -1636 |     -1663 |     -1692 |     -1865 |     -2021 |     33233 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |     33233 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1505 |      1629 |      1664 |      1692 |      1720 |      1896 |      2090 |       600 |
|                  jbird                   |        24 |        27 |        28 |        29 |        29 |        32 |        65 |     33833 |
|                    Δ                     |     -1481 |     -1602 |     -1636 |     -1663 |     -1691 |     -1864 |     -2025 |     33233 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        97 |     33233 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       665 |       614 |       602 |       592 |       582 |       524 |       480 |       600 |
|                  jbird                   |     43796 |     39295 |     38303 |     36991 |     36095 |     34303 |     15707 |     33833 |
|                    Δ                     |     43131 |     38681 |     37701 |     36399 |     35513 |     33779 |     15227 |     33233 |
|              Improvement %               |      6486 |      6300 |      6263 |      6148 |      6102 |      6446 |      3172 |     33233 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        45 |        58 |        71 |        79 |        84 |        84 |       600 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     33833 |
|                    Δ                     |         0 |       -14 |       -27 |       -40 |       -48 |       -53 |       -53 |     33233 |
|              Improvement %               |         0 |        31 |        47 |        56 |        61 |        63 |        63 |     33233 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     71232 |     71295 |     71295 |     71295 |     71295 |     71295 |     75328 |       600 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33833 |
|                    Δ                     |    -71232 |    -71295 |    -71295 |    -71295 |    -71295 |    -71295 |    -75328 |     33233 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33233 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       802 |       802 |       802 |       802 |       802 |       802 |       804 |       600 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33833 |
|                    Δ                     |      -802 |      -802 |      -802 |      -802 |      -802 |      -802 |      -804 |     33233 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33233 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       816 |       816 |       816 |       816 |       816 |       816 |       818 |       600 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33833 |
|                    Δ                     |      -808 |      -808 |      -808 |      -808 |      -808 |      -808 |      -810 |     33233 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     33233 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       575 |       575 |       575 |       575 |       575 |       575 |       579 |       600 |
|                  jbird                   |       149 |       149 |       149 |       149 |       149 |       149 |       149 |     33833 |
|                    Δ                     |      -426 |      -426 |      -426 |      -426 |      -426 |      -426 |      -430 |     33233 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |     33233 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     48944 |     48988 |     48988 |     48988 |     49021 |     51839 |     52032 |       600 |
|                  jbird                   |       691 |       691 |       691 |       691 |       691 |       691 |       755 |     33833 |
|                    Δ                     |    -48253 |    -48297 |    -48297 |    -48297 |    -48330 |    -51148 |    -51277 |     33233 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     33233 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       600 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33833 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |     33233 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |     33233 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       984 |      1048 |      1062 |      1079 |      1090 |      1183 |      1195 |       937 |
|                  jbird                   |        16 |        18 |        18 |        18 |        19 |        19 |        62 |     47141 |
|                    Δ                     |      -968 |     -1030 |     -1044 |     -1061 |     -1071 |     -1164 |     -1133 |     46204 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        95 |     46204 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       986 |      1050 |      1063 |      1079 |      1090 |      1182 |      1202 |       937 |
|                  jbird                   |        18 |        19 |        20 |        20 |        20 |        21 |        55 |     47141 |
|                    Δ                     |      -968 |     -1031 |     -1043 |     -1059 |     -1070 |     -1161 |     -1147 |     46204 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        95 |     46204 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      1016 |       955 |       943 |       927 |       918 |       846 |       837 |       937 |
|                  jbird                   |     61069 |     56767 |     54943 |     54303 |     53823 |     51519 |     16227 |     47141 |
|                    Δ                     |     60053 |     55812 |     54000 |     53376 |     52905 |     50673 |     15390 |     46204 |
|              Improvement %               |      5911 |      5844 |      5726 |      5758 |      5763 |      5990 |      1839 |     46204 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |        60 |        90 |       121 |       138 |       149 |       149 |       937 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     47141 |
|                    Δ                     |         0 |       -29 |       -59 |       -90 |      -107 |      -118 |      -118 |     46204 |
|              Improvement %               |         0 |        48 |        66 |        74 |        78 |        79 |        79 |     46204 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     88992 |     89023 |     89023 |     89023 |     89023 |     89023 |     93088 |       937 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47141 |
|                    Δ                     |    -88992 |    -89023 |    -89023 |    -89023 |    -89023 |    -89023 |    -93088 |     46204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     46204 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2088 |      2089 |      2089 |      2089 |      2089 |      2089 |      2090 |       937 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47141 |
|                    Δ                     |     -2088 |     -2089 |     -2089 |     -2089 |     -2089 |     -2089 |     -2090 |     46204 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     46204 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2681 |      2681 |      2681 |      2681 |      2681 |      2681 |      2683 |       937 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     47141 |
|                    Δ                     |     -2673 |     -2673 |     -2673 |     -2673 |     -2673 |     -2673 |     -2675 |     46204 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     46204 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       368 |       368 |       368 |       368 |       368 |       368 |       372 |       937 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     47141 |
|                    Δ                     |      -289 |      -289 |      -289 |      -289 |      -289 |      -289 |      -293 |     46204 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     46204 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     29638 |     29655 |     29655 |     29671 |     29688 |     31293 |     31383 |       937 |
|                  jbird                   |       538 |       538 |       538 |       538 |       538 |       538 |       574 |     47141 |
|                    Δ                     |    -29100 |    -29117 |    -29117 |    -29133 |    -29150 |    -30755 |    -30809 |     46204 |
|              Improvement %               |        98 |        98 |        98 |        98 |        98 |        98 |        98 |     46204 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       593 |       593 |       593 |       593 |       593 |       593 |       593 |       937 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     47141 |
|                    Δ                     |      -585 |      -585 |      -585 |      -585 |      -585 |      -585 |      -585 |     46204 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |     46204 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     87792 |     95807 |     97599 |     99391 |    101887 |    121023 |    151208 |      9866 |
|                  jbird                   |      7083 |      7711 |      7795 |      7959 |      8167 |      8799 |     92750 |     90147 |
|                    Δ                     |    -80709 |    -88096 |    -89804 |    -91432 |    -93720 |   -112224 |    -58458 |     80281 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        93 |        39 |     80281 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     89291 |     97343 |     99263 |    101055 |    103615 |    118719 |    144959 |      9866 |
|                  jbird                   |      8583 |      9335 |      9423 |      9591 |      9879 |     10879 |     63666 |     90147 |
|                    Δ                     |    -80708 |    -88008 |    -89840 |    -91464 |    -93736 |   -107840 |    -81293 |     80281 |
|              Improvement %               |        90 |        90 |        91 |        91 |        90 |        91 |        56 |     80281 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        11 |        10 |        10 |        10 |        10 |         8 |         7 |      9866 |
|                  jbird                   |       141 |       130 |       128 |       126 |       122 |       114 |        11 |     90147 |
|                    Δ                     |       130 |       120 |       118 |       116 |       112 |       106 |         4 |     80281 |
|              Improvement %               |      1182 |      1200 |      1180 |      1160 |      1120 |      1325 |        57 |     80281 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        31 |       184 |       347 |       510 |       605 |       654 |       664 |      9866 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     90147 |
|                    Δ                     |         0 |      -153 |      -316 |      -479 |      -574 |      -623 |      -633 |     80281 |
|              Improvement %               |         0 |        83 |        91 |        94 |        95 |        95 |        95 |     80281 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |     57648 |     57663 |     57663 |     57663 |     57663 |     57663 |     61744 |      9866 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90147 |
|                    Δ                     |    -57648 |    -57663 |    -57663 |    -57663 |    -57663 |    -57663 |    -61744 |     80281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80281 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        80 |        80 |        80 |        80 |        80 |        80 |        83 |      9866 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90147 |
|                    Δ                     |       -80 |       -80 |       -80 |       -80 |       -80 |       -80 |       -83 |     80281 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80281 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        88 |        88 |        88 |        88 |        88 |        88 |        91 |      9866 |
|                  jbird                   |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     90147 |
|                    Δ                     |        -7 |        -7 |        -7 |        -7 |        -7 |        -7 |       -10 |     80281 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |        11 |     80281 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        73 |        73 |        73 |        73 |        73 |        73 |        77 |      9866 |
|                  jbird                   |        72 |        72 |        72 |        72 |        72 |        72 |        72 |     90147 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -5 |     80281 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         6 |     80281 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      2497 |      2515 |      2521 |      2529 |      2544 |      2681 |      2737 |      9866 |
|                  jbird                   |       193 |       193 |       193 |       193 |       193 |       194 |       252 |     90147 |
|                    Δ                     |     -2304 |     -2322 |     -2328 |     -2336 |     -2351 |     -2487 |     -2485 |     80281 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        93 |        91 |     80281 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |         8 |         8 |         8 |         8 |         8 |         8 |         8 |      9866 |
|                  jbird                   |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     90147 |
|                    Δ                     |        73 |        73 |        73 |        73 |        73 |        73 |        73 |     80281 |
|              Improvement %               |      -912 |      -912 |      -912 |      -912 |      -912 |      -912 |      -912 |     80281 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8437 |      8749 |      8806 |      8880 |      8946 |      9241 |      9491 |       114 |
|                  jbird                   |       321 |       330 |       336 |       344 |       350 |       375 |       474 |      2925 |
|                    Δ                     |     -8116 |     -8419 |     -8470 |     -8536 |     -8596 |     -8866 |     -9017 |      2811 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        95 |      2811 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      8444 |      8749 |      8798 |      8880 |      8946 |      9249 |      9494 |       114 |
|                  jbird                   |       721 |       746 |       755 |       765 |       776 |       812 |      1037 |      2925 |
|                    Δ                     |     -7723 |     -8003 |     -8043 |     -8115 |     -8170 |     -8437 |     -8457 |      2811 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        89 |      2811 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       119 |       114 |       114 |       113 |       112 |       108 |       105 |       114 |
|                  jbird                   |      3113 |      3033 |      2973 |      2911 |      2861 |      2667 |      2108 |      2925 |
|                    Δ                     |      2994 |      2919 |      2859 |      2798 |      2749 |      2559 |      2003 |      2811 |
|              Improvement %               |      2516 |      2561 |      2508 |      2476 |      2454 |      2369 |      1908 |      2811 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |        33 |        58 |        80 |       105 |       119 |       127 |       128 |       114 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2925 |
|                    Δ                     |         0 |       -24 |       -46 |       -71 |       -85 |       -93 |       -94 |      2811 |
|              Improvement %               |         0 |        41 |        58 |        68 |        71 |        73 |        73 |      2811 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |    669235 |    669363 |    669363 |    669363 |    669363 |    669363 |    669363 |       114 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2925 |
|                    Δ                     |   -669235 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |   -669363 |      2811 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2811 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      6133 |      6134 |      6134 |      6134 |      6134 |      6134 |      6134 |       114 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2925 |
|                    Δ                     |     -6133 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |     -6134 |      2811 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2811 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      9774 |      9775 |      9775 |      9775 |      9775 |      9775 |      9775 |       114 |
|                  jbird                   |      2705 |      2743 |      2743 |      2743 |      2743 |      2747 |      2770 |      2925 |
|                    Δ                     |     -7069 |     -7032 |     -7032 |     -7032 |     -7032 |     -7028 |     -7005 |      2811 |
|              Improvement %               |        72 |        72 |        72 |        72 |        72 |        72 |        72 |      2811 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |      3160 |       114 |
|                  jbird                   |      1710 |      1719 |      1719 |      1719 |      1719 |      1720 |      1732 |      2925 |
|                    Δ                     |     -1450 |     -1441 |     -1441 |     -1441 |     -1441 |     -1440 |     -1428 |      2811 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        45 |      2811 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |       209 |       209 |       209 |       210 |       210 |       215 |       218 |       114 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2925 |
|                    Δ                     |      -198 |      -198 |      -198 |      -199 |      -199 |      -204 |      -207 |      2811 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      2811 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                swiftyjson                |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |      3641 |       114 |
|                  jbird                   |      2705 |      2743 |      2743 |      2743 |      2743 |      2747 |      2770 |      2925 |
|                    Δ                     |      -936 |      -898 |      -898 |      -898 |      -898 |      -894 |      -871 |      2811 |
|              Improvement %               |        26 |        25 |        25 |        25 |        25 |        25 |        24 |      2811 |

<p>
</details>

