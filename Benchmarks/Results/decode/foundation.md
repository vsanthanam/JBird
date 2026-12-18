
## Comparing results between 'foundation' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.3.0: Sat Nov 14 16:59:30 PST 2026; root:xnu-13432.61.2~6/RELEASE_ARM64_T6050
```
## DecodeBenchmarks

### Decode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3446 |      3525 |      3561 |      3590 |      3633 |      4465 |      4924 |       279 |
|                  jbird                   |      2294 |      2333 |      2349 |      2363 |      2382 |      2959 |      3751 |       421 |
|                    Δ                     |     -1152 |     -1192 |     -1212 |     -1227 |     -1251 |     -1506 |     -1173 |       142 |
|              Improvement %               |        33 |        34 |        34 |        34 |        34 |        34 |        24 |       142 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3448 |      3527 |      3561 |      3590 |      3635 |      4469 |      4929 |       279 |
|                  jbird                   |      2296 |      2335 |      2349 |      2363 |      2384 |      2963 |      3756 |       421 |
|                    Δ                     |     -1152 |     -1192 |     -1212 |     -1227 |     -1251 |     -1506 |     -1173 |       142 |
|              Improvement %               |        33 |        34 |        34 |        34 |        34 |        34 |        24 |       142 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       290 |       284 |       281 |       279 |       275 |       224 |       203 |       279 |
|                  jbird                   |       436 |       429 |       426 |       423 |       420 |       338 |       267 |       421 |
|                    Δ                     |       146 |       145 |       145 |       144 |       145 |       114 |        64 |       142 |
|              Improvement %               |        50 |        51 |        52 |        52 |        53 |        51 |        32 |       142 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        27 |        27 |        27 |        27 |        27 |        27 |       279 |
|                  jbird                   |        26 |        28 |        28 |        28 |        28 |        28 |        28 |       421 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       142 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       279 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       421 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       279 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       421 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       142 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       279 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       421 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       142 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       142 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       279 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       421 |
|                    Δ                     |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |       142 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       142 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       103 |       103 |       103 |       103 |       103 |       106 |       108 |       279 |
|                  jbird                   |        65 |        65 |        65 |        65 |        65 |        66 |        69 |       421 |
|                    Δ                     |       -38 |       -38 |       -38 |       -38 |       -38 |       -40 |       -39 |       142 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        38 |        36 |       142 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       279 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       421 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       142 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       142 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       883 |       912 |       930 |       950 |       973 |      1003 |      1033 |      1065 |
|                  jbird                   |       562 |       585 |       592 |       600 |       608 |       630 |      7211 |      1663 |
|                    Δ                     |      -321 |      -327 |      -338 |      -350 |      -365 |      -373 |      6178 |       598 |
|              Improvement %               |        36 |        36 |        36 |        37 |        38 |        37 |      -598 |       598 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       885 |       915 |       931 |       952 |       974 |      1004 |      1032 |      1065 |
|                  jbird                   |       564 |       587 |       594 |       601 |       609 |       632 |       752 |      1663 |
|                    Δ                     |      -321 |      -328 |      -337 |      -351 |      -365 |      -372 |      -280 |       598 |
|              Improvement %               |        36 |        36 |        36 |        37 |        37 |        37 |        27 |       598 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1133 |      1096 |      1075 |      1052 |      1028 |       998 |       968 |      1065 |
|                  jbird                   |      1779 |      1711 |      1690 |      1667 |      1645 |      1588 |       139 |      1663 |
|                    Δ                     |       646 |       615 |       615 |       615 |       617 |       590 |      -829 |       598 |
|              Improvement %               |        57 |        56 |        57 |        58 |        60 |        59 |       -86 |       598 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      1065 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      1663 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1065 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1663 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1065 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1663 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       598 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1065 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1663 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       598 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       598 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1065 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1663 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |       598 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       598 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        27 |        27 |      1065 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1663 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       598 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        37 |        37 |       598 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1065 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1663 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       598 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       598 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1769 |      1824 |      1846 |      1931 |      1972 |      2076 |      2240 |       532 |
|                  jbird                   |      1134 |      1177 |      1189 |      1201 |      1215 |      1242 |      1318 |       837 |
|                    Δ                     |      -635 |      -647 |      -657 |      -730 |      -757 |      -834 |      -922 |       305 |
|              Improvement %               |        36 |        35 |        36 |        38 |        38 |        40 |        41 |       305 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1771 |      1825 |      1848 |      1931 |      1971 |      2078 |      2244 |       532 |
|                  jbird                   |      1136 |      1180 |      1191 |      1202 |      1215 |      1243 |      1322 |       837 |
|                    Δ                     |      -635 |      -645 |      -657 |      -729 |      -756 |      -835 |      -922 |       305 |
|              Improvement %               |        36 |        35 |        36 |        38 |        38 |        40 |        41 |       305 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       565 |       549 |       542 |       518 |       507 |       482 |       446 |       532 |
|                  jbird                   |       882 |       850 |       841 |       833 |       823 |       806 |       759 |       837 |
|                    Δ                     |       317 |       301 |       299 |       315 |       316 |       324 |       313 |       305 |
|              Improvement %               |        56 |        55 |        55 |        61 |        62 |        67 |        70 |       305 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       532 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       837 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       305 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       305 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       532 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       305 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       305 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       532 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       305 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       305 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       532 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       837 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       305 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       305 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       532 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       837 |
|                    Δ                     |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |       305 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       305 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        52 |        52 |        52 |        52 |        54 |        54 |       532 |
|                  jbird                   |        32 |        33 |        33 |        33 |        33 |        34 |        34 |       837 |
|                    Δ                     |       -20 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       305 |
|              Improvement %               |        38 |        37 |        37 |        37 |        37 |        37 |        37 |       305 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       532 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       837 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       305 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       305 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        19 |        19 |        20 |        20 |        54 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        13 |        13 |        82 |
|                    Δ                     |        -6 |        -6 |        -6 |        -7 |        -7 |        -7 |        -7 |        28 |
|              Improvement %               |        33 |        33 |        33 |        37 |        37 |        35 |        35 |        28 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        18 |        18 |        18 |        19 |        19 |        20 |        20 |        54 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        13 |        13 |        82 |
|                    Δ                     |        -6 |        -6 |        -6 |        -7 |        -7 |        -7 |        -7 |        28 |
|              Improvement %               |        33 |        33 |        33 |        37 |        37 |        35 |        35 |        28 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        56 |        56 |        55 |        53 |        52 |        50 |        50 |        54 |
|                  jbird                   |        85 |        83 |        82 |        82 |        80 |        76 |        76 |        82 |
|                    Δ                     |        29 |        27 |        27 |        29 |        28 |        26 |        26 |        28 |
|              Improvement %               |        52 |        48 |        49 |        55 |        54 |        52 |        52 |        28 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        37 |        37 |        37 |        37 |        37 |        37 |        54 |
|                  jbird                   |        39 |        42 |        42 |        42 |        42 |        42 |        42 |        82 |
|                    Δ                     |         3 |         5 |         5 |         5 |         5 |         5 |         5 |        28 |
|              Improvement %               |        -8 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |        28 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        28 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        28 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        54 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        28 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        28 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        54 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        82 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        28 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        28 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        54 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        82 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        28 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |        28 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       518 |       519 |       519 |       519 |       519 |       528 |       528 |        54 |
|                  jbird                   |       324 |       325 |       325 |       326 |       326 |       332 |       332 |        82 |
|                    Δ                     |      -194 |      -194 |      -194 |      -193 |      -193 |      -196 |      -196 |        28 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |        28 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        54 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        82 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        28 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        28 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       214 |       226 |       230 |       233 |       238 |       259 |       288 |      4258 |
|                  jbird                   |       140 |       151 |       154 |       156 |       159 |       171 |       189 |      6328 |
|                    Δ                     |       -74 |       -75 |       -76 |       -77 |       -79 |       -88 |       -99 |      2070 |
|              Improvement %               |        35 |        33 |        33 |        33 |        33 |        34 |        34 |      2070 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       216 |       228 |       232 |       235 |       240 |       259 |       284 |      4258 |
|                  jbird                   |       141 |       153 |       156 |       158 |       161 |       169 |       192 |      6328 |
|                    Δ                     |       -75 |       -75 |       -76 |       -77 |       -79 |       -90 |       -92 |      2070 |
|              Improvement %               |        35 |        33 |        33 |        33 |        33 |        35 |        32 |      2070 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4675 |      4423 |      4359 |      4287 |      4195 |      3869 |      3469 |      4258 |
|                  jbird                   |      7168 |      6615 |      6511 |      6403 |      6299 |      5847 |      5288 |      6328 |
|                    Δ                     |      2493 |      2192 |      2152 |      2116 |      2104 |      1978 |      1819 |      2070 |
|              Improvement %               |        53 |        50 |        49 |        49 |        50 |        51 |        52 |      2070 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      4258 |
|                  jbird                   |        24 |        24 |        24 |        24 |        25 |        25 |        25 |      6328 |
|                    Δ                     |         0 |         0 |         0 |         0 |         1 |         1 |         1 |      2070 |
|              Improvement %               |         0 |         0 |         0 |         0 |        -4 |        -4 |        -4 |      2070 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4258 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6328 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2070 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2070 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4258 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6328 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2070 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2070 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4258 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6328 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2070 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2070 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4258 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      6328 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      2070 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      2070 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6437 |      6439 |      6443 |      6443 |      6459 |      6664 |      6769 |      4258 |
|                  jbird                   |      4095 |      4121 |      4123 |      4147 |      4147 |      4276 |      4372 |      6328 |
|                    Δ                     |     -2342 |     -2318 |     -2320 |     -2296 |     -2312 |     -2388 |     -2397 |      2070 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        35 |      2070 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4258 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6328 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2070 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2070 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1152 |      1206 |      1227 |      1261 |      1291 |      1378 |      1514 |       807 |
|                  jbird                   |        88 |        96 |        99 |       101 |       101 |       112 |       152 |      9769 |
|                    Δ                     |     -1064 |     -1110 |     -1128 |     -1160 |     -1190 |     -1266 |     -1362 |      8962 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        90 |      8962 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1154 |      1208 |      1229 |      1263 |      1292 |      1381 |      1509 |       807 |
|                  jbird                   |        90 |        98 |       101 |       103 |       103 |       109 |       156 |      9769 |
|                    Δ                     |     -1064 |     -1110 |     -1128 |     -1160 |     -1189 |     -1272 |     -1353 |      8962 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        90 |      8962 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       868 |       829 |       815 |       794 |       775 |       726 |       660 |       807 |
|                  jbird                   |     11380 |     10423 |     10127 |      9911 |      9863 |      8959 |      6577 |      9769 |
|                    Δ                     |     10512 |      9594 |      9312 |      9117 |      9088 |      8233 |      5917 |      8962 |
|              Improvement %               |      1211 |      1157 |      1143 |      1148 |      1173 |      1134 |       897 |      8962 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |       807 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      9769 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |      8962 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      8962 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       807 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9769 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8962 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8962 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       807 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9769 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8962 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8962 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       807 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9769 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      8962 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      8962 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       807 |
|                  jbird                   |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      9769 |
|                    Δ                     |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      8962 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |      8962 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     38798 |     38830 |     38830 |     38830 |     38830 |     39485 |     41583 |       807 |
|                  jbird                   |      2708 |      2710 |      2710 |      2710 |      2710 |      2726 |      2972 |      9769 |
|                    Δ                     |    -36090 |    -36120 |    -36120 |    -36120 |    -36120 |    -36759 |    -38611 |      8962 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      8962 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       807 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9769 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      8962 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      8962 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     27995 |     28230 |     28377 |     28918 |     30605 |     31395 |     31395 |        35 |
|                  jbird                   |      8301 |      8479 |      8528 |      8602 |      8651 |      9314 |      9387 |       117 |
|                    Δ                     |    -19694 |    -19751 |    -19849 |    -20316 |    -21954 |    -22081 |    -22008 |        82 |
|              Improvement %               |        70 |        70 |        70 |        70 |        72 |        70 |        70 |        82 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     27991 |     28213 |     28361 |     28918 |     30589 |     31386 |     31386 |        35 |
|                  jbird                   |      8299 |      8479 |      8528 |      8602 |      8651 |      9314 |      9388 |       117 |
|                    Δ                     |    -19692 |    -19734 |    -19833 |    -20316 |    -21938 |    -22072 |    -21998 |        82 |
|              Improvement %               |        70 |        70 |        70 |        70 |        72 |        70 |        70 |        82 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        35 |        35 |        35 |        33 |        32 |        32 |        35 |
|                  jbird                   |       120 |       118 |       117 |       116 |       116 |       107 |       107 |       117 |
|                    Δ                     |        84 |        83 |        82 |        81 |        83 |        75 |        75 |        82 |
|              Improvement %               |       233 |       237 |       234 |       231 |       252 |       234 |       234 |        82 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        33 |        33 |        33 |        33 |        33 |        33 |        35 |
|                  jbird                   |        34 |        36 |        36 |        36 |        36 |        36 |        36 |       117 |
|                    Δ                     |         2 |         3 |         3 |         3 |         3 |         3 |         3 |        82 |
|              Improvement %               |        -6 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        82 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       117 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       117 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        35 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       117 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        82 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        82 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        35 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       117 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        82 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |        82 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       855 |       855 |       855 |       855 |       855 |       855 |       855 |        35 |
|                  jbird                   |       267 |       267 |       267 |       267 |       267 |       272 |       272 |       117 |
|                    Δ                     |      -588 |      -588 |      -588 |      -588 |      -588 |      -583 |      -583 |        82 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        68 |        68 |        82 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        35 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       117 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        82 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        82 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       742 |       771 |       781 |       796 |       821 |       864 |      1171 |      1261 |
|                  jbird                   |        67 |        73 |        74 |        75 |        76 |        80 |       114 |     12848 |
|                    Δ                     |      -675 |      -698 |      -707 |      -721 |      -745 |      -784 |     -1057 |     11587 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        90 |     11587 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       744 |       773 |       782 |       797 |       823 |       867 |      1173 |      1261 |
|                  jbird                   |        69 |        75 |        76 |        77 |        78 |        83 |       118 |     12848 |
|                    Δ                     |      -675 |      -698 |      -706 |      -720 |      -745 |      -784 |     -1055 |     11587 |
|              Improvement %               |        91 |        90 |        90 |        90 |        91 |        90 |        90 |     11587 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1348 |      1298 |      1282 |      1258 |      1219 |      1157 |       854 |      1261 |
|                  jbird                   |     14981 |     13775 |     13495 |     13335 |     13199 |     12455 |      8772 |     12848 |
|                    Δ                     |     13633 |     12477 |     12213 |     12077 |     11980 |     11298 |      7918 |     11587 |
|              Improvement %               |      1011 |       961 |       953 |       960 |       983 |       976 |       927 |     11587 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1261 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     12848 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     11587 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     11587 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1261 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12848 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11587 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11587 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1261 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12848 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11587 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11587 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1261 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12848 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     11587 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     11587 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1261 |
|                  jbird                   |       576 |       576 |       576 |       576 |       576 |       576 |       576 |     12848 |
|                    Δ                     |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |     11587 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |     11587 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     23313 |     23314 |     23314 |     23314 |     23331 |     23708 |     25555 |      1261 |
|                  jbird                   |      1993 |      1994 |      1994 |      1994 |      1994 |      2009 |      2218 |     12848 |
|                    Δ                     |    -21320 |    -21320 |    -21320 |    -21320 |    -21337 |    -21699 |    -23337 |     11587 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        92 |        91 |     11587 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1261 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12848 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     11587 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     11587 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       422 |       435 |       439 |       445 |       561 |       596 |       616 |      2167 |
|                  jbird                   |        44 |        48 |        49 |        50 |        50 |        59 |        90 |     18911 |
|                    Δ                     |      -378 |      -387 |      -390 |      -395 |      -511 |      -537 |      -526 |     16744 |
|              Improvement %               |        90 |        89 |        89 |        89 |        91 |        90 |        85 |     16744 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       424 |       437 |       441 |       447 |       563 |       599 |       622 |      2167 |
|                  jbird                   |        46 |        50 |        51 |        52 |        52 |        57 |        93 |     18911 |
|                    Δ                     |      -378 |      -387 |      -390 |      -395 |      -511 |      -542 |      -529 |     16744 |
|              Improvement %               |        89 |        89 |        88 |        88 |        91 |        90 |        85 |     16744 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2369 |      2301 |      2279 |      2247 |      1782 |      1677 |      1623 |      2167 |
|                  jbird                   |     22663 |     20751 |     20575 |     20159 |     19823 |     17071 |     11075 |     18911 |
|                    Δ                     |     20294 |     18450 |     18296 |     17912 |     18041 |     15394 |      9452 |     16744 |
|              Improvement %               |       857 |       802 |       803 |       797 |      1012 |       918 |       582 |     16744 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      2167 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     18911 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     16744 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     16744 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2167 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18911 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16744 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2167 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18911 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16744 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16744 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2167 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     18911 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     16744 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16744 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2167 |
|                  jbird                   |       286 |       286 |       286 |       286 |       286 |       286 |       286 |     18911 |
|                    Δ                     |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |     16744 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |     16744 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11917 |     11919 |     11919 |     11919 |     11928 |     12108 |     13011 |      2167 |
|                  jbird                   |      1302 |      1303 |      1303 |      1303 |      1303 |      1304 |      1373 |     18911 |
|                    Δ                     |    -10615 |    -10616 |    -10616 |    -10616 |    -10625 |    -10804 |    -11638 |     16744 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     16744 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2167 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     18911 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     16744 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16744 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     31875 |     35839 |     36127 |     36511 |     37887 |     40127 |     64166 |     24951 |
|                  jbird                   |      7958 |      8751 |      8879 |      9007 |      9127 |      9423 |     28458 |     78880 |
|                    Δ                     |    -23917 |    -27088 |    -27248 |    -27504 |    -28760 |    -30704 |    -35708 |     53929 |
|              Improvement %               |        75 |        76 |        75 |        75 |        76 |        77 |        56 |     53929 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        38 |        38 |        38 |        40 |        42 |        56 |     24951 |
|                  jbird                   |        10 |        11 |        11 |        11 |        11 |        12 |        23 |     78880 |
|                    Δ                     |       -24 |       -27 |       -27 |       -27 |       -29 |       -30 |       -33 |     53929 |
|              Improvement %               |        71 |        71 |        71 |        71 |        72 |        71 |        59 |     53929 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        28 |        28 |        27 |        26 |        25 |        16 |     24951 |
|                  jbird                   |       126 |       114 |       113 |       111 |       110 |       106 |        35 |     78880 |
|                    Δ                     |        95 |        86 |        85 |        84 |        84 |        81 |        19 |     53929 |
|              Improvement %               |       306 |       307 |       304 |       311 |       323 |       324 |       119 |     53929 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |     24951 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     78880 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |     53929 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |     53929 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24951 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78880 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     53929 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     53929 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24951 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     78880 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     53929 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     53929 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     24951 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     78880 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     53929 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     53929 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     24951 |
|                  jbird                   |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     78880 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     53929 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     53929 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1000 |      1000 |      1002 |      1002 |      1002 |      1020 |      1073 |     24951 |
|                  jbird                   |       213 |       213 |       213 |       213 |       214 |       218 |       245 |     78880 |
|                    Δ                     |      -787 |      -787 |      -789 |      -789 |      -788 |      -802 |      -828 |     53929 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        77 |     53929 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     24951 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     78880 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     53929 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     53929 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2944 |      3011 |      3035 |      3123 |      3154 |      3232 |      3292 |       326 |
|                  jbird                   |      1664 |      1723 |      1741 |      1755 |      1768 |      1862 |      1936 |       573 |
|                    Δ                     |     -1280 |     -1288 |     -1294 |     -1368 |     -1386 |     -1370 |     -1356 |       247 |
|              Improvement %               |        43 |        43 |        43 |        44 |        44 |        42 |        41 |       247 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2946 |      3011 |      3037 |      3125 |      3154 |      3234 |      3300 |       326 |
|                  jbird                   |      1666 |      1725 |      1742 |      1757 |      1768 |      1855 |      1939 |       573 |
|                    Δ                     |     -1280 |     -1286 |     -1295 |     -1368 |     -1386 |     -1379 |     -1361 |       247 |
|              Improvement %               |        43 |        43 |        43 |        44 |        44 |        43 |        41 |       247 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       340 |       332 |       329 |       320 |       317 |       310 |       304 |       326 |
|                  jbird                   |       601 |       581 |       574 |       570 |       566 |       537 |       517 |       573 |
|                    Δ                     |       261 |       249 |       245 |       250 |       249 |       227 |       213 |       247 |
|              Improvement %               |        77 |        75 |        74 |        78 |        79 |        73 |        70 |       247 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       326 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |       573 |
|                    Δ                     |         2 |         0 |         0 |         0 |         0 |         0 |         0 |       247 |
|              Improvement %               |        -8 |         0 |         0 |         0 |         0 |         0 |         0 |       247 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       326 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       573 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       247 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       247 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       326 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       573 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       247 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       247 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       326 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       573 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       247 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       247 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       326 |
|                  jbird                   |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |       573 |
|                    Δ                     |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |       247 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       247 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        75 |        75 |        75 |        75 |        77 |        78 |       326 |
|                  jbird                   |        42 |        42 |        43 |        43 |        43 |        44 |        44 |       573 |
|                    Δ                     |       -33 |       -33 |       -32 |       -32 |       -32 |       -33 |       -34 |       247 |
|              Improvement %               |        44 |        44 |        43 |        43 |        43 |        43 |        44 |       247 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       326 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       573 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       247 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       247 |

<p>
</details>

