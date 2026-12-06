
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
|                foundation                |      3334 |      3508 |      3557 |      3611 |      3668 |      3817 |      3832 |       281 |
|                  jbird                   |      2168 |      2261 |      2281 |      2306 |      2329 |      3551 |      4655 |       431 |
|                    Δ                     |     -1166 |     -1247 |     -1276 |     -1305 |     -1339 |      -266 |       823 |       150 |
|              Improvement %               |        35 |        36 |        36 |        36 |        37 |         7 |       -21 |       150 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3335 |      3508 |      3557 |      3613 |      3672 |      3824 |      3837 |       281 |
|                  jbird                   |      2170 |      2261 |      2284 |      2306 |      2333 |      3553 |      4661 |       431 |
|                    Δ                     |     -1165 |     -1247 |     -1273 |     -1307 |     -1339 |      -271 |       824 |       150 |
|              Improvement %               |        35 |        36 |        36 |        36 |        36 |         7 |       -21 |       150 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       300 |       285 |       281 |       277 |       273 |       262 |       261 |       281 |
|                  jbird                   |       461 |       443 |       438 |       434 |       429 |       282 |       215 |       431 |
|                    Δ                     |       161 |       158 |       157 |       157 |       156 |        20 |       -46 |       150 |
|              Improvement %               |        54 |        55 |        56 |        57 |        57 |         8 |       -18 |       150 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       281 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       431 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       150 |
|              Improvement %               |        -8 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       150 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       281 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       431 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       150 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       150 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       281 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       431 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       150 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       150 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       281 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       431 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       150 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       150 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       281 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       431 |
|                    Δ                     |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |       150 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       150 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       103 |       103 |       103 |       103 |       103 |       106 |       108 |       281 |
|                  jbird                   |        65 |        65 |        65 |        65 |        65 |        66 |        68 |       431 |
|                    Δ                     |       -38 |       -38 |       -38 |       -38 |       -38 |       -40 |       -40 |       150 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        38 |        37 |       150 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       281 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       431 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       150 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       150 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       817 |       886 |       909 |       947 |      1003 |      1072 |      1195 |      1079 |
|                  jbird                   |       540 |       587 |       610 |       643 |       655 |       688 |      6763 |      1607 |
|                    Δ                     |      -277 |      -299 |      -299 |      -304 |      -348 |      -384 |      5568 |       528 |
|              Improvement %               |        34 |        34 |        33 |        32 |        35 |        36 |      -466 |       528 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       819 |       888 |       910 |       948 |      1002 |      1079 |      1197 |      1079 |
|                  jbird                   |       541 |       589 |       611 |       644 |       656 |       689 |      1246 |      1607 |
|                    Δ                     |      -278 |      -299 |      -299 |      -304 |      -346 |      -390 |        49 |       528 |
|              Improvement %               |        34 |        34 |        33 |        32 |        35 |        36 |        -4 |       528 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1224 |      1129 |      1101 |      1056 |       997 |       933 |       837 |      1079 |
|                  jbird                   |      1853 |      1705 |      1640 |      1557 |      1528 |      1454 |       148 |      1607 |
|                    Δ                     |       629 |       576 |       539 |       501 |       531 |       521 |      -689 |       528 |
|              Improvement %               |        51 |        51 |        49 |        47 |        53 |        56 |       -82 |       528 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1079 |
|                  jbird                   |        24 |        24 |        24 |        25 |        25 |        25 |        25 |      1607 |
|                    Δ                     |         1 |         0 |         0 |         1 |         1 |         1 |         1 |       528 |
|              Improvement %               |        -4 |         0 |         0 |        -4 |        -4 |        -4 |        -4 |       528 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1079 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1607 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       528 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       528 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1079 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1607 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       528 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       528 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1079 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1607 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       528 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       528 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1079 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1607 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |       528 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       528 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        27 |        27 |      1079 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1607 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       -10 |       528 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        37 |        37 |       528 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1079 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1607 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       528 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       528 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1636 |      1751 |      1785 |      1810 |      1844 |      2000 |      2046 |       558 |
|                  jbird                   |      1052 |      1141 |      1162 |      1198 |      1241 |      1326 |      7438 |       844 |
|                    Δ                     |      -584 |      -610 |      -623 |      -612 |      -603 |      -674 |      5392 |       286 |
|              Improvement %               |        36 |        35 |        35 |        34 |        33 |        34 |      -264 |       286 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1638 |      1753 |      1785 |      1810 |      1845 |      2000 |      2048 |       558 |
|                  jbird                   |      1053 |      1143 |      1163 |      1199 |      1242 |      1328 |      1390 |       844 |
|                    Δ                     |      -585 |      -610 |      -622 |      -611 |      -603 |      -672 |      -658 |       286 |
|              Improvement %               |        36 |        35 |        35 |        34 |        33 |        34 |        32 |       286 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       611 |       571 |       560 |       552 |       542 |       500 |       489 |       558 |
|                  jbird                   |       951 |       877 |       861 |       834 |       806 |       754 |       134 |       844 |
|                    Δ                     |       340 |       306 |       301 |       282 |       264 |       254 |      -355 |       286 |
|              Improvement %               |        56 |        54 |        54 |        51 |        49 |        51 |       -73 |       286 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       558 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       844 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       286 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       286 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       558 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       844 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       286 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       286 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       558 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       844 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       286 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       286 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       558 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       844 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       286 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       286 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       558 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       844 |
|                    Δ                     |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |       286 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       286 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        52 |        52 |        52 |        52 |        52 |        54 |        54 |       558 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       844 |
|                    Δ                     |       -19 |       -19 |       -19 |       -19 |       -19 |       -20 |       -20 |       286 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |       286 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       558 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       844 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       286 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       286 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        18 |        19 |        20 |        20 |        56 |
|                  jbird                   |        12 |        14 |        15 |        15 |        16 |        17 |        17 |        70 |
|                    Δ                     |        -5 |        -4 |        -3 |        -3 |        -3 |        -3 |        -3 |        14 |
|              Improvement %               |        29 |        22 |        17 |        17 |        16 |        15 |        15 |        14 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        18 |        19 |        20 |        20 |        56 |
|                  jbird                   |        12 |        14 |        15 |        15 |        16 |        17 |        17 |        70 |
|                    Δ                     |        -5 |        -4 |        -3 |        -3 |        -3 |        -3 |        -3 |        14 |
|              Improvement %               |        29 |        22 |        17 |        17 |        16 |        15 |        15 |        14 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        57 |        56 |        54 |        54 |        49 |        49 |        56 |
|                  jbird                   |        85 |        73 |        69 |        67 |        62 |        60 |        60 |        70 |
|                    Δ                     |        27 |        16 |        13 |        13 |         8 |        11 |        11 |        14 |
|              Improvement %               |        47 |        28 |        23 |        24 |        15 |        22 |        22 |        14 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        36 |        36 |        36 |        36 |        36 |        36 |        56 |
|                  jbird                   |        40 |        41 |        41 |        41 |        41 |        41 |        41 |        70 |
|                    Δ                     |         5 |         5 |         5 |         5 |         5 |         5 |         5 |        14 |
|              Improvement %               |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |        14 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        56 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        70 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        14 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        14 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        56 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        70 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        14 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        14 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        56 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        70 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        14 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        14 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        56 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        70 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        14 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |        14 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       517 |       517 |       517 |       517 |       518 |       527 |       527 |        56 |
|                  jbird                   |       325 |       326 |       326 |       326 |       328 |       332 |       332 |        70 |
|                    Δ                     |      -192 |      -191 |      -191 |      -191 |      -190 |      -195 |      -195 |        14 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |        14 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        56 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        70 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        14 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        14 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       204 |       222 |       226 |       231 |       238 |       255 |       286 |      4334 |
|                  jbird                   |       136 |       147 |       149 |       152 |       158 |       179 |       366 |      6476 |
|                    Δ                     |       -68 |       -75 |       -77 |       -79 |       -80 |       -76 |        80 |      2142 |
|              Improvement %               |        33 |        34 |        34 |        34 |        34 |        30 |       -28 |      2142 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       206 |       223 |       228 |       233 |       240 |       254 |       285 |      4334 |
|                  jbird                   |       137 |       149 |       151 |       154 |       160 |       177 |       306 |      6476 |
|                    Δ                     |       -69 |       -74 |       -77 |       -79 |       -80 |       -77 |        21 |      2142 |
|              Improvement %               |        33 |        33 |        34 |        34 |        33 |        30 |        -7 |      2142 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4902 |      4515 |      4419 |      4331 |      4199 |      3917 |      3492 |      4334 |
|                  jbird                   |      7369 |      6803 |      6719 |      6595 |      6347 |      5603 |      2732 |      6476 |
|                    Δ                     |      2467 |      2288 |      2300 |      2264 |      2148 |      1686 |      -760 |      2142 |
|              Improvement %               |        50 |        51 |        52 |        52 |        51 |        43 |       -22 |      2142 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      4334 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      6476 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2142 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2142 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4334 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6476 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2142 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4334 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6476 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2142 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2142 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4334 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6476 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2142 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2142 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4334 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      6476 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      2142 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      2142 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6451 |      6455 |      6472 |      6472 |      6484 |      6652 |      6797 |      4334 |
|                  jbird                   |      4105 |      4123 |      4133 |      4141 |      4143 |      4289 |      4421 |      6476 |
|                    Δ                     |     -2346 |     -2332 |     -2339 |     -2331 |     -2341 |     -2363 |     -2376 |      2142 |
|              Improvement %               |        36 |        36 |        36 |        36 |        36 |        36 |        35 |      2142 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4334 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6476 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2142 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2142 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1127 |      1228 |      1248 |      1279 |      1315 |      1542 |      1576 |       791 |
|                  jbird                   |       366 |       393 |       403 |       411 |       418 |       442 |       585 |      2464 |
|                    Δ                     |      -761 |      -835 |      -845 |      -868 |      -897 |     -1100 |      -991 |      1673 |
|              Improvement %               |        68 |        68 |        68 |        68 |        68 |        71 |        63 |      1673 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1128 |      1229 |      1250 |      1279 |      1314 |      1544 |      1578 |       791 |
|                  jbird                   |       368 |       394 |       405 |       413 |       419 |       443 |       586 |      2464 |
|                    Δ                     |      -760 |      -835 |      -845 |      -866 |      -895 |     -1101 |      -992 |      1673 |
|              Improvement %               |        67 |        68 |        68 |        68 |        68 |        71 |        63 |      1673 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       888 |       815 |       801 |       782 |       761 |       649 |       635 |       791 |
|                  jbird                   |      2730 |      2549 |      2481 |      2435 |      2395 |      2261 |      1710 |      2464 |
|                    Δ                     |      1842 |      1734 |      1680 |      1653 |      1634 |      1612 |      1075 |      1673 |
|              Improvement %               |       207 |       213 |       210 |       211 |       215 |       248 |       169 |      1673 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |       791 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      2464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1673 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1673 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       791 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1673 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1673 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       791 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2464 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1673 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1673 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       791 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |      2464 |
|                    Δ                     |    -20003 |    -20003 |    -20003 |    -20003 |    -20003 |    -20003 |    -20003 |      1673 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      1673 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       791 |
|                  jbird                   |      1223 |      1223 |      1223 |      1223 |      1223 |      1223 |      1223 |      2464 |
|                    Δ                     |      -563 |      -563 |      -563 |      -563 |      -563 |      -563 |      -563 |      1673 |
|              Improvement %               |        32 |        32 |        32 |        32 |        32 |        32 |        32 |      1673 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |        39 |        39 |        39 |        39 |        40 |        42 |       791 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        14 |      2464 |
|                    Δ                     |       -26 |       -26 |       -26 |       -26 |       -26 |       -27 |       -28 |      1673 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        68 |        67 |      1673 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       791 |
|                  jbird                   |        30 |        30 |        30 |        30 |        30 |        30 |        30 |      2464 |
|                    Δ                     |    -20003 |    -20003 |    -20003 |    -20003 |    -20003 |    -20003 |    -20003 |      1673 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      1673 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        28 |        29 |        29 |        29 |        29 |        31 |        31 |        35 |
|                  jbird                   |        25 |        26 |        26 |        27 |        27 |        28 |        28 |        38 |
|                    Δ                     |        -3 |        -3 |        -3 |        -2 |        -2 |        -3 |        -3 |         3 |
|              Improvement %               |        11 |        10 |        10 |         7 |         7 |        10 |        10 |         3 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        28 |        29 |        29 |        29 |        29 |        31 |        31 |        35 |
|                  jbird                   |        25 |        26 |        26 |        27 |        27 |        28 |        28 |        38 |
|                    Δ                     |        -3 |        -3 |        -3 |        -2 |        -2 |        -3 |        -3 |         3 |
|              Improvement %               |        11 |        10 |        10 |         7 |         7 |        10 |        10 |         3 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        35 |        35 |        34 |        34 |        33 |        33 |        35 |
|                  jbird                   |        39 |        39 |        38 |        37 |        36 |        36 |        36 |        38 |
|                    Δ                     |         3 |         4 |         3 |         3 |         2 |         3 |         3 |         3 |
|              Improvement %               |         8 |        11 |         9 |         9 |         6 |         9 |         9 |         3 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        35 |
|                  jbird                   |        35 |        35 |        35 |        35 |        36 |        36 |        36 |        38 |
|                    Δ                     |         3 |         3 |         3 |         3 |         4 |         4 |         4 |         3 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |       -12 |       -12 |       -12 |         3 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        38 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |         3 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |         3 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        35 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        38 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |         3 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |         3 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        35 |
|                  jbird                   |       282 |       282 |       282 |       282 |       282 |       282 |       282 |        38 |
|                    Δ                     |      -166 |      -166 |      -166 |      -166 |      -166 |      -166 |      -166 |         3 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |         3 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        35 |
|                  jbird                   |        35 |        35 |        35 |        35 |        35 |        35 |        35 |        38 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |         3 |
|              Improvement %               |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |         3 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       858 |       858 |       858 |       858 |       858 |       858 |       858 |        35 |
|                  jbird                   |       770 |       771 |       771 |       771 |       772 |       774 |       774 |        38 |
|                    Δ                     |       -88 |       -87 |       -87 |       -87 |       -86 |       -84 |       -84 |         3 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |         3 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        35 |
|                  jbird                   |       282 |       282 |       282 |       282 |       282 |       282 |       282 |        38 |
|                    Δ                     |      -166 |      -166 |      -166 |      -166 |      -166 |      -166 |      -166 |         3 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        37 |        37 |         3 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       712 |       777 |       797 |       824 |       851 |       989 |      1025 |      1235 |
|                  jbird                   |       225 |       243 |       248 |       255 |       261 |       282 |       317 |      3957 |
|                    Δ                     |      -487 |      -534 |      -549 |      -569 |      -590 |      -707 |      -708 |      2722 |
|              Improvement %               |        68 |        69 |        69 |        69 |        69 |        71 |        69 |      2722 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       714 |       779 |       798 |       825 |       852 |       990 |      1027 |      1235 |
|                  jbird                   |       226 |       244 |       250 |       257 |       262 |       284 |       307 |      3957 |
|                    Δ                     |      -488 |      -535 |      -548 |      -568 |      -590 |      -706 |      -720 |      2722 |
|              Improvement %               |        68 |        69 |        69 |        69 |        69 |        71 |        70 |      2722 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1404 |      1288 |      1255 |      1213 |      1175 |      1012 |       975 |      1235 |
|                  jbird                   |      4452 |      4123 |      4041 |      3923 |      3831 |      3551 |      3155 |      3957 |
|                    Δ                     |      3048 |      2835 |      2786 |      2710 |      2656 |      2539 |      2180 |      2722 |
|              Improvement %               |       217 |       220 |       222 |       223 |       226 |       251 |       224 |      2722 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      1235 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      3957 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2722 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2722 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1235 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2722 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2722 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1235 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3957 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2722 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2722 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1235 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        28 |        28 |      3957 |
|                    Δ                     |    -11404 |    -11404 |    -11404 |    -11404 |    -11404 |    -11404 |    -11404 |      2722 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      2722 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1235 |
|                  jbird                   |       629 |       629 |       629 |       629 |       629 |       629 |       629 |      3957 |
|                    Δ                     |      -446 |      -446 |      -446 |      -446 |      -446 |      -446 |      -446 |      2722 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      2722 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     23382 |     23396 |     23396 |     23396 |     23413 |     23773 |     25634 |      1235 |
|                  jbird                   |      7664 |      7668 |      7668 |      7668 |      7672 |      8049 |      8244 |      3957 |
|                    Δ                     |    -15718 |    -15728 |    -15728 |    -15728 |    -15741 |    -15724 |    -17390 |      2722 |
|              Improvement %               |        67 |        67 |        67 |        67 |        67 |        66 |        68 |      2722 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1235 |
|                  jbird                   |        28 |        28 |        28 |        28 |        28 |        28 |        28 |      3957 |
|                    Δ                     |    -11404 |    -11404 |    -11404 |    -11404 |    -11404 |    -11404 |    -11404 |      2722 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      2722 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       403 |       432 |       441 |       449 |       475 |       516 |       582 |      2234 |
|                  jbird                   |       161 |       173 |       176 |       180 |       184 |       202 |       552 |      5525 |
|                    Δ                     |      -242 |      -259 |      -265 |      -269 |      -291 |      -314 |       -30 |      3291 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |         5 |      3291 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       405 |       434 |       443 |       451 |       476 |       516 |       586 |      2234 |
|                  jbird                   |       163 |       175 |       178 |       182 |       186 |       200 |       393 |      5525 |
|                    Δ                     |      -242 |      -259 |      -265 |      -269 |      -290 |      -316 |      -193 |      3291 |
|              Improvement %               |        60 |        60 |        60 |        60 |        61 |        61 |        33 |      3291 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2480 |      2315 |      2271 |      2227 |      2107 |      1940 |      1719 |      2234 |
|                  jbird                   |      6221 |      5779 |      5687 |      5559 |      5435 |      4939 |      1811 |      5525 |
|                    Δ                     |      3741 |      3464 |      3416 |      3332 |      3328 |      2999 |        92 |      3291 |
|              Improvement %               |       151 |       150 |       150 |       150 |       158 |       155 |         5 |      3291 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |      2234 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      5525 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      3291 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      3291 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2234 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5525 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3291 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3291 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2234 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5525 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3291 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3291 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2234 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      5525 |
|                    Δ                     |     -5556 |     -5556 |     -5556 |     -5556 |     -5556 |     -5556 |     -5556 |      3291 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      3291 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2234 |
|                  jbird                   |       313 |       313 |       313 |       313 |       313 |       313 |       313 |      5525 |
|                    Δ                     |      -246 |      -246 |      -246 |      -246 |      -246 |      -246 |      -246 |      3291 |
|              Improvement %               |        44 |        44 |        44 |        44 |        44 |        44 |        44 |      3291 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11950 |     11952 |     11952 |     11952 |     11969 |     12141 |     13052 |      2234 |
|                  jbird                   |      5174 |      5177 |      5177 |      5177 |      5177 |      5460 |      5539 |      5525 |
|                    Δ                     |     -6776 |     -6775 |     -6775 |     -6775 |     -6792 |     -6681 |     -7513 |      3291 |
|              Improvement %               |        57 |        57 |        57 |        57 |        57 |        55 |        58 |      3291 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2234 |
|                  jbird                   |        26 |        26 |        26 |        26 |        26 |        26 |        26 |      5525 |
|                    Δ                     |     -5556 |     -5556 |     -5556 |     -5556 |     -5556 |     -5556 |     -5556 |      3291 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      3291 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        34 |        35 |        37 |        38 |        49 |       101 |     25452 |
|                  jbird                   |        11 |        12 |        12 |        12 |        13 |        13 |       108 |     63998 |
|                    Δ                     |       -21 |       -22 |       -23 |       -25 |       -25 |       -36 |         7 |     38546 |
|              Improvement %               |        66 |        65 |        66 |        68 |        66 |        73 |        -7 |     38546 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        34 |        36 |        37 |        38 |        40 |        51 |       103 |     25452 |
|                  jbird                   |        13 |        14 |        14 |        14 |        14 |        15 |       133 |     63998 |
|                    Δ                     |       -21 |       -22 |       -23 |       -24 |       -26 |       -36 |        30 |     38546 |
|              Improvement %               |        62 |        61 |        62 |        63 |        65 |        71 |       -29 |     38546 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        31 |        29 |        28 |        27 |        27 |        20 |        10 |     25452 |
|                  jbird                   |        92 |        83 |        82 |        81 |        80 |        76 |         9 |     63998 |
|                    Δ                     |        61 |        54 |        54 |        54 |        53 |        56 |        -1 |     38546 |
|              Improvement %               |       197 |       186 |       193 |       200 |       196 |       280 |       -10 |     38546 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        23 |        23 |        23 |     25452 |
|                  jbird                   |        23 |        23 |        24 |        24 |        24 |        24 |        24 |     63998 |
|                    Δ                     |         0 |         0 |         1 |         1 |         1 |         1 |         1 |     38546 |
|              Improvement %               |         0 |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |     38546 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25452 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     63998 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38546 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38546 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     25452 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     63998 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38546 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     38546 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     25452 |
|                  jbird                   |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     63998 |
|                    Δ                     |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |     38546 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |     38546 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     25452 |
|                  jbird                   |        70 |        70 |        70 |        70 |        70 |        70 |        70 |     63998 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |        -6 |     38546 |
|              Improvement %               |         8 |         8 |         8 |         8 |         8 |         8 |         8 |     38546 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1002 |      1002 |      1004 |      1005 |      1005 |      1021 |      1111 |     25452 |
|                  jbird                   |       315 |       316 |       316 |       317 |       317 |       328 |       365 |     63998 |
|                    Δ                     |      -687 |      -686 |      -688 |      -688 |      -688 |      -693 |      -746 |     38546 |
|              Improvement %               |        69 |        68 |        69 |        68 |        68 |        68 |        67 |     38546 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     25452 |
|                  jbird                   |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     63998 |
|                    Δ                     |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |      -164 |     38546 |
|              Improvement %               |        65 |        65 |        65 |        65 |        65 |        65 |        65 |     38546 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2778 |      2908 |      2947 |      2994 |      3029 |      3164 |      3344 |       339 |
|                  jbird                   |      1688 |      1800 |      1821 |      1854 |      1887 |      1999 |      2181 |       546 |
|                    Δ                     |     -1090 |     -1108 |     -1126 |     -1140 |     -1142 |     -1165 |     -1163 |       207 |
|              Improvement %               |        39 |        38 |        38 |        38 |        38 |        37 |        35 |       207 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2779 |      2910 |      2951 |      2994 |      3031 |      3166 |      3352 |       339 |
|                  jbird                   |      1690 |      1802 |      1823 |      1855 |      1889 |      1997 |      2140 |       546 |
|                    Δ                     |     -1089 |     -1108 |     -1128 |     -1139 |     -1142 |     -1169 |     -1212 |       207 |
|              Improvement %               |        39 |        38 |        38 |        38 |        38 |        37 |        36 |       207 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       360 |       344 |       339 |       334 |       330 |       316 |       299 |       339 |
|                  jbird                   |       592 |       556 |       549 |       540 |       530 |       500 |       458 |       546 |
|                    Δ                     |       232 |       212 |       210 |       206 |       200 |       184 |       159 |       207 |
|              Improvement %               |        64 |        62 |        62 |        62 |        61 |        58 |        53 |       207 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        25 |        25 |        25 |        25 |        25 |        25 |       339 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       546 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       207 |
|              Improvement %               |        -9 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       207 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       339 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       546 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       339 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       546 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       207 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       339 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       546 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       207 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       207 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       339 |
|                  jbird                   |      2383 |      2383 |      2383 |      2383 |      2383 |      2383 |      2383 |       546 |
|                    Δ                     |      -660 |      -660 |      -660 |      -660 |      -660 |      -660 |      -660 |       207 |
|              Improvement %               |        22 |        22 |        22 |        22 |        22 |        22 |        22 |       207 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        75 |        75 |        75 |        75 |        77 |        78 |       339 |
|                  jbird                   |        45 |        45 |        45 |        45 |        46 |        47 |        47 |       546 |
|                    Δ                     |       -30 |       -30 |       -30 |       -30 |       -29 |       -30 |       -31 |       207 |
|              Improvement %               |        40 |        40 |        40 |        40 |        39 |        39 |        40 |       207 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       339 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       546 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       207 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       207 |

<p>
</details>

