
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
|                  freddy                  |      3053 |      3312 |      3373 |      3400 |      3494 |      4538 |      4833 |       295 |
|                  jbird                   |       125 |       134 |       135 |       137 |       141 |       171 |      4181 |      7088 |
|                    Δ                     |     -2928 |     -3178 |     -3238 |     -3263 |     -3353 |     -4367 |      -652 |      6793 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        13 |      6793 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3054 |      3310 |      3375 |      3402 |      3473 |      4547 |      4836 |       295 |
|                  jbird                   |       126 |       136 |       137 |       139 |       143 |       173 |       275 |      7088 |
|                    Δ                     |     -2928 |     -3174 |     -3238 |     -3263 |     -3330 |     -4374 |     -4561 |      6793 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        94 |      6793 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       328 |       302 |       297 |       294 |       286 |       221 |       207 |       295 |
|                  jbird                   |      8019 |      7471 |      7391 |      7287 |      7107 |      5847 |       239 |      7088 |
|                    Δ                     |      7691 |      7169 |      7094 |      6993 |      6821 |      5626 |        32 |      6793 |
|              Improvement %               |      2345 |      2374 |      2389 |      2379 |      2385 |      2546 |        15 |      6793 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       295 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7088 |
|                    Δ                     |        -3 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      6793 |
|              Improvement %               |         9 |         6 |         6 |         6 |         6 |         6 |         6 |      6793 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       295 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6793 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6793 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       295 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7088 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6793 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6793 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |       295 |
|                  jbird                   |       699 |       699 |       699 |       699 |       699 |       699 |       699 |      7088 |
|                    Δ                     |     -9837 |     -9837 |     -9837 |     -9837 |     -9837 |     -9837 |     -9837 |      6793 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      6793 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       295 |
|                  jbird                   |       490 |       490 |       490 |       490 |       490 |       490 |       490 |      7088 |
|                    Δ                     |     -2028 |     -2028 |     -2028 |     -2028 |     -2028 |     -2028 |     -2028 |      6793 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      6793 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     65586 |     65602 |     65602 |     65634 |     65634 |     65929 |     66129 |       295 |
|                  jbird                   |      3020 |      3021 |      3021 |      3021 |      3021 |      3039 |      3255 |      7088 |
|                    Δ                     |    -62566 |    -62581 |    -62581 |    -62613 |    -62613 |    -62890 |    -62874 |      6793 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      6793 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |       295 |
|                  jbird                   |       699 |       699 |       699 |       699 |       699 |       699 |       699 |      7088 |
|                    Δ                     |     -9837 |     -9837 |     -9837 |     -9837 |     -9837 |     -9837 |     -9837 |      6793 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      6793 |

<p>
</details>

### Parse (1mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3085 |      3373 |      3410 |      3449 |      3488 |      3844 |      9810 |       291 |
|                  jbird                   |       175 |       185 |       190 |       196 |       201 |       220 |      5999 |      5116 |
|                    Δ                     |     -2910 |     -3188 |     -3220 |     -3253 |     -3287 |     -3624 |     -3811 |      4825 |
|              Improvement %               |        94 |        95 |        94 |        94 |        94 |        94 |        39 |      4825 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      3084 |      3371 |      3410 |      3449 |      3492 |      3838 |      3857 |       291 |
|                  jbird                   |       176 |       187 |       191 |       198 |       203 |       215 |       256 |      5116 |
|                    Δ                     |     -2908 |     -3184 |     -3219 |     -3251 |     -3289 |     -3623 |     -3601 |      4825 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        93 |      4825 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       324 |       297 |       293 |       290 |       287 |       260 |       102 |       291 |
|                  jbird                   |      5725 |      5407 |      5275 |      5091 |      4967 |      4547 |       167 |      5116 |
|                    Δ                     |      5401 |      5110 |      4982 |      4801 |      4680 |      4287 |        65 |      4825 |
|              Improvement %               |      1667 |      1721 |      1700 |      1656 |      1631 |      1649 |        64 |      4825 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        34 |        34 |        34 |        34 |        34 |        34 |        34 |       291 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      5116 |
|                    Δ                     |        -3 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |      4825 |
|              Improvement %               |         9 |         6 |         6 |         6 |         6 |         6 |         6 |      4825 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5116 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4825 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4825 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       291 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5116 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4825 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4825 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |       291 |
|                  jbird                   |       693 |       693 |       693 |       693 |       693 |       693 |       693 |      5116 |
|                    Δ                     |     -9843 |     -9843 |     -9843 |     -9843 |     -9843 |     -9843 |     -9843 |      4825 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      4825 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |      2518 |       291 |
|                  jbird                   |       488 |       488 |       488 |       488 |       488 |       488 |       488 |      5116 |
|                    Δ                     |     -2030 |     -2030 |     -2030 |     -2030 |     -2030 |     -2030 |     -2030 |      4825 |
|              Improvement %               |        81 |        81 |        81 |        81 |        81 |        81 |        81 |      4825 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     66676 |     66683 |     66716 |     66716 |     66716 |     66781 |     67236 |       291 |
|                  jbird                   |      3370 |      3371 |      3371 |      3373 |      3373 |      3389 |      3502 |      5116 |
|                    Δ                     |    -63306 |    -63312 |    -63345 |    -63343 |    -63343 |    -63392 |    -63734 |      4825 |
|              Improvement %               |        95 |        95 |        95 |        95 |        95 |        95 |        95 |      4825 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |     10536 |       291 |
|                  jbird                   |       693 |       693 |       693 |       693 |       693 |       693 |       693 |      5116 |
|                    Δ                     |     -9843 |     -9843 |     -9843 |     -9843 |     -9843 |     -9843 |     -9843 |      4825 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      4825 |

<p>
</details>

### Parse (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       773 |       829 |       840 |       853 |       868 |       912 |      1561 |      1176 |
|                  jbird                   |        73 |        79 |        82 |        84 |        86 |        94 |      6777 |     11706 |
|                    Δ                     |      -700 |      -750 |      -758 |      -769 |      -782 |      -818 |      5216 |     10530 |
|              Improvement %               |        91 |        90 |        90 |        90 |        90 |        90 |      -334 |     10530 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       774 |       831 |       842 |       854 |       868 |       913 |      1322 |      1176 |
|                  jbird                   |        74 |        80 |        83 |        85 |        88 |        96 |       154 |     11706 |
|                    Δ                     |      -700 |      -751 |      -759 |      -769 |      -780 |      -817 |     -1168 |     10530 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        89 |        88 |     10530 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1294 |      1206 |      1190 |      1173 |      1153 |      1097 |       640 |      1176 |
|                  jbird                   |     13714 |     12711 |     12271 |     11935 |     11639 |     10671 |       148 |     11706 |
|                    Δ                     |     12420 |     11505 |     11081 |     10762 |     10486 |      9574 |      -492 |     10530 |
|              Improvement %               |       960 |       954 |       931 |       917 |       909 |       873 |       -77 |     10530 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1176 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     11706 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |     10530 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |     10530 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1176 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10530 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10530 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1176 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11706 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10530 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10530 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1176 |
|                  jbird                   |       673 |       673 |       673 |       673 |       673 |       673 |       673 |     11706 |
|                    Δ                     |     -1977 |     -1977 |     -1977 |     -1977 |     -1977 |     -1977 |     -1977 |     10530 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10530 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1176 |
|                  jbird                   |       325 |       325 |       325 |       325 |       325 |       325 |       325 |     11706 |
|                    Δ                     |      -302 |      -302 |      -302 |      -302 |      -302 |      -302 |      -302 |     10530 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |     10530 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16410 |     16417 |     16417 |     16417 |     16433 |     16450 |     16782 |      1176 |
|                  jbird                   |      1849 |      1849 |      1850 |      1850 |      1850 |      1865 |      1931 |     11706 |
|                    Δ                     |    -14561 |    -14568 |    -14567 |    -14567 |    -14583 |    -14585 |    -14851 |     10530 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        88 |     10530 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1176 |
|                  jbird                   |       673 |       673 |       673 |       673 |       673 |       673 |       673 |     11706 |
|                    Δ                     |     -1977 |     -1977 |     -1977 |     -1977 |     -1977 |     -1977 |     -1977 |     10530 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        75 |        75 |     10530 |

<p>
</details>

### Parse (256kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       776 |       834 |       844 |       851 |       863 |       886 |       974 |      1184 |
|                  jbird                   |        84 |        90 |        91 |        92 |        95 |       104 |       137 |     10549 |
|                    Δ                     |      -692 |      -744 |      -753 |      -759 |      -768 |      -782 |      -837 |      9365 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        86 |      9365 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       777 |       835 |       845 |       853 |       863 |       882 |       976 |      1184 |
|                  jbird                   |        85 |        92 |        93 |        94 |        97 |       106 |       129 |     10549 |
|                    Δ                     |      -692 |      -743 |      -752 |      -759 |      -766 |      -776 |      -847 |      9365 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        87 |      9365 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1289 |      1200 |      1186 |      1175 |      1159 |      1129 |      1026 |      1184 |
|                  jbird                   |     11946 |     11127 |     10991 |     10847 |     10487 |      9647 |      7277 |     10549 |
|                    Δ                     |     10657 |      9927 |      9805 |      9672 |      9328 |      8518 |      6251 |      9365 |
|              Improvement %               |       827 |       827 |       827 |       823 |       805 |       754 |       609 |      9365 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1184 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     10549 |
|                    Δ                     |        -1 |         0 |         0 |         0 |         0 |         0 |         0 |      9365 |
|              Improvement %               |         3 |         0 |         0 |         0 |         0 |         0 |         0 |      9365 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1184 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10549 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9365 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9365 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1184 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10549 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9365 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9365 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1184 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     10549 |
|                    Δ                     |     -1980 |     -1980 |     -1980 |     -1980 |     -1980 |     -1980 |     -1980 |      9365 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        75 |        75 |      9365 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       627 |       627 |       627 |       627 |       627 |       627 |       627 |      1184 |
|                  jbird                   |       324 |       324 |       324 |       324 |       324 |       324 |       324 |     10549 |
|                    Δ                     |      -303 |      -303 |      -303 |      -303 |      -303 |      -303 |      -303 |      9365 |
|              Improvement %               |        48 |        48 |        48 |        48 |        48 |        48 |        48 |      9365 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     16686 |     16687 |     16695 |     16695 |     16703 |     16744 |     16892 |      1184 |
|                  jbird                   |      1958 |      1959 |      1959 |      1959 |      1960 |      1974 |      2033 |     10549 |
|                    Δ                     |    -14728 |    -14728 |    -14736 |    -14736 |    -14743 |    -14770 |    -14859 |      9365 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        88 |        88 |      9365 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      2650 |      1184 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     10549 |
|                    Δ                     |     -1980 |     -1980 |     -1980 |     -1980 |     -1980 |     -1980 |     -1980 |      9365 |
|              Improvement %               |        75 |        75 |        75 |        75 |        75 |        75 |        75 |      9365 |

<p>
</details>

### Parse (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1486 |      1608 |      1666 |      1692 |      1706 |      1761 |      1956 |       604 |
|                  jbird                   |        92 |        98 |        99 |       100 |       101 |       118 |       186 |      9772 |
|                    Δ                     |     -1394 |     -1510 |     -1567 |     -1592 |     -1605 |     -1643 |     -1770 |      9168 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        93 |        90 |      9168 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1488 |      1609 |      1666 |      1693 |      1707 |      1766 |      1958 |       604 |
|                  jbird                   |        93 |       100 |       101 |       102 |       103 |       114 |       189 |      9772 |
|                    Δ                     |     -1395 |     -1509 |     -1565 |     -1591 |     -1604 |     -1652 |     -1769 |      9168 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        90 |      9168 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       673 |       622 |       600 |       591 |       586 |       568 |       511 |       604 |
|                  jbird                   |     10889 |     10167 |     10079 |      9999 |      9903 |      8495 |      5388 |      9772 |
|                    Δ                     |     10216 |      9545 |      9479 |      9408 |      9317 |      7927 |      4877 |      9168 |
|              Improvement %               |      1518 |      1535 |      1580 |      1592 |      1590 |      1396 |       954 |      9168 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       604 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      9772 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      9168 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      9168 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       604 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9168 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       604 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9772 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9168 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9168 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       604 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      9772 |
|                    Δ                     |     -4597 |     -4597 |     -4597 |     -4597 |     -4597 |     -4597 |     -4597 |      9168 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |      9168 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       604 |
|                  jbird                   |       445 |       445 |       445 |       445 |       445 |       445 |       445 |      9772 |
|                    Δ                     |      -807 |      -807 |      -807 |      -807 |      -807 |      -807 |      -807 |      9168 |
|              Improvement %               |        64 |        64 |        64 |        64 |        64 |        64 |        64 |      9168 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     32795 |     32801 |     32801 |     32817 |     32817 |     32932 |     33187 |       604 |
|                  jbird                   |      2243 |      2245 |      2245 |      2245 |      2245 |      2261 |      2508 |      9772 |
|                    Δ                     |    -30552 |    -30556 |    -30556 |    -30572 |    -30572 |    -30671 |    -30679 |      9168 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        92 |      9168 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       604 |
|                  jbird                   |       682 |       682 |       682 |       682 |       682 |       682 |       682 |      9772 |
|                    Δ                     |     -4597 |     -4597 |     -4597 |     -4597 |     -4597 |     -4597 |     -4597 |      9168 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |      9168 |

<p>
</details>

### Parse (512kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1458 |      1708 |      1733 |      1748 |      1759 |      1829 |      1946 |       578 |
|                  jbird                   |       113 |       122 |       123 |       124 |       126 |       146 |       163 |      7907 |
|                    Δ                     |     -1345 |     -1586 |     -1610 |     -1624 |     -1633 |     -1683 |     -1783 |      7329 |
|              Improvement %               |        92 |        93 |        93 |        93 |        93 |        92 |        92 |      7329 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1460 |      1709 |      1734 |      1750 |      1760 |      1833 |      1939 |       578 |
|                  jbird                   |       115 |       123 |       125 |       126 |       128 |       140 |       158 |      7907 |
|                    Δ                     |     -1345 |     -1586 |     -1609 |     -1624 |     -1632 |     -1693 |     -1781 |      7329 |
|              Improvement %               |        92 |        93 |        93 |        93 |        93 |        92 |        92 |      7329 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       686 |       586 |       577 |       572 |       569 |       547 |       514 |       578 |
|                  jbird                   |      8820 |      8223 |      8107 |      8043 |      7947 |      6879 |      6137 |      7907 |
|                    Δ                     |      8134 |      7637 |      7530 |      7471 |      7378 |      6332 |      5623 |      7329 |
|              Improvement %               |      1186 |      1303 |      1305 |      1306 |      1297 |      1158 |      1094 |      7329 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        32 |        33 |        33 |        33 |        33 |        33 |        33 |       578 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7907 |
|                    Δ                     |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |      7329 |
|              Improvement %               |         3 |         3 |         3 |         3 |         3 |         3 |         3 |      7329 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       578 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7907 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7329 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7329 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       578 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7907 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7329 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7329 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       578 |
|                  jbird                   |       679 |       679 |       679 |       679 |       679 |       679 |       679 |      7907 |
|                    Δ                     |     -4600 |     -4600 |     -4600 |     -4600 |     -4600 |     -4600 |     -4600 |      7329 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |      7329 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |      1252 |       578 |
|                  jbird                   |       444 |       444 |       444 |       444 |       444 |       444 |       444 |      7907 |
|                    Δ                     |      -808 |      -808 |      -808 |      -808 |      -808 |      -808 |      -808 |      7329 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |      7329 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     33344 |     33358 |     33358 |     33374 |     33374 |     33473 |     33877 |       578 |
|                  jbird                   |      2440 |      2441 |      2441 |      2441 |      2441 |      2458 |      2542 |      7907 |
|                    Δ                     |    -30904 |    -30917 |    -30917 |    -30933 |    -30933 |    -31015 |    -31335 |      7329 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        92 |      7329 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |      5279 |       578 |
|                  jbird                   |       679 |       679 |       679 |       679 |       679 |       679 |       679 |      7907 |
|                    Δ                     |     -4600 |     -4600 |     -4600 |     -4600 |     -4600 |     -4600 |     -4600 |      7329 |
|              Improvement %               |        87 |        87 |        87 |        87 |        87 |        87 |        87 |      7329 |

<p>
</details>

### Parse (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14150 |     16572 |     16876 |     17056 |     17302 |     19066 |     19066 |        60 |
|                  jbird                   |       361 |       383 |       390 |       393 |       398 |       418 |       466 |      2553 |
|                    Δ                     |    -13789 |    -16189 |    -16486 |    -16663 |    -16904 |    -18648 |    -18600 |      2493 |
|              Improvement %               |        97 |        98 |        98 |        98 |        98 |        98 |        98 |      2493 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     14156 |     16572 |     16859 |     17056 |     17302 |     19057 |     19057 |        60 |
|                  jbird                   |       362 |       385 |       391 |       395 |       400 |       412 |       469 |      2553 |
|                    Δ                     |    -13794 |    -16187 |    -16468 |    -16661 |    -16902 |    -18645 |    -18588 |      2493 |
|              Improvement %               |        97 |        98 |        98 |        98 |        98 |        98 |        98 |      2493 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        60 |        59 |        59 |        53 |        52 |        52 |        60 |
|                  jbird                   |      2772 |      2609 |      2567 |      2543 |      2515 |      2393 |      2148 |      2553 |
|                    Δ                     |      2701 |      2549 |      2508 |      2484 |      2462 |      2341 |      2096 |      2493 |
|              Improvement %               |      3804 |      4248 |      4251 |      4210 |      4645 |      4502 |      4031 |      2493 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        45 |        45 |        45 |        45 |        45 |        45 |        45 |        60 |
|                  jbird                   |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      2553 |
|                    Δ                     |       -14 |       -12 |       -12 |       -12 |       -12 |       -12 |       -12 |      2493 |
|              Improvement %               |        31 |        27 |        27 |        27 |        27 |        27 |        27 |      2493 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        60 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2553 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2493 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2493 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        60 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2553 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2493 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2493 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |        60 |
|                  jbird                   |       695 |       695 |       695 |       695 |       695 |       695 |       695 |      2553 |
|                    Δ                     |    -51891 |    -51891 |    -51891 |    -51891 |    -51891 |    -51891 |    -51891 |      2493 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      2493 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     12389 |     12389 |     12389 |     12389 |     12389 |     12389 |     12389 |        60 |
|                  jbird                   |      1186 |      1186 |      1186 |      1186 |      1186 |      1186 |      1186 |      2553 |
|                    Δ                     |    -11203 |    -11203 |    -11203 |    -11203 |    -11203 |    -11203 |    -11203 |      2493 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      2493 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |    327888 |    327942 |    327942 |    328204 |    328204 |    329355 |    329355 |        60 |
|                  jbird                   |      8611 |      8618 |      8618 |      8618 |      8618 |      8634 |      9045 |      2553 |
|                    Δ                     |   -319277 |   -319324 |   -319324 |   -319586 |   -319586 |   -320721 |   -320310 |      2493 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      2493 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |        60 |
|                  jbird                   |       695 |       695 |       695 |       695 |       695 |       695 |       695 |      2553 |
|                    Δ                     |    -51891 |    -51891 |    -51891 |    -51891 |    -51891 |    -51891 |    -51891 |      2493 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      2493 |

<p>
</details>

### Parse (5mb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15624 |     16400 |     16671 |     16843 |     17023 |     19432 |     19432 |        60 |
|                  jbird                   |       602 |       618 |       637 |       649 |       654 |       675 |       721 |      1567 |
|                    Δ                     |    -15022 |    -15782 |    -16034 |    -16194 |    -16369 |    -18757 |    -18711 |      1507 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        97 |        96 |      1507 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     15631 |     16409 |     16679 |     16843 |     17023 |     19424 |     19424 |        60 |
|                  jbird                   |       604 |       620 |       639 |       650 |       655 |       670 |       725 |      1567 |
|                    Δ                     |    -15027 |    -15789 |    -16040 |    -16193 |    -16368 |    -18754 |    -18699 |      1507 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        97 |        96 |      1507 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        64 |        61 |        60 |        59 |        52 |        51 |        51 |        60 |
|                  jbird                   |      1661 |      1618 |      1570 |      1543 |      1529 |      1482 |      1386 |      1567 |
|                    Δ                     |      1597 |      1557 |      1510 |      1484 |      1477 |      1431 |      1335 |      1507 |
|              Improvement %               |      2495 |      2552 |      2517 |      2515 |      2840 |      2806 |      2618 |      1507 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        45 |        46 |        46 |        46 |        46 |        46 |        46 |        60 |
|                  jbird                   |        31 |        33 |        33 |        33 |        33 |        33 |        33 |      1567 |
|                    Δ                     |       -14 |       -13 |       -13 |       -13 |       -13 |       -13 |       -13 |      1507 |
|              Improvement %               |        31 |        28 |        28 |        28 |        28 |        28 |        28 |      1507 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        60 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1567 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1507 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1507 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        60 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1567 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1507 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1507 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |        60 |
|                  jbird                   |       687 |       687 |       687 |       687 |       687 |       687 |       687 |      1567 |
|                    Δ                     |    -51899 |    -51899 |    -51899 |    -51899 |    -51899 |    -51899 |    -51899 |      1507 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      1507 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     12389 |     12389 |     12389 |     12389 |     12389 |     12389 |     12389 |        60 |
|                  jbird                   |      1183 |      1183 |      1183 |      1183 |      1183 |      1183 |      1183 |      1567 |
|                    Δ                     |    -11206 |    -11206 |    -11206 |    -11206 |    -11206 |    -11206 |    -11206 |      1507 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |      1507 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       333 |       333 |       333 |       333 |       333 |       335 |       335 |        60 |
|                  jbird                   |        10 |        10 |        10 |        10 |        10 |        10 |        11 |      1567 |
|                    Δ                     |      -323 |      -323 |      -323 |      -323 |      -323 |      -325 |      -324 |      1507 |
|              Improvement %               |        97 |        97 |        97 |        97 |        97 |        97 |        97 |      1507 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |     52586 |        60 |
|                  jbird                   |       687 |       687 |       687 |       687 |       687 |       687 |       687 |      1567 |
|                    Δ                     |    -51899 |    -51899 |    -51899 |    -51899 |    -51899 |    -51899 |    -51899 |      1507 |
|              Improvement %               |        99 |        99 |        99 |        99 |        99 |        99 |        99 |      1507 |

<p>
</details>

### Parse (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       172 |       205 |       209 |       212 |       215 |       236 |       244 |      4731 |
|                  jbird                   |        52 |        57 |        58 |        59 |        61 |        67 |        93 |     16314 |
|                    Δ                     |      -120 |      -148 |      -151 |      -153 |      -154 |      -169 |      -151 |     11583 |
|              Improvement %               |        70 |        72 |        72 |        72 |        72 |        72 |        62 |     11583 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       173 |       207 |       210 |       213 |       216 |       230 |       248 |      4731 |
|                  jbird                   |        53 |        58 |        59 |        61 |        63 |        70 |        88 |     16314 |
|                    Δ                     |      -120 |      -149 |      -151 |      -152 |      -153 |      -160 |      -160 |     11583 |
|              Improvement %               |        69 |        72 |        72 |        71 |        71 |        70 |        65 |     11583 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5822 |      4883 |      4795 |      4727 |      4663 |      4243 |      4096 |      4731 |
|                  jbird                   |     19277 |     17647 |     17375 |     16911 |     16311 |     14871 |     10806 |     16314 |
|                    Δ                     |     13455 |     12764 |     12580 |     12184 |     11648 |     10628 |      6710 |     11583 |
|              Improvement %               |       231 |       261 |       262 |       258 |       250 |       250 |       164 |     11583 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      4731 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     16314 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11583 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4731 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16314 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11583 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4731 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16314 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11583 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11583 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4731 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     16314 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     11583 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     11583 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      4731 |
|                  jbird                   |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     16314 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |     11583 |
|              Improvement %               |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |     11583 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4099 |      4100 |      4100 |      4100 |      4100 |      4119 |      4131 |      4731 |
|                  jbird                   |      1417 |      1418 |      1418 |      1418 |      1418 |      1427 |      1444 |     16314 |
|                    Δ                     |     -2682 |     -2682 |     -2682 |     -2682 |     -2682 |     -2692 |     -2687 |     11583 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |     11583 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      4731 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     16314 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     11583 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     11583 |

<p>
</details>

### Parse (64kb-pretty) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       173 |       189 |       194 |       201 |       206 |       224 |       252 |      5026 |
|                  jbird                   |        53 |        58 |        60 |        61 |        62 |        70 |        96 |     15887 |
|                    Δ                     |      -120 |      -131 |      -134 |      -140 |      -144 |      -154 |      -156 |     10861 |
|              Improvement %               |        69 |        69 |        69 |        70 |        70 |        69 |        62 |     10861 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       174 |       191 |       195 |       203 |       208 |       220 |       256 |      5026 |
|                  jbird                   |        55 |        60 |        61 |        62 |        64 |        71 |        88 |     15887 |
|                    Δ                     |      -119 |      -131 |      -134 |      -141 |      -144 |      -149 |      -168 |     10861 |
|              Improvement %               |        68 |        69 |        69 |        69 |        69 |        68 |        66 |     10861 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      5789 |      5283 |      5171 |      4971 |      4863 |      4467 |      3971 |      5026 |
|                  jbird                   |     18809 |     17247 |     16703 |     16495 |     16119 |     14383 |     10467 |     15887 |
|                    Δ                     |     13020 |     11964 |     11532 |     11524 |     11256 |      9916 |      6496 |     10861 |
|              Improvement %               |       225 |       226 |       223 |       232 |       231 |       222 |       164 |     10861 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      5026 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     15887 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10861 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10861 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5026 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15887 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10861 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10861 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5026 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15887 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10861 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10861 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      5026 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15887 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10861 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10861 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       157 |       157 |       157 |       157 |       157 |       157 |       157 |      5026 |
|                  jbird                   |       167 |       167 |       167 |       167 |       167 |       167 |       167 |     15887 |
|                    Δ                     |        10 |        10 |        10 |        10 |        10 |        10 |        10 |     10861 |
|              Improvement %               |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |     10861 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      4167 |      4168 |      4170 |      4170 |      4170 |      4186 |      4205 |      5026 |
|                  jbird                   |      1475 |      1476 |      1476 |      1476 |      1476 |      1485 |      1502 |     15887 |
|                    Δ                     |     -2692 |     -2692 |     -2694 |     -2694 |     -2694 |     -2701 |     -2703 |     10861 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        64 |     10861 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       674 |       674 |       674 |       674 |       674 |       674 |       674 |      5026 |
|                  jbird                   |       670 |       670 |       670 |       670 |       670 |       670 |       670 |     15887 |
|                    Δ                     |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     10861 |
|              Improvement %               |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     10861 |

<p>
</details>

### Parse (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        70 |        79 |        79 |        83 |        84 |        90 |       120 |     11918 |
|                  jbird                   |        25 |        27 |        31 |        32 |        35 |        37 |        59 |     29504 |
|                    Δ                     |       -45 |       -52 |       -48 |       -51 |       -49 |       -53 |       -61 |     17586 |
|              Improvement %               |        64 |        66 |        61 |        61 |        58 |        59 |        51 |     17586 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        80 |        81 |        85 |        86 |        93 |       122 |     11918 |
|                  jbird                   |        27 |        29 |        33 |        34 |        37 |        39 |        59 |     29504 |
|                    Δ                     |       -44 |       -51 |       -48 |       -51 |       -49 |       -54 |       -63 |     17586 |
|              Improvement %               |        62 |        64 |        59 |        60 |        57 |        58 |        52 |     17586 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        13 |        13 |        12 |        12 |        11 |         8 |     11918 |
|                  jbird                   |        40 |        37 |        32 |        31 |        28 |        27 |        17 |     29504 |
|                    Δ                     |        26 |        24 |        19 |        19 |        16 |        16 |         9 |     17586 |
|              Improvement %               |       186 |       185 |       146 |       158 |       133 |       145 |       112 |     17586 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     11918 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     29504 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17586 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11918 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29504 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17586 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11918 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     29504 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17586 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17586 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11918 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     29504 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |     17586 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |     17586 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       507 |       507 |       507 |       507 |       507 |       507 |       507 |     11918 |
|                  jbird                   |       252 |       252 |       252 |       252 |       252 |       252 |       252 |     29504 |
|                    Δ                     |      -255 |      -255 |      -255 |      -255 |      -255 |      -255 |      -255 |     17586 |
|              Improvement %               |        50 |        50 |        50 |        50 |        50 |        50 |        50 |     17586 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2645 |      2646 |      2646 |      2646 |      2646 |      2662 |      2868 |     11918 |
|                  jbird                   |       788 |       788 |       788 |       788 |       788 |       788 |       896 |     29504 |
|                    Δ                     |     -1857 |     -1858 |     -1858 |     -1858 |     -1858 |     -1874 |     -1972 |     17586 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        70 |        69 |     17586 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        14 |        14 |        14 |        14 |        14 |        14 |        14 |     11918 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     29504 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |     17586 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |     17586 |

<p>
</details>

### Parse (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7204 |      7311 |      7369 |      7541 |      7750 |      7918 |      7929 |       135 |
|                  jbird                   |      1727 |      1763 |      1774 |      1785 |      1797 |      1938 |      2065 |       561 |
|                    Δ                     |     -5477 |     -5548 |     -5595 |     -5756 |     -5953 |     -5980 |     -5864 |       426 |
|              Improvement %               |        76 |        76 |        76 |        76 |        77 |        76 |        74 |       426 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      7210 |      7311 |      7365 |      7541 |      7741 |      7922 |      7935 |       135 |
|                  jbird                   |      3461 |      3492 |      3506 |      3531 |      3555 |      4008 |      4429 |       561 |
|                    Δ                     |     -3749 |     -3819 |     -3859 |     -4010 |     -4186 |     -3914 |     -3506 |       426 |
|              Improvement %               |        52 |        52 |        52 |        53 |        54 |        49 |        44 |       426 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       139 |       137 |       136 |       133 |       129 |       126 |       126 |       135 |
|                  jbird                   |       579 |       567 |       564 |       561 |       556 |       516 |       484 |       561 |
|                    Δ                     |       440 |       430 |       428 |       428 |       427 |       390 |       358 |       426 |
|              Improvement %               |       317 |       314 |       315 |       322 |       331 |       310 |       284 |       426 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        37 |        39 |        39 |        39 |        39 |        39 |        39 |       135 |
|                  jbird                   |        39 |        41 |        41 |        42 |        42 |        42 |        42 |       561 |
|                    Δ                     |         2 |         2 |         2 |         3 |         3 |         3 |         3 |       426 |
|              Improvement %               |        -5 |        -5 |        -5 |        -8 |        -8 |        -8 |        -8 |       426 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       426 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       426 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       135 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       426 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       426 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       135 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       561 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       426 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       426 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |     11313 |       135 |
|                  jbird                   |      9395 |      9560 |      9560 |      9560 |      9560 |      9568 |      9609 |       561 |
|                    Δ                     |     -1918 |     -1753 |     -1753 |     -1753 |     -1753 |     -1745 |     -1704 |       426 |
|              Improvement %               |        17 |        15 |        15 |        15 |        15 |        15 |        15 |       426 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       220 |       220 |       220 |       220 |       220 |       220 |       220 |       135 |
|                  jbird                   |       107 |       107 |       107 |       107 |       107 |       107 |       108 |       561 |
|                    Δ                     |      -113 |      -113 |      -113 |      -113 |      -113 |      -113 |      -112 |       426 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       426 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       114 |       114 |       114 |       114 |       114 |       114 |       114 |       135 |
|                  jbird                   |        56 |        56 |        56 |        56 |        56 |        56 |        56 |       561 |
|                    Δ                     |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       -58 |       426 |
|              Improvement %               |        51 |        51 |        51 |        51 |        51 |        51 |        51 |       426 |

<p>
</details>

### Parse (deeply-nested) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        49 |        53 |        53 |        54 |        54 |        61 |        85 |     17605 |
|                  jbird                   |        20 |        22 |        22 |        23 |        23 |        25 |        71 |     38643 |
|                    Δ                     |       -29 |       -31 |       -31 |       -31 |       -31 |       -36 |       -14 |     21038 |
|              Improvement %               |        59 |        58 |        58 |        57 |        57 |        59 |        16 |     21038 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        50 |        55 |        55 |        56 |        56 |        64 |        82 |     17605 |
|                  jbird                   |        22 |        24 |        24 |        25 |        25 |        28 |        65 |     38643 |
|                    Δ                     |       -28 |       -31 |       -31 |       -31 |       -31 |       -36 |       -17 |     21038 |
|              Improvement %               |        56 |        56 |        56 |        55 |        55 |        56 |        21 |     21038 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        20 |        19 |        19 |        19 |        18 |        16 |        12 |     17605 |
|                  jbird                   |        49 |        45 |        45 |        43 |        43 |        40 |        14 |     38643 |
|                    Δ                     |        29 |        26 |        26 |        24 |        25 |        24 |         2 |     21038 |
|              Improvement %               |       145 |       137 |       137 |       126 |       139 |       150 |        17 |     21038 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     17605 |
|                  jbird                   |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     38643 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     21038 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |     21038 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17605 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38643 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21038 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     17605 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38643 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     21038 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     17605 |
|                  jbird                   |       178 |       178 |       178 |       178 |       178 |       178 |       178 |     38643 |
|                    Δ                     |      -130 |      -130 |      -130 |      -130 |      -130 |      -130 |      -130 |     21038 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |     21038 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        36 |        36 |        36 |        36 |        36 |        36 |        36 |     17605 |
|                  jbird                   |        96 |        96 |        96 |        96 |        96 |        96 |        96 |     38643 |
|                    Δ                     |        60 |        60 |        60 |        60 |        60 |        60 |        60 |     21038 |
|              Improvement %               |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |     21038 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1611 |      1612 |      1612 |      1612 |      1612 |      1622 |      1639 |     17605 |
|                  jbird                   |       548 |       548 |       548 |       548 |       548 |       560 |       582 |     38643 |
|                    Δ                     |     -1063 |     -1064 |     -1064 |     -1064 |     -1064 |     -1062 |     -1057 |     21038 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        65 |        64 |     21038 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       308 |       308 |       308 |       308 |       308 |       308 |       308 |     17605 |
|                  jbird                   |       178 |       178 |       178 |       178 |       178 |       178 |       178 |     38643 |
|                    Δ                     |      -130 |      -130 |      -130 |      -130 |      -130 |      -130 |      -130 |     21038 |
|              Improvement %               |        42 |        42 |        42 |        42 |        42 |        42 |        42 |     21038 |

<p>
</details>

### Parse (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        78 |        84 |        85 |        86 |        86 |        96 |       122 |     11324 |
|                  jbird                   |        23 |        25 |        26 |        27 |        28 |        29 |        64 |     33833 |
|                    Δ                     |       -55 |       -59 |       -59 |       -59 |       -58 |       -67 |       -58 |     22509 |
|              Improvement %               |        71 |        70 |        69 |        69 |        67 |        70 |        48 |     22509 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        79 |        86 |        86 |        87 |        88 |        98 |       124 |     11324 |
|                  jbird                   |        24 |        27 |        28 |        29 |        29 |        32 |        65 |     33833 |
|                    Δ                     |       -55 |       -59 |       -58 |       -58 |       -59 |       -66 |       -59 |     22509 |
|              Improvement %               |        70 |        69 |        67 |        67 |        67 |        67 |        48 |     22509 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        12 |        12 |        12 |        12 |        10 |         8 |     11324 |
|                  jbird                   |        44 |        39 |        38 |        37 |        36 |        34 |        16 |     33833 |
|                    Δ                     |        31 |        27 |        26 |        25 |        24 |        24 |         8 |     22509 |
|              Improvement %               |       238 |       225 |       217 |       208 |       200 |       240 |       100 |     22509 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |     11324 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     33833 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     22509 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |     22509 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11324 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33833 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22509 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22509 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11324 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     33833 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22509 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     22509 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11324 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33833 |
|                    Δ                     |      -208 |      -208 |      -208 |      -208 |      -208 |      -208 |      -208 |     22509 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |     22509 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       522 |       522 |       522 |       522 |       522 |       522 |       522 |     11324 |
|                  jbird                   |       149 |       149 |       149 |       149 |       149 |       149 |       149 |     33833 |
|                    Δ                     |      -373 |      -373 |      -373 |      -373 |      -373 |      -373 |      -373 |     22509 |
|              Improvement %               |        71 |        71 |        71 |        71 |        71 |        71 |        71 |     22509 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2586 |      2587 |      2587 |      2587 |      2587 |      2603 |      2763 |     11324 |
|                  jbird                   |       691 |       691 |       691 |       691 |       691 |       691 |       755 |     33833 |
|                    Δ                     |     -1895 |     -1896 |     -1896 |     -1896 |     -1896 |     -1912 |     -2008 |     22509 |
|              Improvement %               |        73 |        73 |        73 |        73 |        73 |        73 |        73 |     22509 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       216 |       216 |       216 |       216 |       216 |       216 |       216 |     11324 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     33833 |
|                    Δ                     |      -208 |      -208 |      -208 |      -208 |      -208 |      -208 |      -208 |     22509 |
|              Improvement %               |        96 |        96 |        96 |        96 |        96 |        96 |        96 |     22509 |

<p>
</details>

### Parse (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        57 |        61 |        61 |        63 |        64 |        69 |       100 |     15383 |
|                  jbird                   |        16 |        18 |        18 |        18 |        19 |        19 |        62 |     47141 |
|                    Δ                     |       -41 |       -43 |       -43 |       -45 |       -45 |       -50 |       -38 |     31758 |
|              Improvement %               |        72 |        70 |        70 |        71 |        70 |        72 |        38 |     31758 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        58 |        62 |        63 |        65 |        66 |        73 |        96 |     15383 |
|                  jbird                   |        18 |        19 |        20 |        20 |        20 |        21 |        55 |     47141 |
|                    Δ                     |       -40 |       -43 |       -43 |       -45 |       -46 |       -52 |       -41 |     31758 |
|              Improvement %               |        69 |        69 |        68 |        69 |        70 |        71 |        43 |     31758 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        18 |        16 |        16 |        16 |        16 |        14 |        10 |     15383 |
|                  jbird                   |        61 |        57 |        55 |        54 |        54 |        52 |        16 |     47141 |
|                    Δ                     |        43 |        41 |        39 |        38 |        38 |        38 |         6 |     31758 |
|              Improvement %               |       239 |       256 |       244 |       238 |       238 |       271 |        60 |     31758 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     15383 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     47141 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31758 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31758 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15383 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47141 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31758 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31758 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     15383 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     47141 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31758 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     31758 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15383 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     47141 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |     31758 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |     31758 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       245 |       245 |       245 |       245 |       245 |       245 |       245 |     15383 |
|                  jbird                   |        79 |        79 |        79 |        79 |        79 |        79 |        79 |     47141 |
|                    Δ                     |      -166 |      -166 |      -166 |      -166 |      -166 |      -166 |      -166 |     31758 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     31758 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1552 |      1552 |      1552 |      1552 |      1552 |      1567 |      1625 |     15383 |
|                  jbird                   |       538 |       538 |       538 |       538 |       538 |       538 |       574 |     47141 |
|                    Δ                     |     -1014 |     -1014 |     -1014 |     -1014 |     -1014 |     -1029 |     -1051 |     31758 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        66 |        65 |     31758 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     15383 |
|                  jbird                   |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     47141 |
|                    Δ                     |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |        -5 |     31758 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |     31758 |

<p>
</details>

### Parse (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     90958 |    120511 |    140543 |    146175 |    148607 |    163583 |    181500 |      7226 |
|                  jbird                   |      7083 |      7711 |      7795 |      7959 |      8167 |      8799 |     92750 |     90147 |
|                    Δ                     |    -83875 |   -112800 |   -132748 |   -138216 |   -140440 |   -154784 |    -88750 |     82921 |
|              Improvement %               |        92 |        94 |        94 |        95 |        95 |        95 |        49 |     82921 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ns) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     92542 |    122175 |    141951 |    147711 |    150271 |    160383 |    181041 |      7226 |
|                  jbird                   |      8583 |      9335 |      9423 |      9591 |      9879 |     10879 |     63666 |     90147 |
|                    Δ                     |    -83959 |   -112840 |   -132528 |   -138120 |   -140392 |   -149504 |   -117375 |     82921 |
|              Improvement %               |        91 |        92 |        93 |        94 |        93 |        93 |        65 |     82921 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |     10994 |      8303 |      7123 |      6847 |      6735 |      6119 |      5510 |      7226 |
|                  jbird                   |    141183 |    129791 |    128383 |    125695 |    122495 |    113791 |     10782 |     90147 |
|                    Δ                     |    130189 |    121488 |    121260 |    118848 |    115760 |    107672 |      5272 |     82921 |
|              Improvement %               |      1184 |      1463 |      1702 |      1736 |      1719 |      1760 |        96 |     82921 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        31 |        32 |        32 |        32 |        32 |        32 |        32 |      7226 |
|                  jbird                   |        31 |        31 |        31 |        31 |        31 |        31 |        31 |     90147 |
|                    Δ                     |         0 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     82921 |
|              Improvement %               |         0 |         3 |         3 |         3 |         3 |         3 |         3 |     82921 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7226 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90147 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82921 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82921 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7226 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     90147 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82921 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     82921 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7226 |
|                  jbird                   |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     90147 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     82921 |
|              Improvement %               |         9 |         9 |         9 |         9 |         9 |         9 |         9 |     82921 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        71 |        71 |        71 |        71 |        71 |        71 |        71 |      7226 |
|                  jbird                   |        72 |        72 |        72 |        72 |        72 |        72 |        72 |     90147 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |     82921 |
|              Improvement %               |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |        -1 |     82921 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      2043 |      2044 |      2044 |      2044 |      2044 |      2061 |      2076 |      7226 |
|                  jbird                   |       193 |       193 |       193 |       193 |       193 |       194 |       252 |     90147 |
|                    Δ                     |     -1850 |     -1851 |     -1851 |     -1851 |     -1851 |     -1867 |     -1824 |     82921 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        88 |     82921 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        89 |        89 |        89 |        89 |        89 |        89 |        89 |      7226 |
|                  jbird                   |        81 |        81 |        81 |        81 |        81 |        81 |        81 |     90147 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     82921 |
|              Improvement %               |         9 |         9 |         9 |         9 |         9 |         9 |         9 |     82921 |

<p>
</details>

### Parse (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1900 |      2059 |      2091 |      2120 |      2138 |      2185 |      2261 |       478 |
|                  jbird                   |       321 |       330 |       336 |       344 |       350 |       375 |       474 |      2925 |
|                    Δ                     |     -1579 |     -1729 |     -1755 |     -1776 |     -1788 |     -1810 |     -1787 |      2447 |
|              Improvement %               |        83 |        84 |        84 |        84 |        84 |        83 |        79 |      2447 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1903 |      2060 |      2093 |      2122 |      2140 |      2183 |      2264 |       478 |
|                  jbird                   |       721 |       746 |       755 |       765 |       776 |       812 |      1037 |      2925 |
|                    Δ                     |     -1182 |     -1314 |     -1338 |     -1357 |     -1364 |     -1371 |     -1227 |      2447 |
|              Improvement %               |        62 |        64 |        64 |        64 |        64 |        63 |        54 |      2447 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |       526 |       486 |       478 |       472 |       468 |       458 |       442 |       478 |
|                  jbird                   |      3113 |      3033 |      2973 |      2911 |      2861 |      2667 |      2108 |      2925 |
|                    Δ                     |      2587 |      2547 |      2495 |      2439 |      2393 |      2209 |      1666 |      2447 |
|              Improvement %               |       492 |       524 |       522 |       517 |       511 |       482 |       377 |      2447 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        33 |        33 |        33 |        33 |        33 |        33 |        33 |       478 |
|                  jbird                   |        33 |        34 |        34 |        34 |        34 |        34 |        34 |      2925 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2447 |
|              Improvement %               |         0 |        -3 |        -3 |        -3 |        -3 |        -3 |        -3 |      2447 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       478 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2925 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2447 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2447 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       478 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2925 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2447 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2447 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       478 |
|                  jbird                   |      2705 |      2743 |      2743 |      2743 |      2743 |      2747 |      2770 |      2925 |
|                    Δ                     |     -5482 |     -5444 |     -5444 |     -5444 |     -5444 |     -5440 |     -5417 |      2447 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        66 |        66 |      2447 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |      1550 |       478 |
|                  jbird                   |      1710 |      1719 |      1719 |      1719 |      1719 |      1720 |      1732 |      2925 |
|                    Δ                     |       160 |       169 |       169 |       169 |       169 |       170 |       182 |      2447 |
|              Improvement %               |       -10 |       -11 |       -11 |       -11 |       -11 |       -11 |       -12 |      2447 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |        43 |        43 |        43 |        43 |        43 |        43 |        43 |       478 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |      2925 |
|                    Δ                     |       -32 |       -32 |       -32 |       -32 |       -32 |       -32 |       -32 |      2447 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |      2447 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                  freddy                  |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |      8187 |       478 |
|                  jbird                   |      2705 |      2743 |      2743 |      2743 |      2743 |      2747 |      2770 |      2925 |
|                    Δ                     |     -5482 |     -5444 |     -5444 |     -5444 |     -5444 |     -5440 |     -5417 |      2447 |
|              Improvement %               |        67 |        66 |        66 |        66 |        66 |        66 |        66 |      2447 |

<p>
</details>

