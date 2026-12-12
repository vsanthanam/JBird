
## Comparing results between 'foundation' and 'jbird'

```
Host 'Varuns-MacBook-Pro.local' with 18 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 27.2.0: Wed Oct 28 21:51:24 PDT 2026; root:xnu-13432.41.4~62/RELEASE_ARM64_T6050
```
## DecodeBenchmarks

### Decode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3347 |      3516 |      3582 |      3627 |      3672 |      4358 |      5122 |       278 |
|                  jbird                   |      2192 |      2308 |      2335 |      2359 |      2388 |      3054 |      8986 |       421 |
|                    Δ                     |     -1155 |     -1208 |     -1247 |     -1268 |     -1284 |     -1304 |      3864 |       143 |
|              Improvement %               |        35 |        34 |        35 |        35 |        35 |        30 |       -75 |       143 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3349 |      3516 |      3580 |      3629 |      3670 |      4366 |      5127 |       278 |
|                  jbird                   |      2194 |      2308 |      2335 |      2361 |      2388 |      2712 |      3342 |       421 |
|                    Δ                     |     -1155 |     -1208 |     -1245 |     -1268 |     -1282 |     -1654 |     -1785 |       143 |
|              Improvement %               |        34 |        34 |        35 |        35 |        35 |        38 |        35 |       143 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       299 |       284 |       279 |       276 |       272 |       230 |       195 |       278 |
|                  jbird                   |       456 |       434 |       429 |       424 |       419 |       328 |       111 |       421 |
|                    Δ                     |       157 |       150 |       150 |       148 |       147 |        98 |       -84 |       143 |
|              Improvement %               |        53 |        53 |        54 |        54 |        54 |        43 |       -43 |       143 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       278 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       421 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       143 |
|              Improvement %               |        -8 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       143 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       278 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       421 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       143 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       143 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       278 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       421 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       143 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       143 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       278 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       421 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       143 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       143 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       278 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       421 |
|                    Δ                     |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |       143 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       143 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       105 |       105 |       105 |       105 |       105 |       108 |       109 |       278 |
|                  jbird                   |        65 |        65 |        66 |        66 |        66 |        66 |        69 |       421 |
|                    Δ                     |       -40 |       -40 |       -39 |       -39 |       -39 |       -42 |       -40 |       143 |
|              Improvement %               |        38 |        38 |        37 |        37 |        37 |        39 |        37 |       143 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       278 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       421 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       143 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       143 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       825 |       900 |       925 |       954 |      1039 |      1120 |      1159 |      1061 |
|                  jbird                   |       541 |       580 |       587 |       596 |       609 |       643 |      6758 |      1680 |
|                    Δ                     |      -284 |      -320 |      -338 |      -358 |      -430 |      -477 |      5599 |       619 |
|              Improvement %               |        34 |        36 |        37 |        38 |        41 |        43 |      -483 |       619 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       827 |       902 |       925 |       956 |      1041 |      1119 |      1154 |      1061 |
|                  jbird                   |       543 |       581 |       589 |       598 |       608 |       644 |       758 |      1680 |
|                    Δ                     |      -284 |      -321 |      -336 |      -358 |      -433 |      -475 |      -396 |       619 |
|              Improvement %               |        34 |        36 |        36 |        37 |        42 |        42 |        34 |       619 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1212 |      1111 |      1082 |      1048 |       962 |       893 |       863 |      1061 |
|                  jbird                   |      1848 |      1727 |      1704 |      1678 |      1643 |      1556 |       148 |      1680 |
|                    Δ                     |       636 |       616 |       622 |       630 |       681 |       663 |      -715 |       619 |
|              Improvement %               |        52 |        55 |        57 |        60 |        71 |        74 |       -83 |       619 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1061 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      1680 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       619 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       619 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1061 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1680 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       619 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       619 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1061 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1680 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       619 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       619 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1061 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1680 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       619 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       619 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1061 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1680 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |       619 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       619 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        27 |        27 |      1061 |
|                  jbird                   |        16 |        16 |        16 |        16 |        17 |        17 |        17 |      1680 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |        -9 |       -10 |       -10 |       619 |
|              Improvement %               |        38 |        38 |        38 |        38 |        35 |        37 |        37 |       619 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1061 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1680 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       619 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       619 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1606 |      1737 |      1802 |      1967 |      2126 |      2372 |      2438 |       534 |
|                  jbird                   |      1081 |      1161 |      1177 |      1193 |      1214 |      1300 |      7683 |       840 |
|                    Δ                     |      -525 |      -576 |      -625 |      -774 |      -912 |     -1072 |      5245 |       306 |
|              Improvement %               |        33 |        33 |        35 |        39 |        43 |        45 |      -215 |       306 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1607 |      1739 |      1801 |      1971 |      2124 |      2374 |      2440 |       534 |
|                  jbird                   |      1083 |      1163 |      1179 |      1193 |      1217 |      1303 |      1482 |       840 |
|                    Δ                     |      -524 |      -576 |      -622 |      -778 |      -907 |     -1071 |      -958 |       306 |
|              Improvement %               |        33 |        33 |        35 |        39 |        43 |        45 |        39 |       306 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       623 |       576 |       555 |       509 |       471 |       422 |       410 |       534 |
|                  jbird                   |       925 |       861 |       850 |       839 |       824 |       769 |       130 |       840 |
|                    Δ                     |       302 |       285 |       295 |       330 |       353 |       347 |      -280 |       306 |
|              Improvement %               |        48 |        49 |        53 |        65 |        75 |        82 |       -68 |       306 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       534 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       840 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       306 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       306 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       534 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       840 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       306 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       306 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       534 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       840 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       306 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       306 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       534 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       840 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       306 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       306 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       534 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       840 |
|                    Δ                     |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |       306 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       306 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        51 |        51 |        51 |        52 |        52 |        53 |        54 |       534 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       840 |
|                    Δ                     |       -18 |       -18 |       -18 |       -19 |       -19 |       -19 |       -20 |       306 |
|              Improvement %               |        35 |        35 |        35 |        37 |        37 |        36 |        37 |       306 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       534 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       840 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       306 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       306 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        18 |        18 |        19 |        19 |        56 |
|                  jbird                   |        11 |        12 |        12 |        12 |        12 |        12 |        12 |        86 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -7 |        -7 |        30 |
|              Improvement %               |        35 |        33 |        33 |        33 |        33 |        37 |        37 |        30 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        18 |        18 |        19 |        19 |        56 |
|                  jbird                   |        11 |        12 |        12 |        12 |        12 |        12 |        12 |        86 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -7 |        -7 |        30 |
|              Improvement %               |        35 |        33 |        33 |        33 |        33 |        37 |        37 |        30 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        56 |        56 |        55 |        54 |        51 |        51 |        56 |
|                  jbird                   |        88 |        87 |        86 |        85 |        84 |        80 |        80 |        86 |
|                    Δ                     |        30 |        31 |        30 |        30 |        30 |        29 |        29 |        30 |
|              Improvement %               |        52 |        55 |        54 |        55 |        56 |        57 |        57 |        30 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        36 |        36 |        36 |        36 |        36 |        36 |        56 |
|                  jbird                   |        38 |        41 |        41 |        41 |        41 |        41 |        41 |        86 |
|                    Δ                     |         3 |         5 |         5 |         5 |         5 |         5 |         5 |        30 |
|              Improvement %               |        -9 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |        30 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        56 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        86 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        30 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        30 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        56 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        86 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        30 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        30 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        56 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        86 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        30 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        30 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        56 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        86 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        30 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |        30 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       514 |       514 |       514 |       514 |       515 |       524 |       524 |        56 |
|                  jbird                   |       326 |       326 |       327 |       327 |       328 |       333 |       333 |        86 |
|                    Δ                     |      -188 |      -188 |      -187 |      -187 |      -187 |      -191 |      -191 |        30 |
|              Improvement %               |        37 |        37 |        36 |        36 |        36 |        36 |        36 |        30 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        56 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        86 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        30 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        30 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       205 |       222 |       226 |       231 |       242 |       272 |       307 |      4315 |
|                  jbird                   |       138 |       148 |       149 |       152 |       158 |       178 |       314 |      6471 |
|                    Δ                     |       -67 |       -74 |       -77 |       -79 |       -84 |       -94 |         7 |      2156 |
|              Improvement %               |        33 |        33 |        34 |        34 |        35 |        35 |        -2 |      2156 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       206 |       224 |       228 |       234 |       243 |       274 |       308 |      4315 |
|                  jbird                   |       139 |       149 |       151 |       154 |       161 |       178 |       316 |      6471 |
|                    Δ                     |       -67 |       -75 |       -77 |       -80 |       -82 |       -96 |         8 |      2156 |
|              Improvement %               |        33 |        33 |        34 |        34 |        34 |        35 |        -3 |      2156 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4887 |      4511 |      4423 |      4323 |      4143 |      3683 |      3262 |      4315 |
|                  jbird                   |      7262 |      6779 |      6699 |      6563 |      6327 |      5607 |      3184 |      6471 |
|                    Δ                     |      2375 |      2268 |      2276 |      2240 |      2184 |      1924 |       -78 |      2156 |
|              Improvement %               |        49 |        50 |        51 |        52 |        53 |        52 |        -2 |      2156 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      4315 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      6471 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2156 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4315 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6471 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2156 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4315 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6471 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2156 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2156 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4315 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6471 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2156 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2156 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4315 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      6471 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      2156 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      2156 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6443 |      6447 |      6447 |      6451 |      6463 |      6701 |      6766 |      4315 |
|                  jbird                   |      4114 |      4116 |      4123 |      4123 |      4133 |      4276 |      4352 |      6471 |
|                    Δ                     |     -2329 |     -2331 |     -2324 |     -2328 |     -2330 |     -2425 |     -2414 |      2156 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        36 |      2156 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4315 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6471 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2156 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2156 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1099 |      1187 |      1222 |      1262 |      1326 |      1535 |      1608 |       806 |
|                  jbird                   |        86 |        94 |        97 |       101 |       105 |       118 |       206 |      9844 |
|                    Δ                     |     -1013 |     -1093 |     -1125 |     -1161 |     -1221 |     -1417 |     -1402 |      9038 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        87 |      9038 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1100 |      1189 |      1222 |      1262 |      1327 |      1537 |      1615 |       806 |
|                  jbird                   |        88 |        96 |        99 |       103 |       107 |       117 |       208 |      9844 |
|                    Δ                     |     -1012 |     -1093 |     -1123 |     -1159 |     -1220 |     -1420 |     -1407 |      9038 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        87 |      9038 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       910 |       843 |       819 |       793 |       755 |       652 |       622 |       806 |
|                  jbird                   |     11600 |     10631 |     10319 |      9911 |      9527 |      8463 |      4855 |      9844 |
|                    Δ                     |     10690 |      9788 |      9500 |      9118 |      8772 |      7811 |      4233 |      9038 |
|              Improvement %               |      1175 |      1161 |      1160 |      1150 |      1162 |      1198 |       681 |      9038 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |       806 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      9844 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9038 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       806 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9844 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9038 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       806 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9844 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9038 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9038 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       806 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9844 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      9038 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9038 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       806 |
|                  jbird                   |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      9844 |
|                    Δ                     |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      9038 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |      9038 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     38919 |     38928 |     38928 |     38961 |     38961 |     39617 |     41732 |       806 |
|                  jbird                   |      2709 |      2710 |      2710 |      2710 |      2710 |      2726 |      2972 |      9844 |
|                    Δ                     |    -36210 |    -36218 |    -36218 |    -36251 |    -36251 |    -36891 |    -38760 |      9038 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      9038 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       806 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9844 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      9038 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9038 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     27748 |     28164 |     28492 |     28721 |     29082 |     29429 |     29429 |        36 |
|                  jbird                   |      8194 |      8319 |      8380 |      8438 |      8511 |      8651 |      8690 |       120 |
|                    Δ                     |    -19554 |    -19845 |    -20112 |    -20283 |    -20571 |    -20778 |    -20739 |        84 |
|              Improvement %               |        70 |        70 |        71 |        71 |        71 |        71 |        70 |        84 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     27731 |     28164 |     28475 |     28705 |     29065 |     29423 |     29423 |        36 |
|                  jbird                   |      8188 |      8315 |      8380 |      8438 |      8511 |      8651 |      8688 |       120 |
|                    Δ                     |    -19543 |    -19849 |    -20095 |    -20267 |    -20554 |    -20772 |    -20735 |        84 |
|              Improvement %               |        70 |        70 |        71 |        71 |        71 |        71 |        70 |        84 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        35 |        35 |        35 |        34 |        34 |        34 |        36 |
|                  jbird                   |       122 |       120 |       119 |       119 |       118 |       116 |       115 |       120 |
|                    Δ                     |        86 |        85 |        84 |        84 |        84 |        82 |        81 |        84 |
|              Improvement %               |       239 |       243 |       240 |       240 |       247 |       241 |       238 |        84 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        36 |
|                  jbird                   |        33 |        35 |        35 |        35 |        35 |        35 |        35 |       120 |
|                    Δ                     |         1 |         3 |         3 |         3 |         3 |         3 |         3 |        84 |
|              Improvement %               |        -3 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        84 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        36 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       120 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        84 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        84 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        36 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       120 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        84 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        84 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        36 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       120 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        84 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        84 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        36 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       120 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        84 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |        84 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       859 |       859 |       859 |       859 |       859 |       859 |       859 |        36 |
|                  jbird                   |       268 |       268 |       268 |       268 |       268 |       273 |       273 |       120 |
|                    Δ                     |      -591 |      -591 |      -591 |      -591 |      -591 |      -586 |      -586 |        84 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        68 |        68 |        84 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        36 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       120 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        84 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        84 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       704 |       765 |       790 |       824 |       859 |       931 |       963 |      1248 |
|                  jbird                   |        66 |        72 |        74 |        75 |        77 |        88 |       171 |     12927 |
|                    Δ                     |      -638 |      -693 |      -716 |      -749 |      -782 |      -843 |      -792 |     11679 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        91 |        82 |     11679 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       705 |       767 |       792 |       825 |       861 |       932 |       965 |      1248 |
|                  jbird                   |        67 |        74 |        75 |        77 |        79 |        89 |       173 |     12927 |
|                    Δ                     |      -638 |      -693 |      -717 |      -748 |      -782 |      -843 |      -792 |     11679 |
|              Improvement %               |        90 |        90 |        91 |        91 |        91 |        90 |        82 |     11679 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1421 |      1308 |      1266 |      1213 |      1165 |      1075 |      1038 |      1248 |
|                  jbird                   |     15248 |     13863 |     13583 |     13335 |     12983 |     11423 |      5845 |     12927 |
|                    Δ                     |     13827 |     12555 |     12317 |     12122 |     11818 |     10348 |      4807 |     11679 |
|              Improvement %               |       973 |       960 |       973 |       999 |      1014 |       963 |       463 |     11679 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1248 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |     12927 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |     11679 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |     11679 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1248 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12927 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11679 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11679 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1248 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12927 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11679 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11679 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1248 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12927 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     11679 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     11679 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1248 |
|                  jbird                   |       576 |       576 |       576 |       576 |       576 |       576 |       576 |     12927 |
|                    Δ                     |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |     11679 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |     11679 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     23382 |     23396 |     23396 |     23396 |     23413 |     23773 |     25642 |      1248 |
|                  jbird                   |      1994 |      1995 |      1995 |      1995 |      1995 |      2010 |      2183 |     12927 |
|                    Δ                     |    -21388 |    -21401 |    -21401 |    -21401 |    -21418 |    -21763 |    -23459 |     11679 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        92 |        91 |     11679 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1248 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     12927 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     11679 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     11679 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       391 |       425 |       436 |       456 |       481 |       519 |       544 |      2243 |
|                  jbird                   |        47 |        48 |        51 |        51 |        53 |        62 |       128 |     18522 |
|                    Δ                     |      -344 |      -377 |      -385 |      -405 |      -428 |      -457 |      -416 |     16279 |
|              Improvement %               |        88 |        89 |        88 |        89 |        89 |        88 |        76 |     16279 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       392 |       427 |       438 |       457 |       482 |       521 |       544 |      2243 |
|                  jbird                   |        49 |        50 |        52 |        53 |        55 |        64 |       130 |     18522 |
|                    Δ                     |      -343 |      -377 |      -386 |      -404 |      -427 |      -457 |      -414 |     16279 |
|              Improvement %               |        88 |        88 |        88 |        88 |        89 |        88 |        76 |     16279 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2559 |      2355 |      2293 |      2193 |      2081 |      1926 |      1840 |      2243 |
|                  jbird                   |     21220 |     20767 |     19807 |     19599 |     18911 |     16023 |      7812 |     18522 |
|                    Δ                     |     18661 |     18412 |     17514 |     17406 |     16830 |     14097 |      5972 |     16279 |
|              Improvement %               |       729 |       782 |       764 |       794 |       809 |       732 |       325 |     16279 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      2243 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     18522 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16279 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2243 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18522 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16279 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2243 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18522 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16279 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16279 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2243 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     18522 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     16279 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16279 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2243 |
|                  jbird                   |       286 |       286 |       286 |       286 |       286 |       286 |       286 |     18522 |
|                    Δ                     |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |     16279 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |     16279 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11951 |     11952 |     11952 |     11952 |     11969 |     12141 |     13076 |      2243 |
|                  jbird                   |      1303 |      1304 |      1304 |      1304 |      1304 |      1313 |      1375 |     18522 |
|                    Δ                     |    -10648 |    -10648 |    -10648 |    -10648 |    -10665 |    -10828 |    -11701 |     16279 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     16279 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2243 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     18522 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     16279 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16279 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     31750 |     33855 |     34559 |     36031 |     36735 |     46879 |    104833 |     26046 |
|                  jbird                   |      8000 |      8631 |      8839 |      9167 |      9711 |     10879 |     43250 |     80581 |
|                    Δ                     |    -23750 |    -25224 |    -25720 |    -26864 |    -27024 |    -36000 |    -61583 |     54535 |
|              Improvement %               |        75 |        75 |        74 |        75 |        74 |        77 |        59 |     54535 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        36 |        36 |        38 |        39 |        49 |       107 |     26046 |
|                  jbird                   |        10 |        10 |        11 |        11 |        12 |        13 |        43 |     80581 |
|                    Δ                     |       -23 |       -26 |       -25 |       -27 |       -27 |       -36 |       -64 |     54535 |
|              Improvement %               |        70 |        72 |        69 |        71 |        69 |        73 |        60 |     54535 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        30 |        29 |        28 |        27 |        21 |        10 |     26046 |
|                  jbird                   |       125 |       116 |       113 |       109 |       103 |        92 |        23 |     80581 |
|                    Δ                     |        94 |        86 |        84 |        81 |        76 |        71 |        13 |     54535 |
|              Improvement %               |       303 |       287 |       290 |       289 |       281 |       338 |       130 |     54535 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     26046 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     80581 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     54535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     54535 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26046 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80581 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     54535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     54535 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     26046 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     80581 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     54535 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     54535 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     26046 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     80581 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     54535 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     54535 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     26046 |
|                  jbird                   |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     80581 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     54535 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     54535 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1002 |      1002 |      1004 |      1005 |      1005 |      1021 |      1077 |     26046 |
|                  jbird                   |       214 |       214 |       214 |       214 |       215 |       219 |       255 |     80581 |
|                    Δ                     |      -788 |      -788 |      -790 |      -791 |      -790 |      -802 |      -822 |     54535 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        76 |     54535 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     26046 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     80581 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     54535 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     54535 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2677 |      2806 |      2855 |      2902 |      2943 |      3090 |      3139 |       350 |
|                  jbird                   |      1608 |      1741 |      1786 |      1812 |      1834 |      1932 |      2027 |       561 |
|                    Δ                     |     -1069 |     -1065 |     -1069 |     -1090 |     -1109 |     -1158 |     -1112 |       211 |
|              Improvement %               |        40 |        38 |        37 |        38 |        38 |        37 |        35 |       211 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2679 |      2808 |      2857 |      2904 |      2945 |      3092 |      3133 |       350 |
|                  jbird                   |      1610 |      1743 |      1786 |      1814 |      1834 |      1930 |      2031 |       561 |
|                    Δ                     |     -1069 |     -1065 |     -1071 |     -1090 |     -1111 |     -1162 |     -1102 |       211 |
|              Improvement %               |        40 |        38 |        37 |        38 |        38 |        38 |        35 |       211 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       374 |       357 |       350 |       345 |       340 |       324 |       319 |       350 |
|                  jbird                   |       622 |       574 |       560 |       552 |       545 |       518 |       493 |       561 |
|                    Δ                     |       248 |       217 |       210 |       207 |       205 |       194 |       174 |       211 |
|              Improvement %               |        66 |        61 |        60 |        60 |        60 |        60 |        55 |       211 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       350 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       561 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       211 |
|              Improvement %               |        -9 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       211 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       350 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       211 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       211 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       350 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       561 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       211 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       211 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       350 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       561 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       211 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       211 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       350 |
|                  jbird                   |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |       561 |
|                    Δ                     |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |       211 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       211 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        75 |        75 |        75 |        75 |        77 |        78 |       350 |
|                  jbird                   |        44 |        44 |        44 |        44 |        44 |        45 |        46 |       561 |
|                    Δ                     |       -31 |       -31 |       -31 |       -31 |       -31 |       -32 |       -32 |       211 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        42 |        41 |       211 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       350 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       561 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       211 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       211 |

<p>
</details>

