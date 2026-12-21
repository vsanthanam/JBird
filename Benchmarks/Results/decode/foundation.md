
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
|                foundation                |      3396 |      3494 |      3549 |      3609 |      3650 |      4755 |      8945 |       278 |
|                  jbird                   |      2257 |      2290 |      2302 |      2318 |      2335 |      3183 |      4524 |       429 |
|                    Δ                     |     -1139 |     -1204 |     -1247 |     -1291 |     -1315 |     -1572 |     -4421 |       151 |
|              Improvement %               |        34 |        34 |        35 |        36 |        36 |        33 |        49 |       151 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3391 |      3496 |      3547 |      3607 |      3652 |      4358 |      4758 |       278 |
|                  jbird                   |      2258 |      2294 |      2306 |      2320 |      2339 |      3133 |      3296 |       429 |
|                    Δ                     |     -1133 |     -1202 |     -1241 |     -1287 |     -1313 |     -1225 |     -1462 |       151 |
|              Improvement %               |        33 |        34 |        35 |        36 |        36 |        28 |        31 |       151 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       294 |       286 |       282 |       277 |       274 |       210 |       112 |       278 |
|                  jbird                   |       443 |       437 |       434 |       431 |       428 |       314 |       221 |       429 |
|                    Δ                     |       149 |       151 |       152 |       154 |       154 |       104 |       109 |       151 |
|              Improvement %               |        51 |        53 |        54 |        56 |        56 |        50 |        97 |       151 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        25 |        27 |        27 |        27 |        27 |        27 |        27 |       278 |
|                  jbird                   |        27 |        28 |        28 |        28 |        28 |        28 |        28 |       429 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       151 |
|              Improvement %               |        -8 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       151 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       278 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       429 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       278 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       429 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       151 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       278 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       429 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       151 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       151 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       278 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       429 |
|                    Δ                     |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |       151 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       151 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       103 |       103 |       103 |       103 |       103 |       106 |       107 |       278 |
|                  jbird                   |        65 |        65 |        65 |        65 |        65 |        66 |        69 |       429 |
|                    Δ                     |       -38 |       -38 |       -38 |       -38 |       -38 |       -40 |       -38 |       151 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        38 |        36 |       151 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       278 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       429 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       151 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       151 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       803 |       874 |       896 |       928 |       972 |      1036 |      6798 |      1094 |
|                  jbird                   |       568 |       587 |       593 |       602 |       613 |       649 |       911 |      1664 |
|                    Δ                     |      -235 |      -287 |      -303 |      -326 |      -359 |      -387 |     -5887 |       570 |
|              Improvement %               |        29 |        33 |        34 |        35 |        37 |        37 |        87 |       570 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       804 |       877 |       898 |       929 |       974 |      1039 |      1112 |      1094 |
|                  jbird                   |       570 |       589 |       595 |       604 |       616 |       648 |       845 |      1664 |
|                    Δ                     |      -234 |      -288 |      -303 |      -325 |      -358 |      -391 |      -267 |       570 |
|              Improvement %               |        29 |        33 |        34 |        35 |        37 |        38 |        24 |       570 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1246 |      1144 |      1116 |      1078 |      1029 |       966 |       147 |      1094 |
|                  jbird                   |      1761 |      1705 |      1686 |      1663 |      1631 |      1543 |      1097 |      1664 |
|                    Δ                     |       515 |       561 |       570 |       585 |       602 |       577 |       950 |       570 |
|              Improvement %               |        41 |        49 |        51 |        54 |        59 |        60 |       646 |       570 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      1094 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        25 |      1664 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       570 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       570 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1094 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       570 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       570 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1094 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1664 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       570 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       570 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1094 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1664 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       570 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       570 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1094 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1664 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |       570 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       570 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        26 |        26 |        26 |        26 |        26 |        26 |        27 |      1094 |
|                  jbird                   |        16 |        16 |        16 |        16 |        16 |        17 |        17 |      1664 |
|                    Δ                     |       -10 |       -10 |       -10 |       -10 |       -10 |        -9 |       -10 |       570 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        35 |        37 |       570 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      5035 |      1094 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1664 |
|                    Δ                     |       795 |       795 |       795 |       795 |       795 |       795 |       795 |       570 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       570 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1667 |      1765 |      1794 |      1830 |      1991 |      2126 |      2149 |       548 |
|                  jbird                   |      1119 |      1160 |      1169 |      1185 |      1198 |      1267 |      1401 |       849 |
|                    Δ                     |      -548 |      -605 |      -625 |      -645 |      -793 |      -859 |      -748 |       301 |
|              Improvement %               |        33 |        34 |        35 |        35 |        40 |        40 |        35 |       301 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1668 |      1766 |      1794 |      1833 |      1991 |      2128 |      2156 |       548 |
|                  jbird                   |      1121 |      1162 |      1172 |      1187 |      1199 |      1266 |      1403 |       849 |
|                    Δ                     |      -547 |      -604 |      -622 |      -646 |      -792 |      -862 |      -753 |       301 |
|              Improvement %               |        33 |        34 |        35 |        35 |        40 |        41 |        35 |       301 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       600 |       566 |       557 |       546 |       503 |       471 |       465 |       548 |
|                  jbird                   |       893 |       863 |       855 |       845 |       835 |       790 |       714 |       849 |
|                    Δ                     |       293 |       297 |       298 |       299 |       332 |       319 |       249 |       301 |
|              Improvement %               |        49 |        52 |        54 |        55 |        66 |        68 |        54 |       301 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       548 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       849 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       301 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       301 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       548 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       301 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       301 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       548 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       849 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       301 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       301 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       548 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       849 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       301 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       301 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       548 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       849 |
|                    Δ                     |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |       301 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       301 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        51 |        51 |        52 |        52 |        52 |        53 |        54 |       548 |
|                  jbird                   |        33 |        33 |        33 |        33 |        33 |        34 |        34 |       849 |
|                    Δ                     |       -18 |       -18 |       -19 |       -19 |       -19 |       -19 |       -20 |       301 |
|              Improvement %               |        35 |        35 |        37 |        37 |        37 |        36 |        37 |       301 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       548 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       849 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       301 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       301 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        18 |        19 |        20 |        20 |        56 |
|                  jbird                   |        11 |        12 |        12 |        12 |        12 |        12 |        12 |        87 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -7 |        -8 |        -8 |        31 |
|              Improvement %               |        35 |        33 |        33 |        33 |        37 |        40 |        40 |        31 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        17 |        18 |        18 |        18 |        19 |        20 |        20 |        56 |
|                  jbird                   |        11 |        12 |        12 |        12 |        12 |        12 |        12 |        87 |
|                    Δ                     |        -6 |        -6 |        -6 |        -6 |        -7 |        -8 |        -8 |        31 |
|              Improvement %               |        35 |        33 |        33 |        33 |        37 |        40 |        40 |        31 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        56 |        56 |        55 |        53 |        49 |        49 |        56 |
|                  jbird                   |        89 |        87 |        86 |        85 |        85 |        81 |        81 |        87 |
|                    Δ                     |        31 |        31 |        30 |        30 |        32 |        32 |        32 |        31 |
|              Improvement %               |        53 |        55 |        54 |        55 |        60 |        65 |        65 |        31 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        37 |        37 |        37 |        37 |        37 |        37 |        56 |
|                  jbird                   |        40 |        42 |        42 |        42 |        42 |        42 |        42 |        87 |
|                    Δ                     |         4 |         5 |         5 |         5 |         5 |         5 |         5 |        31 |
|              Improvement %               |       -11 |       -14 |       -14 |       -14 |       -14 |       -14 |       -14 |        31 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        56 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        31 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        31 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        56 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        87 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        31 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        31 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        56 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        87 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        31 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        31 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        56 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        87 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        31 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |        31 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       516 |       516 |       516 |       516 |       516 |       521 |       521 |        56 |
|                  jbird                   |       324 |       325 |       326 |       326 |       326 |       331 |       331 |        87 |
|                    Δ                     |      -192 |      -191 |      -190 |      -190 |      -190 |      -190 |      -190 |        31 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        36 |        36 |        31 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        56 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        87 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        31 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        31 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       204 |       221 |       226 |       232 |       244 |       256 |       286 |      4320 |
|                  jbird                   |       143 |       148 |       150 |       152 |       154 |       170 |       196 |      6467 |
|                    Δ                     |       -61 |       -73 |       -76 |       -80 |       -90 |       -86 |       -90 |      2147 |
|              Improvement %               |        30 |        33 |        34 |        34 |        37 |        34 |        31 |      2147 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       206 |       222 |       228 |       234 |       245 |       256 |       287 |      4320 |
|                  jbird                   |       145 |       150 |       152 |       154 |       157 |       169 |       193 |      6467 |
|                    Δ                     |       -61 |       -72 |       -76 |       -80 |       -88 |       -87 |       -94 |      2147 |
|              Improvement %               |        30 |        32 |        33 |        34 |        36 |        34 |        33 |      2147 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4901 |      4535 |      4419 |      4311 |      4103 |      3913 |      3491 |      4320 |
|                  jbird                   |      6977 |      6755 |      6679 |      6595 |      6487 |      5895 |      5093 |      6467 |
|                    Δ                     |      2076 |      2220 |      2260 |      2284 |      2384 |      1982 |      1602 |      2147 |
|              Improvement %               |        42 |        49 |        51 |        53 |        58 |        51 |        46 |      2147 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      4320 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      6467 |
|                    Δ                     |         0 |         1 |         1 |         1 |         1 |         1 |         1 |      2147 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |      2147 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4320 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2147 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2147 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      4320 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      6467 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2147 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2147 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4320 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6467 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2147 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2147 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      4320 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      6467 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      2147 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      2147 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      6429 |      6431 |      6431 |      6431 |      6447 |      6623 |      6749 |      4320 |
|                  jbird                   |      4108 |      4110 |      4153 |      4153 |      4153 |      4293 |      4373 |      6467 |
|                    Δ                     |     -2321 |     -2321 |     -2278 |     -2278 |     -2294 |     -2330 |     -2376 |      2147 |
|              Improvement %               |        36 |        36 |        35 |        35 |        36 |        35 |        35 |      2147 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      1273 |      4320 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      6467 |
|                    Δ                     |       199 |       199 |       199 |       199 |       199 |       199 |       199 |      2147 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      2147 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1088 |      1172 |      1190 |      1203 |      1247 |      1349 |      1446 |       835 |
|                  jbird                   |        87 |        94 |        99 |       102 |       106 |       120 |       225 |      9713 |
|                    Δ                     |     -1001 |     -1078 |     -1091 |     -1101 |     -1141 |     -1229 |     -1221 |      8878 |
|              Improvement %               |        92 |        92 |        92 |        92 |        91 |        91 |        84 |      8878 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1089 |      1175 |      1192 |      1205 |      1247 |      1349 |      1450 |       835 |
|                  jbird                   |        88 |        96 |       101 |       104 |       108 |       121 |       189 |      9713 |
|                    Δ                     |     -1001 |     -1079 |     -1091 |     -1101 |     -1139 |     -1228 |     -1261 |      8878 |
|              Improvement %               |        92 |        92 |        92 |        91 |        91 |        91 |        87 |      8878 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       920 |       853 |       841 |       831 |       802 |       742 |       691 |       835 |
|                  jbird                   |     11538 |     10599 |     10095 |      9775 |      9471 |      8359 |      4442 |      9713 |
|                    Δ                     |     10618 |      9746 |      9254 |      8944 |      8669 |      7617 |      3751 |      8878 |
|              Improvement %               |      1154 |      1143 |      1100 |      1076 |      1081 |      1027 |       543 |      8878 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       835 |
|                  jbird                   |        24 |        25 |        25 |        26 |        26 |        26 |        26 |      9713 |
|                    Δ                     |         0 |         1 |         1 |         2 |         2 |         2 |         2 |      8878 |
|              Improvement %               |         0 |        -4 |        -4 |        -8 |        -8 |        -8 |        -8 |      8878 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       835 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9713 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8878 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8878 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       835 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9713 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8878 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      8878 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       835 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9713 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      8878 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      8878 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       835 |
|                  jbird                   |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      9713 |
|                    Δ                     |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      8878 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |      8878 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     38798 |     38830 |     38830 |     38830 |     38830 |     39485 |     41486 |       835 |
|                  jbird                   |      2708 |      2710 |      2710 |      2710 |      2710 |      2726 |      2986 |      9713 |
|                    Δ                     |    -36090 |    -36120 |    -36120 |    -36120 |    -36120 |    -36759 |    -38500 |      8878 |
|              Improvement %               |        93 |        93 |        93 |        93 |        93 |        93 |        93 |      8878 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |     20033 |       835 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      9713 |
|                    Δ                     |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |    -20019 |      8878 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      8878 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     27696 |     27967 |     28066 |     28590 |     29344 |     29617 |     29617 |        36 |
|                  jbird                   |      8107 |      8430 |      8520 |      8585 |      8700 |      8864 |      9329 |       118 |
|                    Δ                     |    -19589 |    -19537 |    -19546 |    -20005 |    -20644 |    -20753 |    -20288 |        82 |
|              Improvement %               |        71 |        70 |        70 |        70 |        70 |        70 |        69 |        82 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     27693 |     27951 |     28066 |     28574 |     29327 |     29603 |     29603 |        36 |
|                  jbird                   |      8110 |      8438 |      8520 |      8585 |      8692 |      8856 |      9337 |       118 |
|                    Δ                     |    -19583 |    -19513 |    -19546 |    -19989 |    -20635 |    -20747 |    -20266 |        82 |
|              Improvement %               |        71 |        70 |        70 |        70 |        70 |        70 |        68 |        82 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        36 |        36 |        35 |        34 |        34 |        34 |        36 |
|                  jbird                   |       123 |       119 |       117 |       116 |       115 |       113 |       107 |       118 |
|                    Δ                     |        87 |        83 |        81 |        81 |        81 |        79 |        73 |        82 |
|              Improvement %               |       242 |       231 |       225 |       231 |       238 |       232 |       215 |        82 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        33 |        33 |        33 |        33 |        33 |        33 |        36 |
|                  jbird                   |        34 |        36 |        36 |        36 |        36 |        36 |        36 |       118 |
|                    Δ                     |         2 |         3 |         3 |         3 |         3 |         3 |         3 |        82 |
|              Improvement %               |        -6 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        82 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        36 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       118 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        36 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       118 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        82 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        36 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       118 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        82 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        82 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        36 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |       118 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        82 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |        82 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       855 |       855 |       855 |       855 |       855 |       855 |       855 |        36 |
|                  jbird                   |       267 |       267 |       267 |       267 |       267 |       270 |       272 |       118 |
|                    Δ                     |      -588 |      -588 |      -588 |      -588 |      -588 |      -585 |      -583 |        82 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        68 |        68 |        82 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        36 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |       118 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        82 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        82 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       697 |       749 |       764 |       782 |       818 |       877 |      1026 |      1293 |
|                  jbird                   |        68 |        71 |        72 |        73 |        74 |        81 |       113 |     13161 |
|                    Δ                     |      -629 |      -678 |      -692 |      -709 |      -744 |      -796 |      -913 |     11868 |
|              Improvement %               |        90 |        91 |        91 |        91 |        91 |        91 |        89 |     11868 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       698 |       750 |       766 |       782 |       818 |       879 |      1029 |      1293 |
|                  jbird                   |        70 |        73 |        74 |        75 |        76 |        83 |       116 |     13161 |
|                    Δ                     |      -628 |      -677 |      -692 |      -707 |      -742 |      -796 |      -913 |     11868 |
|              Improvement %               |        90 |        90 |        90 |        90 |        91 |        91 |        89 |     11868 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1435 |      1337 |      1310 |      1280 |      1223 |      1140 |       975 |      1293 |
|                  jbird                   |     14679 |     14015 |     13895 |     13767 |     13575 |     12335 |      8879 |     13161 |
|                    Δ                     |     13244 |     12678 |     12585 |     12487 |     12352 |     11195 |      7904 |     11868 |
|              Improvement %               |       923 |       948 |       961 |       976 |      1010 |       982 |       811 |     11868 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      1293 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     13161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11868 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11868 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1293 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11868 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11868 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1293 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     13161 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11868 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     11868 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1293 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13161 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     11868 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     11868 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1293 |
|                  jbird                   |       576 |       576 |       576 |       576 |       576 |       576 |       576 |     13161 |
|                    Δ                     |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |     11868 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |     11868 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     23313 |     23314 |     23314 |     23314 |     23331 |     23708 |     25553 |      1293 |
|                  jbird                   |      1993 |      1994 |      1994 |      1994 |      1994 |      2001 |      2218 |     13161 |
|                    Δ                     |    -21320 |    -21320 |    -21320 |    -21320 |    -21337 |    -21707 |    -23335 |     11868 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        92 |        91 |     11868 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |     11432 |      1293 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     13161 |
|                    Δ                     |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |    -11419 |     11868 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     11868 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       396 |       424 |       432 |       447 |       463 |       491 |       522 |      2277 |
|                  jbird                   |        44 |        48 |        49 |        50 |        53 |        59 |       105 |     18837 |
|                    Δ                     |      -352 |      -376 |      -383 |      -397 |      -410 |      -432 |      -417 |     16560 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        88 |        80 |     16560 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       398 |       426 |       434 |       448 |       464 |       487 |       526 |      2277 |
|                  jbird                   |        46 |        50 |        51 |        52 |        55 |        61 |       109 |     18837 |
|                    Δ                     |      -352 |      -376 |      -383 |      -396 |      -409 |      -426 |      -417 |     16560 |
|              Improvement %               |        88 |        88 |        88 |        88 |        88 |        87 |        79 |     16560 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2522 |      2359 |      2313 |      2239 |      2161 |      2038 |      1915 |      2277 |
|                  jbird                   |     22642 |     20927 |     20591 |     19823 |     18815 |     16879 |      9528 |     18837 |
|                    Δ                     |     20120 |     18568 |     18278 |     17584 |     16654 |     14841 |      7613 |     16560 |
|              Improvement %               |       798 |       787 |       790 |       785 |       771 |       728 |       398 |     16560 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        24 |        24 |      2277 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     18837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16560 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2277 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16560 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      2277 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     18837 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16560 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     16560 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2277 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     18837 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     16560 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16560 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      2277 |
|                  jbird                   |       286 |       286 |       286 |       286 |       286 |       286 |       286 |     18837 |
|                    Δ                     |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |     16560 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |     16560 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11917 |     11919 |     11919 |     11919 |     11919 |     12108 |     13037 |      2277 |
|                  jbird                   |      1302 |      1303 |      1303 |      1303 |      1304 |      1309 |      1412 |     18837 |
|                    Δ                     |    -10615 |    -10616 |    -10616 |    -10616 |    -10615 |    -10799 |    -11625 |     16560 |
|              Improvement %               |        89 |        89 |        89 |        89 |        89 |        89 |        89 |     16560 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      5582 |      2277 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     18837 |
|                    Δ                     |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     -5570 |     16560 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     16560 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ns) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     31416 |     34175 |     35935 |     39263 |     40383 |     43487 |     71416 |     24924 |
|                  jbird                   |      7708 |      8423 |      8543 |      8671 |      8879 |      9295 |     42458 |     83075 |
|                    Δ                     |    -23708 |    -25752 |    -27392 |    -30592 |    -31504 |    -34192 |    -28958 |     58151 |
|              Improvement %               |        75 |        75 |        76 |        78 |        78 |        79 |        41 |     58151 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        33 |        36 |        38 |        41 |        42 |        46 |        61 |     24924 |
|                  jbird                   |         9 |        10 |        10 |        11 |        11 |        11 |        44 |     83075 |
|                    Δ                     |       -24 |       -26 |       -28 |       -30 |       -31 |       -35 |       -17 |     58151 |
|              Improvement %               |        73 |        72 |        74 |        73 |        74 |        76 |        28 |     58151 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        29 |        28 |        25 |        25 |        23 |        14 |     24924 |
|                  jbird                   |       130 |       119 |       117 |       115 |       113 |       108 |        24 |     83075 |
|                    Δ                     |        98 |        90 |        89 |        90 |        88 |        85 |        10 |     58151 |
|              Improvement %               |       306 |       310 |       318 |       360 |       352 |       370 |        71 |     58151 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     24924 |
|                  jbird                   |        24 |        24 |        24 |        24 |        24 |        24 |        24 |     83075 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58151 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24924 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     83075 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58151 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     24924 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     83075 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58151 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     58151 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     24924 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     83075 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     58151 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     58151 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     24924 |
|                  jbird                   |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     83075 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     58151 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     58151 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1000 |      1000 |      1002 |      1002 |      1003 |      1020 |      1073 |     24924 |
|                  jbird                   |       213 |       213 |       213 |       213 |       213 |       218 |       247 |     83075 |
|                    Δ                     |      -787 |      -787 |      -789 |      -789 |      -790 |      -802 |      -826 |     58151 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        77 |     58151 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       254 |       254 |       254 |       254 |       254 |       254 |       254 |     24924 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     83075 |
|                    Δ                     |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |      -174 |     58151 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     58151 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2698 |      2855 |      2914 |      2957 |      2992 |      3133 |      3174 |       344 |
|                  jbird                   |      1557 |      1651 |      1681 |      1703 |      1720 |      1788 |      1877 |       595 |
|                    Δ                     |     -1141 |     -1204 |     -1233 |     -1254 |     -1272 |     -1345 |     -1297 |       251 |
|              Improvement %               |        42 |        42 |        42 |        42 |        43 |        43 |        41 |       251 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2700 |      2855 |      2914 |      2959 |      2994 |      3138 |      3167 |       344 |
|                  jbird                   |      1559 |      1652 |      1682 |      1704 |      1720 |      1788 |      1882 |       595 |
|                    Δ                     |     -1141 |     -1203 |     -1232 |     -1255 |     -1274 |     -1350 |     -1285 |       251 |
|              Improvement %               |        42 |        42 |        42 |        42 |        43 |        43 |        41 |       251 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       371 |       350 |       343 |       338 |       334 |       319 |       315 |       344 |
|                  jbird                   |       642 |       606 |       595 |       588 |       582 |       559 |       533 |       595 |
|                    Δ                     |       271 |       256 |       252 |       250 |       248 |       240 |       218 |       251 |
|              Improvement %               |        73 |        73 |        73 |        74 |        74 |        75 |        69 |       251 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       344 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       595 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       251 |
|              Improvement %               |        -8 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       251 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       344 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       595 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       251 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       251 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       344 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       595 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       251 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       251 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       344 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       595 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       251 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       251 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |      3043 |       344 |
|                  jbird                   |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |       595 |
|                    Δ                     |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |      -731 |       251 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       251 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        75 |        75 |        75 |        75 |        75 |        77 |        78 |       344 |
|                  jbird                   |        42 |        42 |        42 |        43 |        43 |        44 |        44 |       595 |
|                    Δ                     |       -33 |       -33 |       -33 |       -32 |       -32 |       -33 |       -34 |       251 |
|              Improvement %               |        44 |        44 |        44 |        43 |        43 |        43 |        44 |       251 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       344 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       595 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       251 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       251 |

<p>
</details>

