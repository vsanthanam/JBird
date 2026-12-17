
## Comparing results between 'foundation' and 'jbird'

```
Host 'vsanthanam-HK4PYT74LG' with 16 'arm64' processors with 128 GB memory, running:
Darwin Kernel Version 25.6.0: Mon Oct 12 00:39:48 PDT 2026; root:xnu-12377.161.15.701.48~2/RELEASE_ARM64_T6041
```
## DecodeBenchmarks

### Decode (1mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4145 |      4469 |      4522 |      4579 |      4641 |      5272 |      5950 |       220 |
|                  jbird                   |      2621 |      2820 |      2849 |      2892 |      2916 |      3545 |     13434 |       342 |
|                    Δ                     |     -1524 |     -1649 |     -1673 |     -1687 |     -1725 |     -1727 |      7484 |       122 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        33 |      -126 |       122 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4149 |      4473 |      4530 |      4588 |      4649 |      5276 |      5960 |       220 |
|                  jbird                   |      2632 |      2826 |      2851 |      2896 |      2922 |      3482 |      3980 |       342 |
|                    Δ                     |     -1517 |     -1647 |     -1679 |     -1692 |     -1727 |     -1794 |     -1980 |       122 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        34 |        33 |       122 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       241 |       224 |       221 |       218 |       215 |       190 |       168 |       220 |
|                  jbird                   |       381 |       355 |       351 |       346 |       343 |       282 |        74 |       342 |
|                    Δ                     |       140 |       131 |       130 |       128 |       128 |        92 |       -94 |       122 |
|              Improvement %               |        58 |        58 |        59 |        59 |        60 |        48 |       -56 |       122 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       220 |
|                  jbird                   |        26 |        27 |        27 |        27 |        27 |        27 |        27 |       342 |
|                    Δ                     |         2 |         1 |         1 |         1 |         1 |         1 |         1 |       122 |
|              Improvement %               |        -8 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       122 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       220 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       342 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       122 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       122 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       220 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       342 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       122 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       122 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       220 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       342 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       122 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       122 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |      4592 |       220 |
|                  jbird                   |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |      3902 |       342 |
|                    Δ                     |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |      -690 |       122 |
|              Improvement %               |        15 |        15 |        15 |        15 |        15 |        15 |        15 |       122 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       117 |       117 |       117 |       117 |       117 |       119 |       120 |       220 |
|                  jbird                   |        66 |        67 |        67 |        67 |        67 |        68 |        70 |       342 |
|                    Δ                     |       -51 |       -50 |       -50 |       -50 |       -50 |       -51 |       -50 |       122 |
|              Improvement %               |        44 |        43 |        43 |        43 |        43 |        43 |        42 |       122 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        20 |        20 |        20 |        20 |        20 |        20 |        20 |       220 |
|                  jbird                   |        23 |        23 |        23 |        23 |        23 |        23 |        23 |       342 |
|                    Δ                     |         3 |         3 |         3 |         3 |         3 |         3 |         3 |       122 |
|              Improvement %               |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       -15 |       122 |

<p>
</details>

### Decode (256kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1031 |      1132 |      1140 |      1160 |      1178 |      1230 |      1298 |       867 |
|                  jbird                   |       634 |       702 |       710 |       717 |       728 |       787 |      8506 |      1380 |
|                    Δ                     |      -397 |      -430 |      -430 |      -443 |      -450 |      -443 |      7208 |       513 |
|              Improvement %               |        39 |        38 |        38 |        38 |        38 |        36 |      -555 |       513 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1035 |      1135 |      1145 |      1164 |      1183 |      1233 |      1302 |       867 |
|                  jbird                   |       638 |       706 |       714 |       721 |       733 |       792 |       826 |      1380 |
|                    Δ                     |      -397 |      -429 |      -431 |      -443 |      -450 |      -441 |      -476 |       513 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        36 |        37 |       513 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       970 |       884 |       878 |       862 |       850 |       814 |       770 |       867 |
|                  jbird                   |      1576 |      1425 |      1409 |      1395 |      1374 |      1270 |       118 |      1380 |
|                    Δ                     |       606 |       541 |       531 |       533 |       524 |       456 |      -652 |       513 |
|              Improvement %               |        62 |        61 |        60 |        62 |        62 |        56 |       -85 |       513 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |       867 |
|                  jbird                   |        24 |        25 |        25 |        25 |        25 |        25 |        25 |      1380 |
|                    Δ                     |         1 |         1 |         1 |         1 |         1 |         1 |         1 |       513 |
|              Improvement %               |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |        -4 |       513 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       867 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1380 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       867 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1380 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       513 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5036 |      5036 |      5036 |      5036 |      5036 |      5036 |      5036 |       867 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1380 |
|                    Δ                     |       794 |       794 |       794 |       794 |       794 |       794 |       794 |       513 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       513 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |      1283 |       867 |
|                  jbird                   |       967 |       967 |       967 |       967 |       967 |       967 |       967 |      1380 |
|                    Δ                     |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |      -316 |       513 |
|              Improvement %               |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       513 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        29 |        29 |        29 |        29 |        30 |        31 |       867 |
|                  jbird                   |        17 |        17 |        17 |        17 |        17 |        17 |        17 |      1380 |
|                    Δ                     |       -12 |       -12 |       -12 |       -12 |       -12 |       -13 |       -14 |       513 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        43 |        45 |       513 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5036 |      5036 |      5036 |      5036 |      5036 |      5036 |      5036 |       867 |
|                  jbird                   |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      5830 |      1380 |
|                    Δ                     |       794 |       794 |       794 |       794 |       794 |       794 |       794 |       513 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       513 |

<p>
</details>

### Decode (512kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2048 |      2243 |      2259 |      2281 |      2316 |      2392 |      2527 |       440 |
|                  jbird                   |      1281 |      1405 |      1414 |      1425 |      1447 |      1550 |     11617 |       694 |
|                    Δ                     |      -767 |      -838 |      -845 |      -856 |      -869 |      -842 |      9090 |       254 |
|              Improvement %               |        37 |        37 |        37 |        38 |        38 |        35 |      -360 |       254 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2052 |      2249 |      2265 |      2288 |      2320 |      2396 |      2531 |       440 |
|                  jbird                   |      1285 |      1409 |      1418 |      1431 |      1453 |      1554 |      1576 |       694 |
|                    Δ                     |      -767 |      -840 |      -847 |      -857 |      -867 |      -842 |      -955 |       254 |
|              Improvement %               |        37 |        37 |        37 |        37 |        37 |        35 |        38 |       254 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       488 |       446 |       443 |       439 |       432 |       418 |       396 |       440 |
|                  jbird                   |       781 |       712 |       708 |       702 |       692 |       645 |        86 |       694 |
|                    Δ                     |       293 |       266 |       265 |       263 |       260 |       227 |      -310 |       254 |
|              Improvement %               |        60 |        60 |        60 |        60 |        60 |        54 |       -78 |       254 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        25 |        25 |        25 |        25 |        25 |        25 |       440 |
|                  jbird                   |        25 |        25 |        25 |        25 |        25 |        25 |        25 |       694 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       440 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       694 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       440 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       694 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       254 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       440 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       694 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       254 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       254 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |      2386 |       440 |
|                  jbird                   |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |      1945 |       694 |
|                    Δ                     |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |      -441 |       254 |
|              Improvement %               |        18 |        18 |        18 |        18 |        18 |        18 |        18 |       254 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        58 |        58 |        59 |        59 |        59 |        61 |        61 |       440 |
|                  jbird                   |        33 |        33 |        33 |        33 |        34 |        34 |        35 |       694 |
|                    Δ                     |       -25 |       -25 |       -26 |       -26 |       -25 |       -27 |       -26 |       254 |
|              Improvement %               |        43 |        43 |        44 |        44 |        42 |        44 |        43 |       254 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        10 |        10 |        10 |        10 |        10 |        10 |        10 |       440 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       694 |
|                    Δ                     |         2 |         2 |         2 |         2 |         2 |         2 |         2 |       254 |
|              Improvement %               |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       -20 |       254 |

<p>
</details>

### Decode (5mb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        22 |        22 |        22 |        23 |        23 |        23 |        23 |        45 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        15 |        15 |        71 |
|                    Δ                     |        -8 |        -8 |        -8 |        -9 |        -9 |        -8 |        -8 |        26 |
|              Improvement %               |        36 |        36 |        36 |        39 |        39 |        35 |        35 |        26 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        22 |        22 |        22 |        23 |        23 |        23 |        23 |        45 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        15 |        15 |        71 |
|                    Δ                     |        -8 |        -8 |        -8 |        -9 |        -9 |        -8 |        -8 |        26 |
|              Improvement %               |        36 |        36 |        36 |        39 |        39 |        35 |        35 |        26 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        46 |        45 |        45 |        44 |        44 |        44 |        44 |        45 |
|                  jbird                   |        73 |        72 |        71 |        71 |        70 |        68 |        68 |        71 |
|                    Δ                     |        27 |        27 |        26 |        27 |        26 |        24 |        24 |        26 |
|              Improvement %               |        59 |        60 |        58 |        61 |        59 |        55 |        55 |        26 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        37 |        37 |        37 |        37 |        37 |        37 |        45 |
|                  jbird                   |        40 |        41 |        41 |        41 |        41 |        41 |        41 |        71 |
|                    Δ                     |         5 |         4 |         4 |         4 |         4 |         4 |         4 |        26 |
|              Improvement %               |       -14 |       -11 |       -11 |       -11 |       -11 |       -11 |       -11 |        26 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        45 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        71 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        26 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        26 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        45 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        71 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        26 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        26 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        45 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        71 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        26 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        26 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        21 |        21 |        21 |        21 |        21 |        21 |        21 |        45 |
|                  jbird                   |        19 |        19 |        19 |        19 |        19 |        19 |        19 |        71 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        26 |
|              Improvement %               |        10 |        10 |        10 |        10 |        10 |        10 |        10 |        26 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       586 |       586 |       586 |       586 |       587 |       588 |       588 |        45 |
|                  jbird                   |       331 |       332 |       332 |       333 |       334 |       337 |       337 |        71 |
|                    Δ                     |      -255 |      -254 |      -254 |      -253 |      -253 |      -251 |      -251 |        26 |
|              Improvement %               |        44 |        43 |        43 |        43 |        43 |        43 |        43 |        26 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       100 |       100 |       100 |       100 |       100 |       100 |       100 |        45 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        71 |
|                    Δ                     |        16 |        16 |        16 |        16 |        16 |        16 |        16 |        26 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |        26 |

<p>
</details>

### Decode (64kb) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       253 |       283 |       287 |       292 |       302 |       323 |       396 |      3378 |
|                  jbird                   |       161 |       176 |       180 |       182 |       186 |       203 |       254 |      5341 |
|                    Δ                     |       -92 |      -107 |      -107 |      -110 |      -116 |      -120 |      -142 |      1963 |
|              Improvement %               |        36 |        38 |        37 |        38 |        38 |        37 |        36 |      1963 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       256 |       287 |       291 |       296 |       306 |       327 |       387 |      3378 |
|                  jbird                   |       164 |       180 |       184 |       186 |       190 |       207 |       260 |      5341 |
|                    Δ                     |       -92 |      -107 |      -107 |      -110 |      -116 |      -120 |      -127 |      1963 |
|              Improvement %               |        36 |        37 |        37 |        37 |        38 |        37 |        33 |      1963 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3958 |      3533 |      3481 |      3427 |      3315 |      3103 |      2524 |      3378 |
|                  jbird                   |      6226 |      5675 |      5559 |      5503 |      5379 |      4931 |      3932 |      5341 |
|                    Δ                     |      2268 |      2142 |      2078 |      2076 |      2064 |      1828 |      1408 |      1963 |
|              Improvement %               |        57 |        61 |        60 |        61 |        62 |        59 |        56 |      1963 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      3378 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      5341 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1963 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1963 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3378 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5341 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1963 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1963 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      3378 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      5341 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1963 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1963 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1274 |      1274 |      1274 |      1274 |      1274 |      1274 |      1274 |      3378 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      5341 |
|                    Δ                     |       198 |       198 |       198 |       198 |       198 |       198 |       198 |      1963 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      1963 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       408 |       408 |       408 |       408 |       408 |       408 |       408 |      3378 |
|                  jbird                   |       241 |       241 |       241 |       241 |       241 |       241 |       241 |      5341 |
|                    Δ                     |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      -167 |      1963 |
|              Improvement %               |        41 |        41 |        41 |        41 |        41 |        41 |        41 |      1963 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      7349 |      7352 |      7385 |      7385 |      7397 |      7647 |      7714 |      3378 |
|                  jbird                   |      4188 |      4198 |      4207 |      4223 |      4223 |      4379 |      4412 |      5341 |
|                    Δ                     |     -3161 |     -3154 |     -3178 |     -3162 |     -3174 |     -3268 |     -3302 |      1963 |
|              Improvement %               |        43 |        43 |        43 |        43 |        43 |        43 |        43 |      1963 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1274 |      1274 |      1274 |      1274 |      1274 |      1274 |      1274 |      3378 |
|                  jbird                   |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      1472 |      5341 |
|                    Δ                     |       198 |       198 |       198 |       198 |       198 |       198 |       198 |      1963 |
|              Improvement %               |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |       -16 |      1963 |

<p>
</details>

### Decode (array) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1315 |      1466 |      1484 |      1511 |      1533 |      1583 |      1675 |       669 |
|                  jbird                   |       108 |       116 |       121 |       124 |       131 |       139 |       179 |      7842 |
|                    Δ                     |     -1207 |     -1350 |     -1363 |     -1387 |     -1402 |     -1444 |     -1496 |      7173 |
|              Improvement %               |        92 |        92 |        92 |        92 |        91 |        91 |        89 |      7173 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1319 |      1469 |      1489 |      1516 |      1537 |      1587 |      1678 |       669 |
|                  jbird                   |       111 |       120 |       124 |       127 |       135 |       144 |       185 |      7842 |
|                    Δ                     |     -1208 |     -1349 |     -1365 |     -1389 |     -1402 |     -1443 |     -1493 |      7173 |
|              Improvement %               |        92 |        92 |        92 |        92 |        91 |        91 |        89 |      7173 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       760 |       682 |       674 |       662 |       653 |       632 |       597 |       669 |
|                  jbird                   |      9277 |      8615 |      8295 |      8087 |      7651 |      7191 |      5587 |      7842 |
|                    Δ                     |      8517 |      7933 |      7621 |      7425 |      6998 |      6559 |      4990 |      7173 |
|              Improvement %               |      1121 |      1163 |      1131 |      1122 |      1072 |      1038 |       836 |      7173 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |       669 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      7842 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7173 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7173 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       669 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7842 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7173 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7173 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       669 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7842 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7173 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      7173 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20034 |     20034 |     20034 |     20034 |     20034 |     20034 |     20034 |       669 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      7842 |
|                    Δ                     |    -20020 |    -20020 |    -20020 |    -20020 |    -20020 |    -20020 |    -20020 |      7173 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      7173 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |      1786 |       669 |
|                  jbird                   |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      1107 |      7842 |
|                    Δ                     |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      -679 |      7173 |
|              Improvement %               |        38 |        38 |        38 |        38 |        38 |        38 |        38 |      7173 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     41753 |     41779 |     41779 |     41779 |     41812 |     42435 |     44144 |       669 |
|                  jbird                   |      2700 |      2701 |      2701 |      2701 |      2701 |      2730 |      2956 |      7842 |
|                    Δ                     |    -39053 |    -39078 |    -39078 |    -39078 |    -39111 |    -39705 |    -41188 |      7173 |
|              Improvement %               |        94 |        94 |        94 |        94 |        94 |        94 |        93 |      7173 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     20034 |     20034 |     20034 |     20034 |     20034 |     20034 |     20034 |       669 |
|                  jbird                   |        14 |        14 |        14 |        14 |        14 |        14 |        14 |      7842 |
|                    Δ                     |    -20020 |    -20020 |    -20020 |    -20020 |    -20020 |    -20020 |    -20020 |      7173 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      7173 |

<p>
</details>

### Decode (canada) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (ms) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        35 |        35 |        36 |        36 |        36 |        36 |        29 |
|                  jbird                   |        10 |        10 |        11 |        11 |        11 |        12 |        12 |        95 |
|                    Δ                     |       -25 |       -25 |       -24 |       -25 |       -25 |       -24 |       -24 |        66 |
|              Improvement %               |        71 |        71 |        69 |        69 |        69 |        67 |        67 |        66 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (ms) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        35 |        35 |        35 |        36 |        36 |        36 |        36 |        29 |
|                  jbird                   |        10 |        10 |        11 |        11 |        11 |        12 |        12 |        95 |
|                    Δ                     |       -25 |       -25 |       -24 |       -25 |       -25 |       -24 |       -24 |        66 |
|              Improvement %               |        71 |        71 |        69 |        69 |        69 |        67 |        67 |        66 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        29 |        28 |        28 |        28 |        28 |        28 |        28 |        29 |
|                  jbird                   |       100 |        96 |        95 |        94 |        93 |        85 |        85 |        95 |
|                    Δ                     |        71 |        68 |        67 |        66 |        65 |        57 |        57 |        66 |
|              Improvement %               |       245 |       243 |       239 |       236 |       232 |       204 |       204 |        66 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        29 |
|                  jbird                   |        33 |        35 |        35 |        35 |        35 |        35 |        35 |        95 |
|                    Δ                     |         1 |         3 |         3 |         3 |         3 |         3 |         3 |        66 |
|              Improvement %               |        -3 |        -9 |        -9 |        -9 |        -9 |        -9 |        -9 |        66 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        95 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        66 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        66 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        29 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        95 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        66 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |        66 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        29 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        95 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        66 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        66 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (M) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        32 |        32 |        32 |        32 |        32 |        32 |        32 |        29 |
|                  jbird                   |        11 |        11 |        11 |        11 |        11 |        11 |        11 |        95 |
|                    Δ                     |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |       -21 |        66 |
|              Improvement %               |        66 |        66 |        66 |        66 |        66 |        66 |        66 |        66 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       921 |       921 |       921 |       921 |       921 |       923 |       923 |        29 |
|                  jbird                   |       272 |       272 |       272 |       273 |       273 |       277 |       277 |        95 |
|                    Δ                     |      -649 |      -649 |      -649 |      -648 |      -648 |      -646 |      -646 |        66 |
|              Improvement %               |        70 |        70 |        70 |        70 |        70 |        70 |        70 |        66 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       448 |       448 |       448 |       448 |       448 |       448 |       448 |        29 |
|                  jbird                   |       116 |       116 |       116 |       116 |       116 |       116 |       116 |        95 |
|                    Δ                     |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |      -332 |        66 |
|              Improvement %               |        74 |        74 |        74 |        74 |        74 |        74 |        74 |        66 |

<p>
</details>

### Decode (integers) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       856 |       947 |       954 |       965 |       983 |      1024 |      1059 |      1036 |
|                  jbird                   |        79 |        84 |        90 |        91 |        92 |       102 |       139 |     10507 |
|                    Δ                     |      -777 |      -863 |      -864 |      -874 |      -891 |      -922 |      -920 |      9471 |
|              Improvement %               |        91 |        91 |        91 |        91 |        91 |        90 |        87 |      9471 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       859 |       951 |       958 |       969 |       987 |      1028 |      1070 |      1036 |
|                  jbird                   |        83 |        88 |        93 |        95 |        95 |       108 |       146 |     10507 |
|                    Δ                     |      -776 |      -863 |      -865 |      -874 |      -892 |      -920 |      -924 |      9471 |
|              Improvement %               |        90 |        91 |        90 |        90 |        90 |        89 |        86 |      9471 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1169 |      1056 |      1048 |      1037 |      1018 |       977 |       944 |      1036 |
|                  jbird                   |     12612 |     11887 |     11175 |     10999 |     10911 |      9783 |      7203 |     10507 |
|                    Δ                     |     11443 |     10831 |     10127 |      9962 |      9893 |      8806 |      6259 |      9471 |
|              Improvement %               |       979 |      1026 |       966 |       961 |       972 |       901 |       663 |      9471 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1036 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |     10507 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9471 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1036 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10507 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9471 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1036 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     10507 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9471 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      9471 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11433 |     11433 |     11433 |     11433 |     11433 |     11433 |     11433 |      1036 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10507 |
|                    Δ                     |    -11420 |    -11420 |    -11420 |    -11420 |    -11420 |    -11420 |    -11420 |      9471 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9471 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1075 |      1036 |
|                  jbird                   |       576 |       576 |       576 |       576 |       576 |       576 |       576 |     10507 |
|                    Δ                     |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |      -499 |      9471 |
|              Improvement %               |        46 |        46 |        46 |        46 |        46 |        46 |        46 |      9471 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     25006 |     25018 |     25018 |     25018 |     25035 |     25395 |     26896 |      1036 |
|                  jbird                   |      1989 |      1990 |      1990 |      1990 |      1990 |      1999 |      2172 |     10507 |
|                    Δ                     |    -23017 |    -23028 |    -23028 |    -23028 |    -23045 |    -23396 |    -24724 |      9471 |
|              Improvement %               |        92 |        92 |        92 |        92 |        92 |        92 |        92 |      9471 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     11433 |     11433 |     11433 |     11433 |     11433 |     11433 |     11433 |      1036 |
|                  jbird                   |        13 |        13 |        13 |        13 |        13 |        13 |        13 |     10507 |
|                    Δ                     |    -11420 |    -11420 |    -11420 |    -11420 |    -11420 |    -11420 |    -11420 |      9471 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |      9471 |

<p>
</details>

### Decode (numeric) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       476 |       524 |       529 |       536 |       544 |       576 |       613 |      1858 |
|                  jbird                   |        53 |        59 |        61 |        64 |        66 |        76 |       119 |     14673 |
|                    Δ                     |      -423 |      -465 |      -468 |      -472 |      -478 |      -500 |      -494 |     12815 |
|              Improvement %               |        89 |        89 |        88 |        88 |        88 |        87 |        81 |     12815 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       479 |       528 |       533 |       540 |       548 |       580 |       628 |      1858 |
|                  jbird                   |        57 |        62 |        64 |        68 |        70 |        80 |       125 |     14673 |
|                    Δ                     |      -422 |      -466 |      -469 |      -472 |      -478 |      -500 |      -503 |     12815 |
|              Improvement %               |        88 |        88 |        88 |        87 |        87 |        86 |        80 |     12815 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      2102 |      1909 |      1890 |      1869 |      1840 |      1736 |      1631 |      1858 |
|                  jbird                   |     18706 |     17055 |     16463 |     15671 |     15071 |     13231 |      8415 |     14673 |
|                    Δ                     |     16604 |     15146 |     14573 |     13802 |     13231 |     11495 |      6784 |     12815 |
|              Improvement %               |       790 |       793 |       771 |       738 |       719 |       662 |       416 |     12815 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        24 |        24 |        24 |        24 |        24 |        24 |      1858 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |     14673 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12815 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12815 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1858 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14673 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12815 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12815 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |      1858 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     14673 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12815 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     12815 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5583 |      5583 |      5583 |      5583 |      5583 |      5583 |      5583 |      1858 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     14673 |
|                    Δ                     |     -5571 |     -5571 |     -5571 |     -5571 |     -5571 |     -5571 |     -5571 |     12815 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     12815 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       559 |       559 |       559 |       559 |       559 |       559 |       559 |      1858 |
|                  jbird                   |       286 |       286 |       286 |       286 |       286 |       286 |       286 |     14673 |
|                    Δ                     |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |      -273 |     12815 |
|              Improvement %               |        49 |        49 |        49 |        49 |        49 |        49 |        49 |     12815 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |     12677 |     12681 |     12681 |     12681 |     12689 |     12870 |     13629 |      1858 |
|                  jbird                   |      1291 |      1302 |      1302 |      1302 |      1302 |      1308 |      1371 |     14673 |
|                    Δ                     |    -11386 |    -11379 |    -11379 |    -11379 |    -11387 |    -11562 |    -12258 |     12815 |
|              Improvement %               |        90 |        90 |        90 |        90 |        90 |        90 |        90 |     12815 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      5583 |      5583 |      5583 |      5583 |      5583 |      5583 |      5583 |      1858 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |     14673 |
|                    Δ                     |     -5571 |     -5571 |     -5571 |     -5571 |     -5571 |     -5571 |     -5571 |     12815 |
|              Improvement %               |       100 |       100 |       100 |       100 |       100 |       100 |       100 |     12815 |

<p>
</details>

### Decode (strings) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        36 |        39 |        42 |        43 |        44 |        51 |        76 |     20817 |
|                  jbird                   |         9 |        10 |        11 |        11 |        11 |        13 |       119 |     57808 |
|                    Δ                     |       -27 |       -29 |       -31 |       -32 |       -33 |       -38 |        43 |     36991 |
|              Improvement %               |        75 |        74 |        74 |        74 |        75 |        75 |       -57 |     36991 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        39 |        43 |        46 |        46 |        48 |        55 |        70 |     20817 |
|                  jbird                   |        12 |        14 |        14 |        14 |        15 |        18 |       106 |     57808 |
|                    Δ                     |       -27 |       -29 |       -32 |       -32 |       -33 |       -37 |        36 |     36991 |
|              Improvement %               |        69 |        67 |        70 |        70 |        69 |        67 |       -51 |     36991 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (K)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        28 |        25 |        24 |        24 |        23 |        20 |        13 |     20817 |
|                  jbird                   |       109 |        96 |        95 |        94 |        93 |        76 |         8 |     57808 |
|                    Δ                     |        81 |        71 |        71 |        70 |        70 |        56 |        -5 |     36991 |
|              Improvement %               |       289 |       284 |       296 |       292 |       304 |       280 |       -38 |     36991 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        23 |        23 |        23 |        23 |        24 |        24 |        24 |     20817 |
|                  jbird                   |        23 |        24 |        24 |        24 |        24 |        24 |        24 |     57808 |
|                    Δ                     |         0 |         1 |         1 |         1 |         0 |         0 |         0 |     36991 |
|              Improvement %               |         0 |        -4 |        -4 |        -4 |         0 |         0 |         0 |     36991 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20817 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     57808 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     36991 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     36991 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     20817 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     57808 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     36991 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |     36991 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|             Malloc (total) *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       255 |       255 |       255 |       255 |       255 |       255 |       255 |     20817 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     57808 |
|                    Δ                     |      -175 |      -175 |      -175 |      -175 |      -175 |      -175 |      -175 |     36991 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     36991 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        76 |        76 |        76 |        76 |        76 |        76 |        76 |     20817 |
|                  jbird                   |        68 |        68 |        68 |        68 |        68 |        68 |        68 |     57808 |
|                    Δ                     |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |        -8 |     36991 |
|              Improvement %               |        11 |        11 |        11 |        11 |        11 |        11 |        11 |     36991 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      1030 |      1031 |      1031 |      1032 |      1032 |      1062 |      1106 |     20817 |
|                  jbird                   |       212 |       218 |       218 |       218 |       218 |       222 |       259 |     57808 |
|                    Δ                     |      -818 |      -813 |      -813 |      -814 |      -814 |      -840 |      -847 |     36991 |
|              Improvement %               |        79 |        79 |        79 |        79 |        79 |        79 |        77 |     36991 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|              Free (total) *              |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       255 |       255 |       255 |       255 |       255 |       255 |       255 |     20817 |
|                  jbird                   |        80 |        80 |        80 |        80 |        80 |        80 |        80 |     57808 |
|                    Δ                     |      -175 |      -175 |      -175 |      -175 |      -175 |      -175 |      -175 |     36991 |
|              Improvement %               |        69 |        69 |        69 |        69 |        69 |        69 |        69 |     36991 |

<p>
</details>

### Decode (twitter) metrics

<details><summary>Time (wall clock): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (wall clock) (μs) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3465 |      3668 |      3693 |      3713 |      3750 |      4014 |      4103 |       270 |
|                  jbird                   |      1864 |      2013 |      2026 |      2048 |      2084 |      2165 |      2214 |       490 |
|                    Δ                     |     -1601 |     -1655 |     -1667 |     -1665 |     -1666 |     -1849 |     -1889 |       220 |
|              Improvement %               |        46 |        45 |        45 |        45 |        44 |        46 |        46 |       220 |

<p>
</details>

<details><summary>Time (total CPU): results within specified thresholds, fold down for details.</summary>
<p>

|         Time (total CPU) (μs) *          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3472 |      3672 |      3699 |      3721 |      3758 |      4010 |      4108 |       270 |
|                  jbird                   |      1868 |      2017 |      2032 |      2052 |      2089 |      2169 |      2219 |       490 |
|                    Δ                     |     -1604 |     -1655 |     -1667 |     -1669 |     -1669 |     -1841 |     -1889 |       220 |
|              Improvement %               |        46 |        45 |        45 |        45 |        44 |        46 |        46 |       220 |

<p>
</details>

<details><summary>Throughput (# / s): results within specified thresholds, fold down for details.</summary>
<p>

|          Throughput (# / s) (#)          |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |       289 |       273 |       271 |       269 |       266 |       249 |       244 |       270 |
|                  jbird                   |       537 |       497 |       493 |       488 |       480 |       462 |       452 |       490 |
|                    Δ                     |       248 |       224 |       222 |       219 |       214 |       213 |       208 |       220 |
|              Improvement %               |        86 |        82 |        82 |        81 |        80 |        86 |        85 |       220 |

<p>
</details>

<details><summary>Memory (resident peak): results within specified thresholds, fold down for details.</summary>
<p>

|        Memory (resident peak) (M)        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        24 |        26 |        26 |        26 |        26 |        26 |        26 |       270 |
|                  jbird                   |        25 |        26 |        26 |        26 |        26 |        26 |        26 |       490 |
|                    Δ                     |         1 |         0 |         0 |         0 |         0 |         0 |         0 |       220 |
|              Improvement %               |        -4 |         0 |         0 |         0 |         0 |         0 |         0 |       220 |

<p>
</details>

<details><summary>Malloc / free Δ (bytes): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc / free Δ (bytes) *         |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       270 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       220 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       220 |

<p>
</details>

<details><summary>Malloc / free Δ: results within specified thresholds, fold down for details.</summary>
<p>

|            Malloc / free Δ *             |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       270 |
|                  jbird                   |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       490 |
|                    Δ                     |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       220 |
|              Improvement %               |         0 |         0 |         0 |         0 |         0 |         0 |         0 |       220 |

<p>
</details>

<details><summary>Malloc (total): results within specified thresholds, fold down for details.</summary>
<p>

|           Malloc (total) (K) *           |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       270 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       490 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       220 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       220 |

<p>
</details>

<details><summary>Malloc (bytes total): results within specified thresholds, fold down for details.</summary>
<p>

|        Malloc (bytes total) (K) *        |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |      3044 |      3044 |      3044 |      3044 |      3044 |      3044 |      3044 |       270 |
|                  jbird                   |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |      2312 |       490 |
|                    Δ                     |      -732 |      -732 |      -732 |      -732 |      -732 |      -732 |      -732 |       220 |
|              Improvement %               |        24 |        24 |        24 |        24 |        24 |        24 |        24 |       220 |

<p>
</details>

<details><summary>Instructions: results within specified thresholds, fold down for details.</summary>
<p>

|            Instructions (M) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        85 |        85 |        85 |        85 |        85 |        88 |        89 |       270 |
|                  jbird                   |        43 |        43 |        43 |        43 |        44 |        44 |        45 |       490 |
|                    Δ                     |       -42 |       -42 |       -42 |       -42 |       -41 |       -44 |       -44 |       220 |
|              Improvement %               |        49 |        49 |        49 |        49 |        48 |        50 |        49 |       220 |

<p>
</details>

<details><summary>Free (total): results within specified thresholds, fold down for details.</summary>
<p>

|            Free (total) (K) *            |        p0 |       p25 |       p50 |       p75 |       p90 |       p99 |      p100 |   Samples |
|:----------------------------------------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|----------:|
|                foundation                |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       270 |
|                  jbird                   |        12 |        12 |        12 |        12 |        12 |        12 |        12 |       490 |
|                    Δ                     |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |        -2 |       220 |
|              Improvement %               |        14 |        14 |        14 |        14 |        14 |        14 |        14 |       220 |

<p>
</details>

